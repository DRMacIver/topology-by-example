---
name: A locally countable T₀ space of second category with open orbits has an isolated point
kind: implication
hypotheses: [open-orbits, locally-countable, t0, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.OpenOrbitsSpace.isolated_of_secondCategory_locallyCountable_t0
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[T₀](../properties/t0.md) space of [second category](../properties/second-category.md)
with [open homeomorphism orbits](../properties/open-orbits.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

Some countable open set is nonmeagre. Otherwise the countable open
neighbourhoods would cover the space by open meagre sets, whose union
is meagre by the Banach category theorem. Thus some singleton $\{p\}$
has closure with nonempty interior, which necessarily contains $p$.

If $y\in\overline{\{p\}}$, the open orbit of $y$ contains $p$.
A homeomorphism taking $p$ to $y$ gives
$y\in\operatorname{int}\overline{\{y\}}$. This open neighbourhood of
$y$ must contain $p$, so $p\in\overline{\{y\}}$. By T₀ we have $y=p$.
Thus $\overline{\{p\}}=\{p\}$, and its nonempty interior makes $p$ isolated. $\blacksquare$
