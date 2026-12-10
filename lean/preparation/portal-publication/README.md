# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Muhie–Otera–Russo Conjecture 4.3 for partitioned p-groups, Hughes–Thompson groups, and Frobenius groups

## Original statement

    For a finite group $G$ and each positive divisor $d$ of $|G|$, put
    $$
    L_d(G)=\{x\in G\mid x^d=1\},\qquad b_d(G)=\frac{|L_d(G)|}{d},
    \qquad B(G)=\max_{d\mid |G|} b_d(G).
    $$
    Must $|G|\le B(G)(B(G)+1)$ hold whenever $G$ satisfies at least one of the following conditions?
    
    - **(ii)** For some prime $p$, the group $G$ is a $p$-group and has a nontrivial subgroup partition.
    - **(iii)** For some prime $p$, the group $G$ is not a $p$-group and its Hughes subgroup $H_p(G)$ is proper.
    - **(iv)** The group $G$ has a Frobenius complement.

## Source or original work

    Seid Kassaw Muhie, Daniele Ettore Otera, and Francesco G. Russo. On the Global Breadth of Finite Groups with Nontrivial Partitions. arXiv:2506.19675v1, 24 June 2025. DOI 10.48550/arXiv.2506.19675. arXiv:2506.19675v1, §4, p. 13, the paragraph immediately before Conjecture 4.3 and the first sentence of Conjecture 4.3 restricted to Theorem 2.1(ii)–(iv) on p. 3.

## Definitions and assumptions

    A nontrivial subgroup partition is a collection of at least two distinct nontrivial subgroups in which each nonidentity element belongs to exactly one member. The Hughes subgroup is $H_p(G)=\langle\{x\in G\mid x^p\ne1\}\rangle$. A Frobenius complement is a nontrivial proper subgroup $H$ of $G$ such that $H\cap gHg^{-1}=\{1\}$ for every $g\in G\setminus H$. Frobenius divisibility gives $d\mid |L_d(G)|$ for the positive divisors $d$ of $|G|$.
