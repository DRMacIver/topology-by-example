---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space has a compact-open topological homeomorphism group
kind: implication
hypotheses:
- has-dispersion-point
- k-omega-3-space
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.ForbiddenTriples.T086
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T086 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has a compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is biconnected](dispersion-point-implies-biconnected.md), and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). Thus $X$ [has a compact-open topological homeomorphism group](subsingleton-implies-compact-open-homeo-group.md). $\blacksquare$

## Examples

* [The two-point Erdős dispersion double](../spaces/dispersion-point-double/index.md) does not have a compact-open topological homeomorphism group and has a dispersion point.
* [The sequential fan](../spaces/sequential-fan/index.md) does not have a compact-open topological homeomorphism group and is a $k_{\omega,3}$-space.
* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
