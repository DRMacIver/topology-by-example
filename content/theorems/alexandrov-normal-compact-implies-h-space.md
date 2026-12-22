---
name: Homotopy units in compact normal Alexandrov spaces
kind: implication
hypotheses: [alexandrov, normal, compact, ~empty-space-property]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_alexandrov_normal_compact
lean_proof: "@TopologyByExample.admitsHSpace_of_alexandrov_normal_compact X t h1 h2 h3 (not_isEmpty_iff.mp h4)"
---
## Statement

Every nonempty [compact](../properties/compact.md)
[normal](../properties/normal.md) [Alexandrov](../properties/alexandrov.md)
space admits an [H-space structure](../properties/h-space.md).

## Proof

Every chain of nonempty closed sets has nonempty intersection by
compactness. Choose a minimal nonempty closed set $F$ by Zorn's lemma.
For each $x\in F$, minimality gives $\overline{\{x\}}=F$.

Fix $e\in F$ and let $U$ be its least open neighbourhood. Then
$F\subseteq U$, since $e$ lies in the closure of every singleton
in $F$. Separate $F$ and $X\setminus U$ by disjoint open sets. The
one containing $F$ contains $U$, so the other equals $X\setminus U$.
Thus $e$ is a
[focal point of a clopen subspace](clopen-focal-point-implies-h-space.md).
$\blacksquare$
