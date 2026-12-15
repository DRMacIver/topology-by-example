---
name: A space that has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space is totally separated
kind: implication
hypotheses:
- finite-cantor-bendixson-rank
- k-omega-3-space
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T177
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T177 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is zero-dimensional](regular-normal-finite-cantor-bendixson-rank-implies-zero-dimensional.md), [is scattered](finite-cantor-bendixson-rank-implies-scattered.md), and [is T₀](scattered-implies-t0.md). Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has finite Cantor-Bendixson rank and is a $k_{\omega,3}$-space.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) has finite Cantor-Bendixson rank and is not totally separated.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally separated.
