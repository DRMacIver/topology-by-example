---
name: "Sequential fan"
aliases: ['$S_\omega$', 'sequential fan with countably many spines']
cross_ids:
  pi-base: S000131
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SequentialFan"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
forms:
  subject: the sequential fan
references:
  - {source: encyclopedia-general-topology, locator: "Article a-3, p. 13", note: 'the sequential fan with $\kappa$ spines; not first countable at its vertex'}
  - {source: encyclopedia-general-topology, locator: "Article a-4, p. 15", note: "the sequential fan is Fréchet–Urysohn"}
  - {source: encyclopedia-general-topology, locator: "Article b-4, p. 45", note: "the sequential fan as a quotient of countably many convergent sequences"}
---
## Definition

Let $X = \{v\} \cup (\mathbb{N} \times \mathbb{N})$, where $v$ is a point not in
$\mathbb{N} \times \mathbb{N}$, called the *vertex*. For $m \in \mathbb{N}$ the
*$m$-th spine* is $S_m = \{m\} \times \mathbb{N}$. A set $U \subseteq X$ is open
if $v \notin U$, or if $v \in U$ and $S_m \setminus U$ is finite for every $m$.

This is a topology: the condition on sets containing $v$ passes to supersets, so to
arbitrary unions, and to finite intersections, since
$S_m \setminus (U \cap V) = (S_m \setminus U) \cup (S_m \setminus V)$.

Every point other than $v$ is isolated, and the open sets containing $v$ are also
its basic neighbourhoods: a set is a neighbourhood of $v$ exactly when it contains
$v$ and all but finitely many points of every spine. For each $m$ the points
$(m, 0), (m, 1), \dots$ of the $m$-th spine converge to $v$, so the space is
obtained from countably many convergent sequences by identifying their limits to
the single point $v$. Every set containing $v$ is closed, since its complement
does not contain $v$.

## Description

The sequential fan is a [countable](countable.md),
[zero-dimensional](zero-dimensional.md) space in which
[every point but the vertex is isolated](almost-discrete.md). Every point in the
closure of a set is the limit of a sequence from the set, so the space is
[Fréchet–Urysohn](frechet-urysohn.md), but it is
[not first countable](first-countable.md): the vertex has no countable
neighbourhood base. So a Fréchet–Urysohn space need not be first countable, even a
countable one with a single non-isolated point. Since
[metrizable spaces are first countable](../../theorems/metrizable-implies-first-countable.md),
it is not metrizable.

[A compact subset meets only finitely many spines](results/compact-sets.md), while a
neighbourhood of the vertex meets every spine, so the vertex has no compact
neighbourhood. The
[one-point compactification of the sequential fan](../opc-sequential-fan/index.md) is
also [that of the metric fan](../opc-sequential-fan/results/metric-fan.md).
