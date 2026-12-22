---
name: Sequence with $2^{\mathfrak{c}}$ limit points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OriginsOfSequenceLarge.Space
  module: TopologyByExample.Spaces.NonHausdorffCounterexamples
forms:
  subject: the sequence with $2^{\mathfrak{c}}$ limit points
---
## Definition

Let $X = \mathbb{N} \sqcup \mathcal{P}(\mathbb{R})$. A subset $U \subseteq X$
is open if and only if, whenever $U$ contains some $\alpha \in \mathcal{P}(\mathbb{R})$,
the set $\{n \in \mathbb{N} : n \notin U\}$ is finite. Thus each $n \in \mathbb{N}$
is isolated, and basic open neighbourhoods of each limit point $\alpha \in \mathcal{P}(\mathbb{R})$
are the sets $\{\alpha\} \cup \{n \in \mathbb{N} : n \ge k\}$ for $k \in \mathbb{N}$.

## Description

The space is [locally Hausdorff](locally-hausdorff.md), [locally compact](locally-compact.md),
[first countable](first-countable.md), [separable](separable.md), and [$T_1$](t1.md), yet
[not Hausdorff](t2.md) because any two limit points share all sufficiently large points of
$\mathbb{N}$ in every pair of their neighbourhoods. It is [disconnected](connected.md) since
each $n \in \mathbb{N}$ is clopen, has [finitely many homeomorphism orbits](finitely-many-orbits.md)
(just $\mathbb{N}$ and $\mathcal{P}(\mathbb{R})$), and has cardinality $2^{\mathfrak{c}}$
— [at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md) and
[strictly greater than $\mathfrak{c}$](cardinality-at-most-c.md).
