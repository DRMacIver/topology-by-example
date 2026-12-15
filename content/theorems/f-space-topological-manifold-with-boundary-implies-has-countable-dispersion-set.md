---
name: A space that is an F-space and a topological manifold with boundary has a countable dispersion set
kind: implication
hypotheses:
- f-space
- topological-manifold-with-boundary
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.ForbiddenTriples.T747
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T747 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is an F-space](../properties/f-space.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

$X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [is locally an $n$-dimensional Euclidean half-space](topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is second countable](topological-manifold-with-boundary-implies-second-countable.md), [is hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md), and [satisfies the countable chain condition](hereditarily-lindelof-implies-countable-chain-condition.md). It follows that $X$ [is extremally disconnected](completely-regular-f-space-ccc-implies-extremally-disconnected.md), [is semiregular](regular-implies-semiregular.md), and [is zero-dimensional](extremally-disconnected-semiregular-implies-zero-dimensional.md).

It follows that $X$ [is T₁](t2-implies-t1.md) and [is embeddable in the real line](zero-dimensional-second-countable-t1-implies-embeddable-in-real-line.md). Thus $X$ [has a countable dispersion set](embeddable-in-real-line-implies-has-countable-dispersion-set.md). $\blacksquare$

## Examples

* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is an F-space and has no countable dispersion set.
* [The one-point space](../spaces/one-point-space/index.md) is an F-space and is a topological manifold with boundary.
* [The closed annulus](../spaces/closed-annulus/index.md) has no countable dispersion set and is a topological manifold with boundary.
