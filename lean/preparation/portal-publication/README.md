# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Cartesian-product bound for the Narasimhan–Manber theta parameter

## Original statement

    For every nonempty finite simple graph $G=(V,E)$ on $n=|V|$ vertices and every real $k$ with $1\le k\le n$, does
    $$
    \vartheta(G\mathbin{\square} K_k)\le \vartheta_k(G)
    $$
    hold, with both values defined by the semidefinite programs below?

## Source or original work

    Carli Silva, Coutinho, Oliveira, and Tunçel, On some k-fold generalizations of Lovász theta and their sandwich theorems, Section Seven, Open questions, item two, page seventeen. The real-parameter definitions are on pages four and five. The integer conjecture is due to L. Sinjorgo and R. Sotirov.

## Definitions and assumptions

    Let $\mathbb S^V$ be the space of real symmetric matrices indexed by $V$. Let $I$ be the identity matrix, $J$ the all-ones matrix, and $A_G$ the adjacency matrix of $G$. Write $B\circ C$ for the entrywise product and $\langle J,B\rangle=\sum_{i,j\in V}B_{ij}$. The notation $B\succeq C$ means that $B-C$ is positive semidefinite.
    
    The Narasimhan–Manber value is
    $$
    \vartheta_k(G)=\max\bigl\{\langle J,Z\rangle:\ Z\in\mathbb S^V,\ \operatorname{tr}(Z)=k,\ A_G\circ Z=0,\ 0\preceq Z\preceq I\bigr\}.
    $$
    The paper uses the following semidefinite program to define the Cartesian-product value throughout the real interval:
    $$
    \begin{aligned}
    \vartheta(G\mathbin{\square} K_k)={}&\max_{X,Y\in\mathbb S^V}\bigl(k\langle J,X\rangle+k(k-1)\langle J,Y\rangle\bigr)\\
    &\text{subject to }X-Y\succeq 0,\quad X+(k-1)Y\succeq 0,\\
    &\hspace{3.75em} A_G\circ X=0,\quad I\circ Y=0,\quad k\operatorname{tr}(X)=1.
    \end{aligned}
    $$
    For integer $k$, this is the Lovász theta number of the Cartesian product of $G$ with the complete graph on $k$ vertices. For nonintegral $k$, the notation denotes the optimal value of this program.
