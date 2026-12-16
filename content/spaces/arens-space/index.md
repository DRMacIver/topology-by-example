---
name: "Arens space"
aliases: ['$S_2$', "Arens's space"]
cross_ids:
  pi-base: S000156
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ArensSpace"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
forms:
  subject: Arens space
references:
  - {source: encyclopedia-general-topology, locator: "Article b-4, p. 45", note: "Arens's space $S_2$, as a quotient of countably many convergent sequences"}
  - {source: encyclopedia-general-topology, locator: "Article d-3, p. 162", note: "Arens space is sequential but not Fréchet–Urysohn"}
---
## Definition

The set $X$ consists of the points $x_{m,n}$ for $m, n \in \mathbb{N}$, the points
$y_m$ for $m \in \mathbb{N}$, and one further point $z$, all distinct. For each $m$
the *$m$-th column* is $C_m = \{y_m\} \cup \{x_{m,n} : n \in \mathbb{N}\}$. A set
$U \subseteq X$ is open if

- whenever $y_m \in U$, all but finitely many of the points $x_{m,n}$,
  $n \in \mathbb{N}$, lie in $U$, and
- whenever $z \in U$, all but finitely many of the points $y_m$, $m \in \mathbb{N}$,
  lie in $U$.

These conditions are preserved by arbitrary unions, since each asks for points of
$U$ that a larger set also contains, and by finite intersections, since the union of
two finite sets is finite; so this is a topology.

The points $x_{m,n}$ are isolated. Each column $C_m$ is open, since the only point
$y_k$ it contains is $y_m$, together with every $x_{m,n}$, and it does not contain
$z$. For each $m$, the sequence $x_{m,0}, x_{m,1}, \dots$ converges to $y_m$. The
sequence $y_0, y_1, \dots$ converges to $z$. So the space is built in
two stages: each $y_m$ is the limit of a sequence of isolated points, and $z$ is the
limit of the $y_m$.

## Description

The Arens space is a [countable](countable.md), [zero-dimensional](zero-dimensional.md),
[scattered](scattered.md) space. It is [sequential](sequential.md), but it is
[not Fréchet–Urysohn](frechet-urysohn.md): the point $z$ lies in the closure of the
set of isolated points, but no sequence of isolated points converges to $z$; one
has to pass through the points $y_m$. So the sequential spaces are a strictly
larger class than the Fréchet–Urysohn spaces. Since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
it is not first countable.

Each column converges to its limit $y_m$, so the space is
[not sequentially discrete](sequentially-discrete.md).
