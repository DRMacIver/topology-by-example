---
name: 'All finite row complement topologies are symmetrizable'
kind: general
concerns:
  properties: [symmetrizable, weakly-first-countable, has-cofinite-topology]
status: lean
lean: TopologyByExample.FiniteRows.Rows.symmetrizable
---
## Statement

For any partition into rows, the
[topology of finite row complements](finite-row-complements.md)
is [symmetrizable](../properties/symmetrizable.md).

## Proof

Give the set $I$ of occupied rows the cofinite topology and map
each point to its row. Every fibre is discrete. For nonempty
$U\subseteq X$ and $x\in U$, put
$V_x=\{p(x)\}\cup\{j:F_j\subseteq U\}$, where $F_j$ is row $j$.
The complement of $V_x$ consists of exactly the rows meeting
$X\setminus U$ other than the row of $x$. Thus $V_x$ is open
precisely when $U$ is open. The empty set passes both
[openness tests](weak-bases-fibres.md) as well.

The [cofinite base is symmetrizable](has-cofinite-topology-implies-symmetrizable.md),
and singleton balls suffice in the discrete fibres. The
[lifting theorem](symmetric-bases-fibres.md) applies. $\blacksquare$
