---
name: A space that is biconnected and weakly contractible is weakly Lindelöf
kind: implication
hypotheses:
- biconnected
- weakly-contractible
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T540
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T540 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Suppose instead that $X$ is not weakly Lindelöf. It follows that $X$ [is path connected](weakly-contractible-implies-path-connected.md).

Every [space with at most one point](subsingleton-characterisation.md) is weakly Lindelöf. Since $X$ is not weakly Lindelöf, it has at least two points. It follows that $X$ [is not totally path disconnected](totally-path-disconnected-path-connected-implies-subsingleton.md), [is not T₁](t1-biconnected-implies-totally-path-disconnected.md), and [does not satisfy the countable chain condition](countable-chain-condition-implies-weakly-lindelof.md).

It follows that $X$ [is not Noetherian](noetherian-implies-ccc.md), [is not finite](finite-implies-noetherian.md), and [has a dispersion point](not-t1-biconnected-not-dispersion-implies-finite.md). It follows that $X$ [is not hyperconnected](hyperconnected-implies-countable-chain-condition.md), [is not Lindelöf](lindelof-implies-weakly-lindelof.md), and [is not σ-compact](sigma-compact-implies-lindelof.md).

It follows that $X$ [is not compact](compact-implies-sigma-compact.md) and [is not ultraconnected](ultraconnected-dispersion-implies-compact.md). But $X$ [is ultraconnected](path-dispersion-not-hyperconnected-implies-ultraconnected.md), a contradiction. $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and is weakly contractible.
* [The ultrafilter bridge tree over the Tychonoff plank](../spaces/bridge-tree-plank/index.md) is biconnected and is not weakly Lindelöf.
* [The radial metric space](../spaces/radial-metric/index.md) is weakly contractible and is not weakly Lindelöf.
