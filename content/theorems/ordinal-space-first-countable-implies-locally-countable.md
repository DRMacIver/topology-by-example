---
name: 'First countable ordinal spaces are locally countable'
kind: implication
hypotheses: [ordinal-space, first-countable]
conclusion: locally-countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.locallyCountable
---
## Statement

First countable ordinal spaces are locally countable.

## Proof

We prove by induction on $x$ that $[0,x]$ is countable. The least point
is immediate. Otherwise take a countable local basis at $x$, shrinking
each member to an interval $(a_n,x]$ with $a_n<x$. For every $y<x$ some
basis member misses $y$, so $y\leq a_n$ for some $n$. Thus
$$
[0,x]=\{x\}\cup\bigcup_{n\in\mathbb N}[0,a_n]
$$
is countable by induction. These initial segments are
[open](ordinal-space-implies-compact-open-basis.md). $\blacksquare$
