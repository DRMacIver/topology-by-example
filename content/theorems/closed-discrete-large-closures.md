---
name: Closed discrete families with large closures of open neighbourhoods
kind: general
status: lean
lean: TopologyByExample.OrdinalFunction.closed_family_obstruction
concerns:
  properties: [normal, countably-paracompact, realcompact]
---
## Statement

Let $(p_i)_{i\in I}$ be an uncountable family of distinct points of
$X$ whose every subfamily is closed in $X$. Suppose that whenever an
open set contains uncountably many $p_i$, its closure contains all
but countably many $p_i$. Then $X$ fails
[normality](../properties/normal.md),
[countable paracompactness](../properties/countably-paracompact.md)
and [realcompactness](../properties/realcompact.md).

## Proof

*Normality.* Two disjoint open sets cannot both contain uncountably
many of the points, since each misses the closure of the other.
Partition $I$ into countably infinitely many uncountable sets $I_n$,
using $|I\times\mathbb N|=|I|$. The closed sets indexed by $I_0$ and
$I_1$ have no disjoint open neighbourhoods.

*Countable paracompactness.* The sets
$F_n=\{p_i:i\in\bigcup_{m\ge n}I_m\}$ are closed and decrease to
the empty set. For any open $U_n\supseteq F_n$, each
$\overline{U_n}$ contains all but countably many $p_i$. Their
intersection is nonempty, contradicting the
[closed-sequence criterion](countably-paracompact-closed-sequence-criterion.md).

*Realcompactness.* For a continuous $u:X\to\mathbb R$, discard the
indices mapping into any rational open interval containing the
values of only countably many indices. In total only countably many
indices are discarded. Two different remaining values would have
disjoint rational open neighbourhoods whose inverse images both
contain uncountably many $p_i$. Thus $u(p_i)$ is constant outside a
countable set of indices.

If $e:X\to\mathbb R^J$ is a closed embedding, let $r$ be the tuple
of these constant values for its coordinates. For every countable
$E\subseteq I$ the closed set $\{e(p_i):i\notin E\}$ contains $r$,
since on any finite set of coordinates all but countably many $e(p_i)$
agree with $r$. Taking $E=\varnothing$ gives $r=e(p_j)$ for some
$j$, while $E=\{j\}$ contradicts injectivity. $\blacksquare$
