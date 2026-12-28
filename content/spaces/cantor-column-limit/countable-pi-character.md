---
value: false
status: lean
lean: TopologyByExample.ColumnLimit.not_countablePiCharacter
---
## Proof

Every nonempty open set contains some $(t,n)$ with $t\notin P$ and
$n\in\mathbb N$. Indeed, take $U$ and $E$ as in the [definition](index.md).
Some finite level meets $U$ in a nonempty ordinary Cantor open set.
This set is uncountable, since it contains a binary cylinder, so choose
$t$ outside $P\cup E$.

Given any countable family of nonempty open sets, make such a choice
for each member and let $F$ consist of the chosen first coordinates.
The set
$$
(C\times\{\infty\})\cup\big((C\setminus F)\times\mathbb N\big)
$$
is open, using $F$ as the exceptional set. It contains every point
of the limit level but no member of the family. $\blacksquare$
