---
name: A finite row complement topology is developable exactly when at most countably many rows are nonempty
kind: general
concerns:
  properties: [first-countable, developable, semimetrizable, gdelta-points]
status: lean
lean: TopologyByExample.FiniteRows.Rows.countable_rows_iff
---
## Statement

For the [topology of finite row complements](finite-row-complements.md),
[developability](../properties/developable.md),
[semimetrizability](../properties/semimetrizable.md)
and [first countability](../properties/first-countable.md)
are all equivalent to having at most countably many nonempty rows.

## Proof

Suppose the occupied rows have distinct natural number labels and
write $p(x)$ for the label at $x$. At level $n$ take the open cover
whose member at $x$ is
$$
V_n(x)=\{x\}\cup\{y:p(y)>n\}.
$$
Given an open neighbourhood $U$ of $x$, choose $n$ at least $p(x)$
and at least every label meeting the complement of $U$. The only
cover member containing $x$ is $V_n(x)$ and this lies in $U$.
This gives a development.

All singletons are closed. In a $T_1$ space a development gives a
semimetric, which gives first countability, which makes each
singleton a $G_\delta$. With uncountably many occupied rows every
countable intersection of nonempty open sets contains all but
countably many whole rows, so no singleton is a $G_\delta$. $\blacksquare$
