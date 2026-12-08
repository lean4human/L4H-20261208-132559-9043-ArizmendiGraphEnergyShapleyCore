# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arizmendi–Arizmendi Conjecture 3.10 on the Shapley value in the core of graph energy games

## Original statement

    Let \(G=(V,E)\) be any finite simple undirected graph and put \(n=|V|\). For a graph \(H\), let \(A(H)\) be its adjacency matrix and count its eigenvalues with multiplicity. The worth of a coalition \(S\subseteq V\) is the energy of the induced subgraph \(G[S]\).
    \[
    \mathcal E(H)=\sum_{j=1}^{|V(H)|}|\lambda_j(A(H))|,\qquad w_G(S)=\mathcal E(G[S]).
    \]
    For each vertex \(i\in V\), its Shapley payoff is given by
    \[
    \phi_i(w_G)=\sum_{S\subseteq V\setminus\{i\}}\frac{|S|!\,(n-|S|-1)!}{n!}\bigl(w_G(S\cup\{i\})-w_G(S)\bigr).
    \]
    The conjecture asserts that this payoff vector lies in the core of the energy game for every such graph. Equivalently,
    \[
    \sum_{i\in T}\phi_i(w_G)\ge w_G(T)\quad\text{for every }T\subseteq V,\qquad\sum_{i\in V}\phi_i(w_G)=w_G(V).
    \]

## Source or original work

    Gerardo Arizmendi and Octavio Arizmendi, The graph energy game. arXiv:2012.14114v2, §3.2, Conjecture 3.10, p. 8. The graph domain and energy are in §§2.1–2.2, p. 2, the core and Shapley formula are in §2.4, p. 4, and the game is in Definition 3.1, p. 5.

## Definitions and assumptions

    The graph is finite, undirected, simple and loopless. Every size \(n\) and every coalition are allowed, including the empty and grand coalitions.
