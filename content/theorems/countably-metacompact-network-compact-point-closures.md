---
name: Compact point closures in countably metacompact spaces with a σ-locally finite network
kind: implication
hypotheses: [countably-metacompact, sigma-locally-finite-network]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.compact_point_closure
---
## Statement

In a [countably metacompact](../properties/countably-metacompact.md) space
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
all [point closures are compact](../properties/compact-point-closures.md).

## Proof

Fix $x\in X$ and put $K=\overline{\{x\}}$. Given a countable cover of
$K$ by open sets of $X$, add $X\setminus K$ and take a point-finite open
refinement covering $X$. Every member meeting $K$ contains $x$, so
only finitely many meet $K$. Their containing sets in the original cover
give a finite subcover of $K$. Thus $K$ is countably compact.

Intersecting the network with $K$ gives a σ-locally finite network on
$K$. Hence $K$ has a
[countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md)
and is therefore [Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Together with countable compactness this gives
[compactness](lindelof-countably-compact-implies-compact.md). $\blacksquare$
