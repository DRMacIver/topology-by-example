---
name: A space with the cofinite topology and countable π-character is countable
kind: implication
hypotheses: [has-cofinite-topology, countable-pi-character]
conclusion: countable
status: lean
lean: TopologyByExample.HasCofiniteTopology.countable_of_piCharacter
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md)
and [countable $\pi$-character](../properties/countable-pi-character.md)
is [countable](../properties/countable.md).

## Proof

The empty space is countable. Otherwise fix $x\in X$ and a countable
local $\pi$-base $\mathcal B$ at $x$. Each member of $\mathcal B$ is
nonempty and open, so its complement is finite. For each $y\ne x$, the
open neighbourhood $X\setminus\{y\}$ of $x$ contains some $B\in\mathcal B$.
Thus the countable family of finite sets $X\setminus B$ covers
$X\setminus\{x\}$, proving the claim. $\blacksquare$
