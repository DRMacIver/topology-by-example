---
name: 'Removing open sets covered by fibres'
order: 25
status: lean
lean: TopologyByExample.BernsteinGroup.varying_core
---
## Statement

Let $R$ be a closed subset of a second countable space $P$ and let
$(f_i)_{i\in I}$ be maps from $P$ into a set $Y$. Suppose there is
no countable $B\subseteq Y$ such that every $p\in R$ has
$f_i(p)\in B$ for some $i$. Then $R$ contains a nonempty closed
set $K$ on which no $f_i$ is constant on any nonempty relatively open set.

## Proof

Call a patch covered if such a countable set of values works on that
patch. From $R$ delete every covered intersection with a basic open set
from a fixed countable base. The deleted set itself is covered, by taking
the union of the corresponding countable sets of values. Thus the closed
remainder $K$ is nonempty.

If some $f_i$ were constant on a nonempty open part of $K$, choose a basic
open set $U$ meeting $K$ within that part. Then $R\cap U$ would be covered
by the old values and that one constant value. This contradicts
$U\cap K\ne\varnothing$. $\blacksquare$
