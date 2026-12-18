---
name: Binary tree with two branch limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchPair.Space
  module: TopologyByExample.Spaces.BranchFacts
forms:
  subject: the binary tree with two branch limits
---
## Definition

Take the finite binary words, including the empty word, and two further
points $p_0,p_1$. For an infinite binary sequence $b$, called a branch,
write $b\restriction n$ for its prefix of length $n$. Assign $b$ to
$p_0$ if it is eventually zero and to $p_1$ if it has infinitely many
ones.

A set $U$ is open if, for each $p_i\in U$ and each branch $b$ assigned
to $p_i$, the words $b\restriction n$ lie in $U$ for all sufficiently
large $n$. The threshold may depend on $b$. Thus the finite words are
isolated and the prefixes of each branch converge to its assigned point.

## Description

Every finite word extends to branches of both kinds. The Baire category
theorem on the space of branches shows that $p_0$ and $p_1$ have
[no disjoint neighbourhoods](t2.md). Yet [sequences suffice to detect
closure](frechet-urysohn.md), and the two points have
[regular open neighbourhood bases](semiregular.md).
