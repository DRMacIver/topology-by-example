---
name: A space with a point whose closure is the whole space is hyperconnected
kind: general
status: lean
lean: TopologyByExample.preirreducibleSpace_of_forall_specializes
concerns:
  properties: [hyperconnected]
---
## Statement

Let $X$ be a space with a point $p$ whose closure $\overline{\{p\}}$ is $X$.
Then $X$ is [hyperconnected](../properties/hyperconnected.md): any two nonempty open sets
of $X$ meet.

## Proof

Every point $x \in X$ lies in $\overline{\{p\}}$, so every open set containing $x$
meets $\{p\}$, that is, contains $p$. So every nonempty open set contains $p$, and
any two of them meet at $p$. $\blacksquare$

The hypothesis is that every point lies in the closure of $p$, not that $p$ lies in the
closure of every point: in the set $\{p, a, b\}$ whose open sets are $\{p, a, b\}$ and
the subsets of $\{a, b\}$, the point $p$ lies in the closure of every point, but the
nonempty open sets $\{a\}$ and $\{b\}$ are disjoint.
