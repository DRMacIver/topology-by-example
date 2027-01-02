---
name: 'Countable bases at closed points of compact sets under convergent play'
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.basisOnCompact_of_minimal
concerns:
  properties: [convergently-strongly-choquet, compact, first-countable]
---
## Statement

Let $K$ be a compact subset of a
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
space $X$. There is one countable family of open subsets of $X$
which supplies a neighbourhood base in $X$ at every $x\in K$ for
which $\{x\}$ is closed in $X$.

## Proof

Build the [finite levels of plays covering $K$](convergent-choquet-bases-on-compact-sets.md)
using a convergent strategy, starting with the whole space. At each
level, mark each point of $K$ in one of the open regions containing it,
then choose finitely many replies still covering $K$. Keep these as
the next level, each with its parent. The regions form a countable family.

Fix $x\in K$ with $\{x\}$ closed in $X$. The regions containing $x$
form a finitely branching tree with nodes at every level. By König’s
lemma there is an infinite branch. It gives a play whose moves form
a neighbourhood base at some $y$. Every neighbourhood of $y$ contains
$x$, so $y\in\overline{\{x\}}=\{x\}$. Thus the same family works at
every such $x$. $\blacksquare$
