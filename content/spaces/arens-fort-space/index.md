---
name: Arens–Fort space
aliases: [Arens-Fort space]
cross_ids:
  steen-seebach: [26]
  pi-base: S000023
construction: base
lean:
  type: TopologyByExample.ArensFort
  module: TopologyByExample.Spaces.ArensFort
references:
  - {source: steen-seebach-2e, locator: "Example 26", note: "the same space, with the same special point"}
---
## Definition

Let $X = \mathbb{N} \times \mathbb{N}$ (with $\mathbb{N} = \{0, 1, 2, \dots\}$),
$p = (0, 0)$, and for $m \in \mathbb{N}$ let $C_m = \{m\} \times \mathbb{N}$ be
the $m$-th column. A set $U \subseteq X$ is open if $p \notin U$, or if
$p \in U$ and $C_m \setminus U$ is finite for all but finitely many $m$.

This is a topology: the condition for sets containing $p$ is preserved by
supersets (so by unions with anything) and by finite intersections, since
$C_m \setminus (U \cap V) = (C_m \setminus U) \cup (C_m \setminus V)$.

## Description

A countable Hausdorff space that is not first countable: every point other
than $p$ is isolated, and $p$ has no countable neighbourhood base.

Equivalently, every point other than $p$ is isolated, and the neighbourhoods of
$p$ are exactly the sets that contain $p$ together with all but finitely many
points of each of all but finitely many columns.
