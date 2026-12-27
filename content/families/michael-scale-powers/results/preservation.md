---
name: 'Products with Hurewicz spaces'
order: 12
status: lean
lean: TopologyByExample.MichaelScale.Scale.productive_hurewicz_iff
---
## Statement

The product of $M_s$ with every Hurewicz space is Hurewicz
if and only if $\mathfrak b=\aleph_1$.

## Proof

*Necessity.* A singleton as second factor gives the [necessary condition](scale.md).
*Sufficiency.* For a sequence of open covers of $M_s\times Y$ with $Y$
Hurewicz, use [finite selections on a common tail](tail.md).
The remaining points of $M_s$ are countable. Apply the Hurewicz
property on each of their copies of $Y$ and include the selections
of the first $n$ copies at stage $n$. Every point is then covered
at all sufficiently late stages. $\blacksquare$
