---
name: 'Topological groups of pointwise countable type are paracompact'
kind: implication
hypotheses: [admits-topological-group-structure, pointwise-countable-type]
conclusion: paracompact
status: lean
lean: TopologyByExample.Alpha.Feathered.paracompact
lean_proof: "@TopologyByExample.Alpha.Feathered.paracompact X t h1 h2"
---
## Statement

A space which [admits a topological group structure](../properties/admits-topological-group-structure.md)
and has [pointwise countable type](../properties/pointwise-countable-type.md)
is [paracompact](../properties/paracompact.md).

## Proof

Choose a compatible group structure on $X$. Let $K$ be a compact
set containing the identity, with countable neighbourhood base
$(U_n)_{n\in\mathbb N}$. Take a continuous map $f$ into a
pseudometrizable space with the
[group neighbourhood property](group-neighbourhood-pseudometric-coordinates.md)
for this sequence.

For an open cover $\mathcal U$ of $X$ and $x\in X$, choose finitely
many members covering the compact translate $Kx$. Their union $W$
is open and $Wx^{-1}$ contains $K$. Choose $n$ with
$U_n\subseteq Wx^{-1}$. Some neighbourhood of $f(x)$ then has
inverse image in $U_nx\subseteq W$. Thus $f$ meets the
[finite cover criterion](finite-cover-control-paracompact.md)
for paracompactness.
$\blacksquare$
