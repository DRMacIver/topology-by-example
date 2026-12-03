---
name: Countable open neighbourhoods
status: lean
lean: TopologyByExample.NyikosDowker.physical_exists_countable_open_nhds
references:
- {source: nyikos-1999-dowker, locator: "p. 269"}
---
## Statement

Every point of $X$ has a countable open neighbourhood.

## Proof

Every point $(\alpha, k) \in X$ lies in some stage $X_\lambda = \lambda \times \mathbb{N}$
with $\lambda$ a countable limit ordinal exceeding $\alpha$. The set $X_\lambda$
is countable, and by the [coherent stages theorem](compact-clopen-bases.md) it
is open in $X$. $\blacksquare$
