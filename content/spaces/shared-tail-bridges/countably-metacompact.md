---
value: true
status: lean
lean: instance
---
Index the members of a countable open cover as $U_i$ for
$i\in I\subseteq\mathbb N$. Assign $a$ to one member containing it.
For each $(r,n)$ assign $c_{r,n}$ and $s_{r,n}$ together to one
member containing $c_{r,n}$. Such a member always contains both.

In $U_i$ retain the points assigned to it and all its points
$s_{r,n}$ with $n\ge i$. The resulting sets still cover. Each is
open, since at a retained nonisolated point a basic neighbourhood
in $U_i$ with threshold at least $i$ lies entirely in the retained
set. Each nonisolated point belongs only to its assigned set, and
$s_{r,n}$ belongs only to its assigned set and possibly sets
with index at most $n$. Thus this open refinement is point finite.
$\blacksquare$
