---
name: Kannan–Rajagopalan–Hart space with a branching fan of roots
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KannanBranches.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle10
forms:
  subject: the Kannan–Rajagopalan–Hart space with a branching fan of roots
---
## Definition

Start with the [Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md).
Choose a bijection between the finite words in $\mathbb N$ and the roots
of the trees $T_i$ with $i\ge 0$. Identify these roots and $+\infty$
with the [countably branching fan](../branch-fan/index.md), using
$+\infty$ as its tip.

A set $U$ is open if $U\setminus\{+\infty\}$ is open in the original
space and, whenever $+\infty\in U$, both of the following hold.

* For all sufficiently large $i$, every nonroot of $T_i$ belongs to $U$.
* Along each branch of the fan, all sufficiently late roots belong to $U$.

These conditions are preserved by arbitrary unions and finite
intersections, since finitely many tails have a common tail.

## Description

The fan is a [closed subspace](results/closed-fan.md), so the space
[fails to be $k$-Lindelöf](k-lindelof.md). The change in topology leaves
the [continuous self-maps](results/self-maps.md) exactly the identity
and the constant maps.
