---
name: A space that is a $k_{\omega,1}$-space and has a KC square is shrinking
kind: implication
hypotheses:
- k-omega-1-space
- kc-square
conclusion: shrinking
status: lean
lean: TopologyByExample.ForbiddenTriples.T764
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T764 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [is shrinking](../properties/shrinking.md).

## Proof

$X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is KC](kc-square-implies-kc.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md).

It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md). It follows that $X$ [is regular](completely-regular-implies-regular.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md) and [is paracompact](regular-lindelof-implies-paracompact.md). Thus $X$ [is shrinking](normal-paracompact-implies-shrinking.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a KC square.
* [The two-limit row fan](../spaces/multi-fan/index.md) is a $k_{\omega,1}$-space and is not shrinking.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) has a KC square and is not shrinking.
