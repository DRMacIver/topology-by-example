---
name: A space that is ultraparacompact and has unique sequential limits is Urysohn
kind: implication
hypotheses:
- ultraparacompact
- unique-sequential-limits
conclusion: urysohn
status: lean
lean: TopologyByExample.ForbiddenTriples.T123
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T123 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is ultraparacompact](../properties/ultraparacompact.md) and [has unique sequential limits](../properties/unique-sequential-limits.md), then $X$ [is Urysohn](../properties/urysohn.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](unique-sequential-limits-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). Thus $X$ [is Urysohn](functionally-hausdorff-implies-urysohn.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is ultraparacompact and has unique sequential limits.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ultraparacompact and is not Urysohn.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) has unique sequential limits and is not Urysohn.
