---
name: A space that is a $k_{\omega,1}$-space and zero-dimensional is weakly infinite-dimensional
kind: implication
hypotheses:
- k-omega-1-space
- zero-dimensional
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T406
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T406 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

$X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is σ-compact](k-omega-1-space-implies-sigma-compact.md). It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [is normal](regular-lindelof-implies-normal.md), and [has dimension at most one](zero-dimensional-lindelof-implies-dim-at-most-one.md).

It follows that $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). Thus $X$ [is weakly infinite-dimensional](normal-finite-dimensional-implies-weakly-infinite-dimensional.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is a $k_{\omega,1}$-space and is not weakly infinite-dimensional.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,1}$-space and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not weakly infinite-dimensional and is zero-dimensional.
