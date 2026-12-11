# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Oboudi’s conjecture on graphs with real-rooted domination polynomials

## Original statement

    Suppose every complex root of $D(H,x)$ is real. Then there exist a finite simple graph $G$ with vertex set $\{v_1,\ldots,v_r\}$, an integer $t\geq 0$, and a choice of $m_i\in\{1,2\}$ for every $i$, such that $H$ is isomorphic to the graph obtained by attaching $m_i$ new leaves to each $v_i$ and taking the disjoint union with $t$ isolated vertices. Each new leaf is adjacent only to its assigned base vertex. An empty base graph is allowed.

## Source or original work

    Originally posed by Mohammad Reza Oboudi in Conjecture 1 of On the roots of domination polynomial of graphs (2016). The formulation here follows Conjecture 5.2 on page 14 of the versioned paper by José Luis Cosme-Álvarez and Adrián Zenteno, which cites Oboudi’s paper as reference 17.

## Definitions and assumptions

    Let $H$ be any finite simple graph. A set $S\subseteq V(H)$ is dominating if each vertex outside $S$ has a neighbor in $S$. The ordinary domination polynomial is $D(H,x)=\sum_{S\,\text{dominating}} x^{|S|}$.
