---
name: Sequentiality of KC $k_1$-spaces with $G_\delta$ closed sets
kind: implication
hypotheses: [k1-space, kc-space, gdelta-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_kc_of_gdelta
---
## Statement

A [KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
in which every closed set is a [$G_\delta$](../properties/gdelta-space.md)
is [sequential](../properties/sequential.md).

## Proof

Every compact subspace inherits the property that closed sets are
$G_\delta$. Being Lindelöf, it is thus
[hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).
For a sequentially closed set $A$ the
[compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md)
gives compactness of $A\cap C$ for each compact $C$. By the KC
property this intersection is closed in $X$, hence in $C$.
It follows that $A$ is closed by compact coherence. $\blacksquare$
