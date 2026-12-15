---
name: A space that is a $k_{\omega,3}$-space and not totally separated is not a door space
kind: implication
hypotheses:
- k-omega-3-space
- ~totally-separated
conclusion: ~door
status: lean
lean: TopologyByExample.ForbiddenTriples.T142
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T142 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is not totally separated](../properties/totally-separated.md), then $X$ [is not a door space](../properties/door.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is not extremally disconnected](extremally-disconnected-t2-implies-totally-separated.md). It follows that $X$ [is not discrete](discrete-implies-extremally-disconnected.md), [is T₁](t2-implies-t1.md), and [is sober](t2-implies-sober.md).

It follows that $X$ [is T₀](sober-implies-t0.md), [is not zero-dimensional](zero-dimensional-t0-implies-totally-separated.md), and [is not almost discrete](almost-discrete-t1-implies-zero-dimensional.md). Thus $X$ [is not a door space](door-t2-not-discrete-implies-almost-discrete.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a door space and is a $k_{\omega,3}$-space.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is a door space and is not totally separated.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally separated.
