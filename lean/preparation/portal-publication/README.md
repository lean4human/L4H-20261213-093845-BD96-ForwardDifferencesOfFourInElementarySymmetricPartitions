# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Forward differences of the multiplicity of four in elementary symmetric partitions

## Original statement

    For every $n\geq 0$ and $k\geq 2$, the following equality is conjectured.
    $$
    \Delta^{k-1}m_4\bigl(\operatorname{Im}\mathcal P_k[n,n+1]\bigr)
    = m_2\bigl(\mathcal P(n)\bigr) + m_4\bigl(\mathcal P[n,n+1]\bigr).
    $$
    The forward difference on the left acts on the sequence indexed by the lower endpoint $n$, with $k$ fixed.

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan, Elementary symmetric partitions, arXiv version three, Section Five, Conjecture Eighteen, first identity.

## Definitions and assumptions

    The parameters $n$ and $k$ are integers in the stated ranges. Let $\mathcal P(t)$ be the set of weakly decreasing lists of positive integers with sum $t$, including the empty partition for $t=0$. Let $\mathcal P_k(t)$ consist of the partitions in $\mathcal P(t)$ with at least $k$ parts.
    
    For $\lambda\in\mathcal P_k(t)$, the elementary symmetric partition $\operatorname{pre}_k(\lambda)$ has one part for the product of each choice of $k$ distinct positions in $\lambda$. Equal products appear with their multiplicities. The set $\operatorname{Im}\mathcal P_k(t)=\{\operatorname{pre}_k(\lambda):\lambda\in\mathcal P_k(t)\}$ counts each distinct image partition once at weight $t$.
    
    The interval families $\mathcal P[n,n+1]$ and $\operatorname{Im}\mathcal P_k[n,n+1]$ are the disjoint unions of the respective families at weights $n$ and $n+1$. For a partition $\mu$, $m_i(\mu)$ counts parts of size $i$. For a finite family $S$, let $m_i(S)=\sum_{\mu\in S}m_i(\mu)$, with the weight labels respected in the disjoint unions. For a sequence $f$, $(\Delta f)(t)=f(t+1)-f(t)$, and $\Delta^{k-1}$ is the iteration of this operator.
