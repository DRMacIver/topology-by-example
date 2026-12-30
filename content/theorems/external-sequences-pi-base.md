---
name: 'Refinements of dense subspaces by external sequences preserve countable π-weight'
kind: general
concerns:
  properties: [countable-pi-weight]
status: lean
lean: TopologyByExample.SequenceApex.Trace.pi
---
## Statement

Let $X$ be a dense subset of a space $Z$ of
[countable $\pi$-weight](../properties/countable-pi-weight.md), and let $I$
be a nonempty set. Every
[refinement of $X$ by external sequences](external-sequences-closure.md)
$s_{x,i}$ for $x\in X$ and $i\in I$ has countable $\pi$-weight.

## Proof

Intersect the members of a countable π-base of $Z$ with $X$.
These traces are nonempty open sets. Each nonempty refined open set
contains the trace of an open set $O$ containing some assigned tail.
Thus $O$ is nonempty, and the trace of a π-base member inside it
refines the given open set. $\blacksquare$
