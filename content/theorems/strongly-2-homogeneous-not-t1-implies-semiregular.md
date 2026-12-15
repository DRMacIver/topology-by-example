---
name: A space that is strongly 2-homogeneous and not T₁ is semiregular
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~t1
conclusion: semiregular
status: lean
lean: TopologyByExample.ForbiddenTriples.T690
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T690 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is not T₁](../properties/t1.md), then $X$ [is semiregular](../properties/semiregular.md).

## Proof

$X$ [is indiscrete](strongly-2-homogeneous-not-t1-implies-indiscrete.md), [is a partition space](indiscrete-implies-partition-topology.md), and [is pseudometrizable](partition-topology-implies-pseudometrizable.md). It follows that $X$ [is regular](pseudometrizable-implies-regular.md).

Thus $X$ [is semiregular](regular-implies-semiregular.md). $\blacksquare$

## Examples

* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is not semiregular and is strongly 2-homogeneous.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not semiregular and is not T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not T₁.
