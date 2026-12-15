---
name: A space that is biconnected and not quasi-sober is not weakly contractible
kind: implication
hypotheses:
- biconnected
- ~quasi-sober
conclusion: ~weakly-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T532
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T532 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is not quasi-sober](../properties/quasi-sober.md), then $X$ [is not weakly contractible](../properties/weakly-contractible.md).

## Proof

$X$ [is not locally finite](locally-finite-implies-quasi-sober.md), [is not finite](finite-implies-locally-finite.md), and [is T₀](biconnected-not-t0-implies-finite.md). It follows that $X$ [is not sober](sober-implies-quasi-sober.md), [has no dispersion point](t0-has-dispersion-point-implies-sober.md), and [is T₁](not-t1-biconnected-not-dispersion-implies-finite.md).

It follows that $X$ [is totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md). Every [space with at most one point](subsingleton-characterisation.md) is quasi-sober. Since $X$ is not quasi-sober, it has at least two points.

It follows that $X$ [is not path connected](totally-path-disconnected-path-connected-implies-subsingleton.md). Thus $X$ [is not weakly contractible](weakly-contractible-implies-path-connected.md). $\blacksquare$

## Examples

* [The ultrafilter closed extension of Rudin’s Dowker space](../spaces/ultrafilter-rudin-dowker/index.md) is biconnected and is not quasi-sober.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and is weakly contractible.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not quasi-sober and is weakly contractible.
