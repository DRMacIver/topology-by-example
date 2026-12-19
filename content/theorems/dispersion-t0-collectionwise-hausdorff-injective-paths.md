---
name: Splicing injective paths using countable dispersion and closed points
kind: implication
hypotheses: [has-countable-dispersion-set, countably-metacompact, t0, collectionwise-hausdorff, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.DispersionMinimal.paths
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose $X$ is [T₀](../properties/t0.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md).
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point [specialises to a closed point](dispersion-closed-specialisation.md).
Hence two points with disjoint closures have distinct closed specialisations,
which can be separated by disjoint open neighbourhoods. Those neighbourhoods
also contain the original points. Thus points related by the closure of the
diagonal have a common specialisation, as required by the
[path splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md). $\blacksquare$
