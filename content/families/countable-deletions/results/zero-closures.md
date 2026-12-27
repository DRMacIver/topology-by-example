---
name: 'Open sets have zero-set closures'
order: 14
when: [regular, hereditarily-lindelof]
status: lean
lean: TopologyByExample.CountableDeletion.zero_closure
---
## Statement

For a regular hereditarily Lindelöf $X$, the closure in $X'$ of
each open set of $X'$ is a [zero set](../../../glossary/zero-and-cozero-sets.md).

## Proof

Let $U$ be open in $X'$ and take the closure there. By the
[open-set description](open-difference.md), its exterior
$X'\setminus\overline U$ is contained in an open set $O$ of $X$ with
$O\cap\overline U$ countable. In particular $A=O\cap U$ is countable
and [closed in $X'$](../values/countable-sets-closed.md). It is open
as well. Since $O$ is open, every point of $O\cap\overline U$ lies in
the closure of $A$ and hence already in $A$. Consequently
$$
\overline U=(X\setminus O)\cup A.
$$
The first set is a zero set of $X$ by
[perfect normality](../../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md)
and remains one in the finer topology. The second is the zero set of
the indicator of its complement. Take the product of the two defining
functions. $\blacksquare$
