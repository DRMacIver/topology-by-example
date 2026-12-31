---
name: 'Hemicompactness from a countable compact cover in radial $\alpha_4$ spaces under PFA'
kind: implication
hypotheses: [radial, alpha-4, sigma-compact, k-menger]
conclusion: hemicompact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.hemicompact_sigma
lean_proof: "@TopologyByExample.Bisequential.hemicompact_sigma X t h1 h2 h3 h4 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [σ-compact](../properties/sigma-compact.md)
[radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md)
[$k$-Menger](../properties/k-menger.md) space is
[hemicompact](../properties/hemicompact.md).

## Proof

Take a countable compact cover $(K_n)$ and let $L_n$ be a
[compact enlargement](pfa-radial-compact-enlargements.md) of $K_n$.
We claim the compact sets $\bigcup_{i\le n}L_i$ are cofinal among
the compact subsets.

Otherwise a compact set $T$ contains points
$x_n\notin\bigcup_{i\le n}L_i$. Apply the enlargement property to
the countable set of these points. For each $i$ take an open
neighbourhood $V_i$ of $K_i$ containing only those $x_n$ that
lie in $L_i$. The $V_i$ cover $T$, hence so do finitely many of
them. If $n$ bounds their indices, none of them can contain $x_n$,
a contradiction. $\blacksquare$
