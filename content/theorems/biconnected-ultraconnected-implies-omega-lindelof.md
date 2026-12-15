---
name: A space that is biconnected and ultraconnected is ω-Lindelöf
kind: implication
hypotheses:
- biconnected
- ultraconnected
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T056
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T056 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is ultraconnected](../properties/ultraconnected.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

If $X$ has a dispersion point, it is [compact](ultraconnected-dispersion-implies-compact.md). Otherwise it is [finite](ultraconnected-biconnected-not-dispersion-implies-finite.md), hence compact as well.

A finite space admits no $\omega$-cover by proper sets. For an $\omega$-cover $\mathcal U$ and each positive integer $n$, the sets $U^n$ for $U\in\mathcal U$ cover the compact space $X^n$. Take a finite subcover for each $n$. Together the corresponding members of $\mathcal U$ form a countable $\omega$-cover, since each nonempty finite set occurs as the range of some tuple. $\blacksquare$

## Examples

* [The ultrafilter bridge tree over the Tychonoff plank](../spaces/bridge-tree-plank/index.md) is biconnected and is not ω-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is ultraconnected.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not ω-Lindelöf and is ultraconnected.
