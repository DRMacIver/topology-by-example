---
name: $W$-space
aliases: []
role: secondary
cross_ids:
  pi-base: P000187
lean: TopologyByExample.WSpace X
lean_invariant: TopologyByExample.WSpace.invariant
forms:
  adjective: a $W$-space
  predicate: is a $W$-space
  negation: is not a $W$-space
  plural: are $W$-spaces
  plural_negation: are not $W$-spaces
---
## Definition

At a point $x$, the first player chooses a neighbourhood $U_n$ of $x$ in round $n$, and the second chooses $x_n\in U_n$. The first player wins if $x_n\to x$.

A **$W$-space** is a space in which the first player has a winning strategy at every point.

## Motivation

$W$-spaces are defined by a point-open topological game designed to capture
spaces whose local convergence behaviour resembles that of
[first countable](first-countable.md) spaces. Every first countable space is a
$W$-space, and every $W$-space is [Fréchet–Urysohn](frechet-urysohn.md), making
the property a key tool in the study of convergence and products of
Fréchet–Urysohn spaces.
