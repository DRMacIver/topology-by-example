---
name: The open sets are the sets $U \setminus C$
status: lean
lean: TopologyByExample.CountableComplementExtension.isOpen_iff
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 63, item 1, p. 85"}
---
## Statement

A set $W \subseteq \mathbb{R}$ is open in the countable complement extension topology if and only
if $W = U \setminus C$ for some set $U$ open in the Euclidean topology and some countable set
$C$.

## Proof

Call a set *special* if it is of the form $U \setminus C$ with $U$ Euclidean open and $C$
countable. We show that the special sets form a topology. Every Euclidean open set
($C = \emptyset$) and every cocountable set ($U = \mathbb{R}$) is special, and every special set
$U \setminus C = U \cap (\mathbb{R} \setminus C)$ is the intersection of a Euclidean open set and a
cocountable set. So once the special sets form a topology, it is the coarsest topology finer than
both, which proves the statement.

The sets $\emptyset$ and $\mathbb{R}$ are special, and
$(U_1 \setminus C_1) \cap (U_2 \setminus C_2) = (U_1 \cap U_2) \setminus (C_1 \cup C_2)$ is special.

*Unions.* Let $W_i = U_i \setminus C_i$, $i \in I$, be special sets, $W = \bigcup_i W_i$ and
$U = \bigcup_i U_i$, which is Euclidean open. Then $W = U \setminus (U \setminus W)$, and we show that
$U \setminus W$ is countable. The Euclidean line is second countable, so the open cover
$\{U_i\}$ of $U$ has a countable subfamily $\{U_i : i \in J\}$ with the same union. Let
$y \in U \setminus W$. Then $y \in U_i$ for some $i \in J$, and $y \notin W_i = U_i \setminus C_i$,
so $y \in C_i$. Hence $U \setminus W \subseteq \bigcup_{i \in J} C_i$, which is countable.
$\blacksquare$

In particular a countable set $C$ is closed, since its complement $\mathbb{R} \setminus C$ is cocountable and so open.
