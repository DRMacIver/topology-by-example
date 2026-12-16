---
name: Arens–Fort space
aliases: [Arens-Fort space]
cross_ids:
  steen-seebach: [26]
  pi-base: S000023
conditions:
  - {condition: nonempty, status: lean, lean: instance}
construction: base
lean:
  type: TopologyByExample.ArensFort
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
references:
  - {source: steen-seebach-2e, locator: "Example 26", note: "the same space, with the same special point"}
forms:
  subject: the Arens–Fort space
---
## Definition

Let $X = \mathbb{N} \times \mathbb{N}$, let $p = (0, 0)$, and for
$m \in \mathbb{N}$ let $C_m = \{m\} \times \mathbb{N}$ be the $m$-th column. A
set $U \subseteq X$ is open if $p \notin U$, or if $p \in U$ and
$C_m \setminus U$ is finite for all but finitely many $m$.

This is a topology. The condition for sets containing $p$ is preserved by
supersets, so by unions with arbitrary sets, and by finite intersections, since
$C_m \setminus (U \cap V) = (C_m \setminus U) \cup (C_m \setminus V)$.

Every point $x \ne p$ is isolated, since $\{x\}$ does not contain $p$ and so
is open. A set $N$ is a neighbourhood of $p$ exactly when it contains $p$
together with all but finitely many points of each of all but finitely many
columns. Indeed, such a set is itself open; conversely, if $N$ contains an open
set $U \ni p$, then $U$ satisfies this condition, and so does its superset
$N$.

## Description

The space is a [countable](countable.md) [Hausdorff](t2.md) space in which
every point other than $p$ is isolated. The point $p$ is not isolated, so it lies
in the closure of the other points, but
[no sequence of points other than $p$ converges to $p$](results/no-sequence-converges-to-p.md),
so the space is [not sequential](sequential.md). Since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md)
and [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md),
it is not first countable. Since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md)
and [metrizable spaces are first countable](../../theorems/metrizable-implies-first-countable.md),
it is neither second countable nor metrizable.
