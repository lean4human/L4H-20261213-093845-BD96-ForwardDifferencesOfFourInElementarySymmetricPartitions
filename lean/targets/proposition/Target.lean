import Mathlib

/-- Weakly decreasing lists of at most the given number of parts,
with the given weight and every part positive and at most the given bound. -/
def Ballantine18.partitionLists : ℕ → ℕ → ℕ → Finset (List ℕ)
  | 0, weight, _ => if weight = 0 then {[]} else ∅
  | fuel + 1, weight, bound =>
      if weight = 0 then {[]}
      else
        (Finset.Icc 1 (min weight bound)).biUnion fun part =>
          (Ballantine18.partitionLists fuel (weight - part) part).image (List.cons part)

/-- All partitions of a fixed weight. Every positive part uses at least one unit of weight. -/
def Ballantine18.partitions (weight : ℕ) : Finset (Multiset ℕ) :=
  (Ballantine18.partitionLists weight weight weight).image
    (fun parts => (parts : Multiset ℕ))

/-- Products of selections of distinct positions, retaining repeated products. -/
def Ballantine18.products : List ℕ → ℕ → Multiset ℕ
  | _, 0 => {1}
  | [], _ + 1 => 0
  | part :: rest, k + 1 =>
      (Ballantine18.products rest k).map (fun product => part * product) +
        Ballantine18.products rest (k + 1)

/-- The elementary symmetric image is a set at each fixed input weight. -/
def Ballantine18.image (k weight : ℕ) : Finset (Multiset ℕ) :=
  ((Ballantine18.partitionLists weight weight weight).filter
    (fun parts => k ≤ parts.length)).image (fun parts => Ballantine18.products parts k)

def Ballantine18.multiplicity (part : ℕ) (family : Finset (Multiset ℕ)) : ℤ :=
  Int.ofNat (family.sum fun parts => parts.count part)

/-- Sum over the disjoint union of the families at two consecutive input weights. -/
def Ballantine18.intervalMultiplicity (part : ℕ)
    (family : ℕ → Finset (Multiset ℕ)) (n : ℕ) : ℤ :=
  Ballantine18.multiplicity part (family n) + Ballantine18.multiplicity part (family (n + 1))

def Ballantine18.forwardDifference : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, sequence, n => sequence n
  | order + 1, sequence, n =>
      Ballantine18.forwardDifference order sequence (n + 1) -
        Ballantine18.forwardDifference order sequence n

/-- The first equality of Conjecture 18 in Elementary symmetric partitions, arXiv v3. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 2 ≤ k →
    Ballantine18.forwardDifference (k - 1)
        (Ballantine18.intervalMultiplicity 4 (Ballantine18.image k)) n =
      Ballantine18.multiplicity 2 (Ballantine18.partitions n) +
        Ballantine18.intervalMultiplicity 4 Ballantine18.partitions n
