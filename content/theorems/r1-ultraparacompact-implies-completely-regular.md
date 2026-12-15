---
name: A space that is R₁ and ultraparacompact is completely regular
kind: implication
hypotheses:
- r1
- ultraparacompact
conclusion: completely-regular
status: lean
lean: TopologyByExample.ForbiddenTriples.T633
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T633 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is R₁](../properties/r1.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is completely regular](../properties/completely-regular.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is R₀](r1-implies-r0.md). Thus $X$ [is completely regular](normal-r0-implies-completely-regular.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not completely regular and is R₁.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not completely regular and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is R₁ and is ultraparacompact.
