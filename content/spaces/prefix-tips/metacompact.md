---
value: true
status: lean
lean: TopologyByExample.PrefixTips.metacompact
---
Choose a member $W$ of the open cover containing $p$. Let
$T=\{s:y_s\notin W\}$ and let $E$ be the set of $a\in I$ for
which infinitely many prefixes of $e_a$ lie in $T$. By
[admissibility](index.md), $E$ is finite.

For each $s\in T$, choose a cover member $U_s$ containing $y_s$
and put
$$
V_s=U_s\cap\left(\{y_s\}\cup
  \{a\in I\setminus E:s\text{ is a prefix of }e_a\}\right).
$$
The set in parentheses is open, since it contains every point
with prefix $s$ except possibly the finitely many in $E$. Thus
$V_s$ is open.

Use $W$, all these $V_s$, and the singletons of isolated ordinals.
Each tip belongs to at most one $V_s$. An ordinal in $E$ belongs
to none, and an ordinal outside $E$ belongs to only finitely many
by the definition of $E$. This gives a point-finite open refinement.
$\blacksquare$

It follows that the space is
[countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md).
