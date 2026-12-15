---
name: A space that is basically disconnected and fully normal has connected quasicomponents
kind: implication
hypotheses:
- basically-disconnected
- fully-normal
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ForbiddenTriples.T078
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T078 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is fully normal](../properties/fully-normal.md), then $X$ [has connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

$X$ [is fully T₄](fully-normal-implies-fully-t4.md), [is normal](fully-t4-implies-normal.md), and [is T₁](fully-normal-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [has connected quasicomponents](zero-dimensional-implies-connected-quasicomponents.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is basically disconnected and does not have connected quasicomponents.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is fully normal.
* [Nested rectangles](../spaces/nested-rectangles/index.md) does not have connected quasicomponents and is fully normal.
