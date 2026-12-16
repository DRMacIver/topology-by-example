---
name: Diagonal sequence line
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨0⟩⟩"}
lean:
  type: TopologyByExample.DiagonalSequenceLine
  module: TopologyByExample.Spaces.RealAndMetric.Bundle07
forms:
  subject: the diagonal sequence line
---
## Definition

Index the pairs $(n, s)$, with $n \in \mathbb{N}$ and $s \colon \mathbb{N} \to \mathbb{R}$, by distinct
reals $r(n, s)$, chosen by transfinite recursion so that $r(n, s)$ lies in the closure of the range
of $s$ whenever that closure is uncountable. The *ground* points are the reals $r(0, s)$. To each
real $x$ assign a sequence converging to $x$ in the usual topology: if $x = r(n, s)$ with $n > 0$,
the range of $s$ contained in the ground set, and its closure uncountable, take a sequence of terms
of $s$ converging to $x$; otherwise take the constant sequence at $x$. The diagonal sequence line is
$\mathbb{R}$ with the topology in which $U$ is open when, for each $x \in U$, the sequence assigned to $x$
lies eventually in $U$.

## Description

Each point has a countable base of compact open neighbourhoods, the point together with a tail of
its sequence, so the space is [locally compact](locally-compact.md), [first
countable](first-countable.md) and [zero-dimensional](zero-dimensional.md). The ground points are
isolated, which makes it [scattered](scattered.md). The topology refines the usual topology of the
real line, so the space is [submetrizable](submetrizable.md). The closed sets of labels $r(n, s)$
with $n > k$ decrease to the empty set, but no open sets containing them have empty intersection,
so the space is [not countably metacompact](countably-metacompact.md).
