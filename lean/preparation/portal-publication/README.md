# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pandey’s Parity Conjecture for independence polynomials of generalized Petersen graphs

## Original statement

    For integers $n\ge 3$ and $1\le k<n/2$, let $GP(n,k)$ be the generalized Petersen graph with disjoint vertex layers $u_0,\ldots,u_{n-1}$ and $v_0,\ldots,v_{n-1}$, and undirected edges $u_i u_{i+1}$, $v_i v_{i+k}$ and $u_i v_i$ with indices modulo $n$. For a finite graph $G$, define the independence polynomial by
    $$
    I(G,x)=\sum_{\substack{S\subseteq V(G)\\ S\text{ independent}}}x^{|S|}.
    $$
    Is it true that for every such pair $n,k$, the independence polynomial $I(GP(n,k),x)$ has only real roots if and only if $k$ is even?

## Source or original work

    Rohan Pandey, Parity-Dependent Real-Rootedness in Independence Polynomials of Generalized Petersen Graphs, arXiv:2601.03293v1 (2026). §4, Conjecture 4.1 (Parity Conjecture), printed p. 4 (PDF p. 4). “For all integers n ≥ 2k+1, the independence polynomial I(GP(n,k),x) has only real roots if and only if k is even.” Definition 2.1, p. 2, supplies n ≥ 3 and 1 ≤ k < n/2.

## Definitions and assumptions

    An independent set contains no adjacent pair of vertices, and the empty set contributes the constant term $1$. The parameter restriction $1\le k<n/2$ uses rational division, so the full integer domain is equivalently $n\ge 3$, $k\ge 1$, and $2k<n$. Real-rootedness means that every complex zero $z$ satisfies $\operatorname{Im}(z)=0$.
