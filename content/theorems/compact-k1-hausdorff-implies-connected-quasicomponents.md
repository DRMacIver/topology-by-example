---
name: A space that is compact and $k_1$-Hausdorff has connected quasicomponents
kind: implication
hypotheses:
- compact
- k1-hausdorff
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ForbiddenTriples.T205
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T205 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is compact](../properties/compact.md) and [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [has connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](compact-implies-k-omega-1-space.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is Hausdorff](normal-hausdorff-implies-t2.md).

Thus $X$ [has connected quasicomponents](compact-t2-implies-connected-quasicomponents.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is compact and does not have connected quasicomponents.
* [The circle](../spaces/circle/index.md) is compact and is $k_1$-Hausdorff.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) does not have connected quasicomponents and is $k_1$-Hausdorff.
