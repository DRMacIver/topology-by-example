---
name: 'Any two hereditary incidence tests are comparable by implication'
kind: general
concerns:
  properties: [alpha-1]
status: lean
lean: TopologyByExample.Alpha.Overlap.comparable
---
## Statement

Let $\mathcal R,\mathcal S$ be hereditary families of finite
subsets of $\mathbb N$ containing $\varnothing$. One of their
[incidence tests](alpha-incidence-labels.md) implies the other
at every point of every topological space, with the same direction
for all spaces.

## Proof

The ordinals at which each family is
[persistent](alpha-incidence-family-test.md) form an initial
segment. One segment is contained in the other. Suppose the segment
for $\mathcal S$ is contained in that for $\mathcal R$.

At a point failing [$\alpha_1$](../properties/alpha-1.md), take
its [critical ordinal](alpha-incidence-critical.md). Failure of
the $\mathcal S$ test means persistence there for $\mathcal S$,
hence also for $\mathcal R$. Thus the
[critical ordinal criterion](alpha-incidence-family-test.md) gives
failure of the $\mathcal R$ test. At an $\alpha_1$ point both tests
hold since one can capture all the rows cofinitely. This proves
the implication from $\mathcal R$ to $\mathcal S$. Exchanging the
two families gives the opposite implication when the inclusion
of the segments is reversed. $\blacksquare$
