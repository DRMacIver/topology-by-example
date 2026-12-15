---
name: A space that is semilocally contractible and ultrametrizable has the Scott topology
kind: implication
hypotheses:
- semilocally-contractible
- ultrametrizable
conclusion: scott
status: lean
lean: TopologyByExample.ForbiddenTriples.T288
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T288 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [has the Scott topology](../properties/scott.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is ultranormal](ultrametrizable-implies-ultranormal.md). It follows that $X$ [is normal](ultranormal-implies-normal.md), [is metrizable](ultrametrizable-implies-metrizable.md), and [is perfectly normal](metrizable-implies-perfectly-normal.md).

It follows that $X$ [is R₀](perfectly-normal-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is monotonically normal](metrizable-implies-monotonically-normal.md), and [is T₁](monotonically-normal-implies-t1.md).

It follows that $X$ [is T₀](t1-implies-t0.md), [is totally separated](zero-dimensional-t0-implies-totally-separated.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is locally connected](discrete-implies-locally-connected.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md).

It follows that $X$ [is a $B$-space](alexandrov-implies-b-space.md), [is a $C$-space](b-space-implies-c-space.md), and [is a $d$-space](t1-implies-d-space.md). Thus $X$ [has the Scott topology](c-space-d-space-implies-scott.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) does not have the Scott topology and is semilocally contractible.
* [The Cantor set](../spaces/cantor-set/index.md) does not have the Scott topology and is ultrametrizable.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is ultrametrizable.
