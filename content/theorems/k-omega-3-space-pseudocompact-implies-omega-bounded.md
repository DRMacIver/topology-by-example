---
name: A space that is a $k_{\omega,3}$-space and pseudocompact is ω-bounded
kind: implication
hypotheses:
- k-omega-3-space
- pseudocompact
conclusion: omega-bounded
status: lean
lean: TopologyByExample.ForbiddenTriples.T175
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T175 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is ω-bounded](../properties/omega-bounded.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [is normal](normal-hausdorff-implies-normal.md), and [is limit point compact](normal-pseudocompact-implies-limit-point-compact.md). It follows that $X$ [is countably compact](t1-limit-point-compact-implies-countably-compact.md) and [is compact](lindelof-countably-compact-implies-compact.md).

Thus $X$ [is ω-bounded](compact-implies-omega-bounded.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is a $k_{\omega,3}$-space and is not ω-bounded.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is pseudocompact.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not ω-bounded and is pseudocompact.
