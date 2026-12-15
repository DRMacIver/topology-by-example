---
name: A space that is a CW-complex and ultraparacompact is $\alpha_{1.5}$
kind: implication
hypotheses:
- cw-complex
- ultraparacompact
conclusion: alpha-1-5
status: lean
lean: TopologyByExample.ForbiddenTriples.T068
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T068 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is $\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

$X$ [is locally connected](cw-complex-implies-locally-connected.md), [is paracompact](cw-complex-implies-paracompact.md), and [is Hausdorff](cw-complex-implies-t2.md). It follows that $X$ [is normal](paracompact-t2-implies-normal.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is R₀](perfectly-normal-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is ultranormal](ultraparacompact-implies-ultranormal.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md), and [is first countable](alexandrov-implies-first-countable.md).

It follows that $X$ [is $\alpha_{1}$](first-countable-implies-alpha-1.md). Thus $X$ [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). $\blacksquare$

## Examples

* [The radial interval topology](../spaces/radial-interval/index.md) is not $\alpha_{1.5}$ and is a CW-complex.
* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{1.5}$ and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ultraparacompact.
