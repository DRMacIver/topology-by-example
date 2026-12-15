---
name: A space that is cosmic and has finite Cantor-Bendixson rank is ultranormal
kind: implication
hypotheses:
- cosmic
- finite-cantor-bendixson-rank
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T650
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T650 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is cosmic](../properties/cosmic.md) and [has finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

$X$ [is regular Hausdorff](cosmic-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [has a countable network](cosmic-implies-countable-network.md). It follows that $X$ [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md), [is Lindelöf](hereditarily-lindelof-implies-lindelof.md), and [is normal](regular-lindelof-implies-normal.md).

It follows that $X$ [is zero-dimensional](regular-normal-finite-cantor-bendixson-rank-implies-zero-dimensional.md) and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md). Thus $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is cosmic and has finite Cantor-Bendixson rank.
* [The circle](../spaces/circle/index.md) is cosmic and is not ultranormal.
* [The cross fan](../spaces/cross-fan/index.md) has finite Cantor-Bendixson rank and is not ultranormal.
