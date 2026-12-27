---
name: 'Simultaneous trace extensions at weight at most $\aleph_1$'
kind: general
concerns:
  properties: [compact, zero-dimensional, completely-regular, separable]
status: lean
lean: TopologyByExample.MooreTraces.adapted
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Theorems 1.3 and 2.3, pp. 148–149, and §4, pp. 153–155'
---
## Statement

Let $X$ be nonempty with a base of size at most $\aleph_1$.
There is an [integer trace extension](../families/moore-trace-extensions/index.md)
of $X$ using a base of size at most $\aleph_1$ and representing
every finite membership pattern. A single such extension can
preserve compactness, zero-dimensionality, complete regularity
and quasi-developability whenever they hold in $X$.

## Proof

Choose a [suitable base](moore-trace-suitable-base.md)
of size at most $\aleph_1$ and
[represent its finite membership patterns](moore-trace-representation.md).
Every nonempty member has an infinite trace. Simultaneous membership
in disjoint sets occurs only finitely often, as does belonging
to a set and missing every member of a given finite cover of it.
These are the required trace conditions.

The finite patterns give
[compactness when $X$ is compact](../families/moore-trace-extensions/values/compact.md).
The choices of the base give the three other transfers by
[lifting clopen sets](../families/moore-trace-extensions/values/zero-dimensional.md),
[interpolation](../families/moore-trace-extensions/values/completely-regular.md)
and [lifting the open families](../families/moore-trace-extensions/results/quasi.md). $\blacksquare$
