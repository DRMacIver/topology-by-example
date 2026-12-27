---
name: A countable set with dense open neighbourhoods
order: 6
when: [separable, t1, baire, crowded]
status: lean
lean: TopologyByExample.CountableDeletion.dense_neighbourhoods
---
## Statement

Let $X$ be separable, $T_1$ and Baire, without isolated points.
There is a countable set $D\subseteq X'$ such that every open set of
$X'$ containing all but finitely many points of $D$ is dense in $X'$.

## Proof

Since $X$ is Baire and its singletons are closed with empty interior,
every nonempty open subset of $X$ is uncountable.
Take a countable dense set $D$ in $X$. The
[dense neighbourhood criterion](../../../theorems/cofinite-neighbourhoods-deletions.md)
applies to the identity $X'\to X$ and gives the assertion. $\blacksquare$
