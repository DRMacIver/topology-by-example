---
name: Modified Fort space
aliases: [modified Fort topology]
cross_ids:
  steen-seebach: [27]
  pi-base: S000024
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ModifiedFort ℝ"
  module: TopologyByExample.Spaces.ModifiedFort
forms:
  subject: the modified Fort space
---
## Definition

Let $N$ be a set and let $\infty_1$, $\infty_2$ be two points not in $N$. The **modified Fort
space** on $N \cup \{\infty_1, \infty_2\}$ has as open sets every subset of $N$ and every set
containing $\infty_1$ or $\infty_2$ that contains all but finitely many points of $N$. These sets
form a topology: a union of open sets either lies in $N$ or contains a member that contains a new
point and all but finitely many points of $N$, and then so does the union; an intersection of two
open sets either lies in $N$ or contains a new point, and then both sets contain a new point, so
each misses only finitely many points of $N$, and so does the intersection.

Here $N = \mathbb{R}$, the real line as a set. The proofs on this page use only that $N$ is
uncountable, so everything established here holds equally for the modified Fort space on any
uncountable set $N$.

## Description

Every point of $N$ is isolated, and each new point $\infty_i$ has as neighbourhoods the sets
containing it and all but finitely many points of $N$. So
[each subspace $N \cup \{\infty_i\}$ is the Fort space on $N$](results/fort-subspace.md), for
$N = \mathbb{R}$ the [uncountable Fort space](../fort-uncountable/index.md), and the whole space is
two copies of it glued along $N$.

The space is [compact](compact.md), [T₁](t1.md) and [scattered](scattered.md), but the two new
points [have no disjoint neighbourhoods](results/no-disjoint-neighbourhoods.md), so it is not
Hausdorff. Indeed [every injective sequence converges to both of them](results/injective-sequences-converge.md).
The space is [Fréchet–Urysohn](frechet-urysohn.md) without being first countable, since the new
points have [no countable neighbourhood base](first-countable.md). [Every regular open set
containing one new point contains the other](semiregular.md), so the space is
not semiregular. It is
[not extremally disconnected](extremally-disconnected.md), and the uncountably many isolated
points of $N$ show that it does
[not satisfy the countable chain condition](countable-chain-condition.md).
