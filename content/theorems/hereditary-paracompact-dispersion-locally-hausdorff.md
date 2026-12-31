---
name: Hausdorff neighbourhoods under hereditary paracompactness and countable dispersion
kind: implication
hypotheses: [t1, hereditarily-paracompact, has-countable-dispersion-set, locally-injectively-path-connected, semilocally-simply-connected]
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.MonotoneLight.locallyHausdorff_of_hereditarilyParacompact
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

As in the [proof of local simple connectivity](hereditary-paracompact-dispersion-local-simple.md),
every map of the square into $X$ factors through a Hausdorff space
without a simple closed curve by a map to $X$ with totally disconnected
fibres. Apply the [criterion for Hausdorff neighbourhoods](square-factorisation-locally-hausdorff.md).
$\blacksquare$
