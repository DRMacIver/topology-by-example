---
name: Ellentuck topology
aliases: ['Ellentuck topology on $[\omega]^\omega$']
cross_ids:
  pi-base: S000223
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.Ellentuck
  module: TopologyByExample.Spaces.Ellentuck
references:
- source: pi-base
  locator: S000223
- source: plewik-completely-ramsey-1987
  locator: "pp. 127–128 (topology); Proposition 4, p. 132"
forms:
  subject: the Ellentuck space
---
## Definition

The points of the **Ellentuck space** are the infinite subsets of $\mathbb N$.
For a finite set $s\subseteq\mathbb N$ and an infinite set $A\subseteq\mathbb N$,
put
$$[s,A]=\{B\subseteq\mathbb N:B\text{ is infinite and }s\subseteq B\subseteq A\}.$$
These sets form a base for the topology.

Equivalently, one may require the finite stem to be an initial segment of each
member: use the sets of infinite $B$ such that $s\subseteq B\subseteq s\cup A$
and every element of $B\setminus s$ is larger than every element of $s$.

## Description

The space is [first countable](first-countable.md), [T₁](t1.md), and
[zero-dimensional](zero-dimensional.md). It has [no isolated points](has-isolated-point.md)
and has [cardinality continuum](cardinality-c.md).
