---
name: A space that is basically disconnected and perfectly normal has connected quasicomponents
kind: implication
hypotheses:
- basically-disconnected
- perfectly-normal
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ForbiddenTriples.T371
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T371 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is perfectly normal](../properties/perfectly-normal.md), then $X$ [has connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

$X$ [is completely normal](perfectly-normal-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is R₀](perfectly-normal-implies-r0.md). It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md).

Thus $X$ [has connected quasicomponents](zero-dimensional-implies-connected-quasicomponents.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is basically disconnected and does not have connected quasicomponents.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is perfectly normal.
* [Nested rectangles](../spaces/nested-rectangles/index.md) does not have connected quasicomponents and is perfectly normal.
