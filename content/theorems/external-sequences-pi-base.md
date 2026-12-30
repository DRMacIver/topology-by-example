---
name: 'Countable π-bases pass to dense refinements by external sequences'
kind: general
concerns:
  properties: [countable-pi-weight]
status: lean
lean: TopologyByExample.SequenceApex.Trace.pi
---
## Statement

Let $X$ be dense in a space $Z$ of
[countable π-weight](../properties/countable-pi-weight.md).
Assign a nonempty family of external sequences at each point.
The [refinement](external-sequences-closure.md) of $X$ has countable
π-weight.

## Proof

Intersect the members of a countable π-base of $Z$ with $X$.
These traces are nonempty open sets. Each nonempty refined open set
contains the trace of an open set $O$ containing some assigned tail.
Thus $O$ is nonempty, and the trace of a π-base member inside it
refines the given open set. $\blacksquare$
