---
name: Convergent strategies give countable bases along compact sets
kind: general
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.basisOnCompact
concerns:
  properties: [convergently-strongly-choquet, t1, compact, second-countable]
---
## Statement

Let $K$ be a compact subset of a
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
[$T_1$ space](../properties/t1.md) $X$. There is a countable family of
open subsets of $X$ whose members containing $x$ form a neighbourhood
base at $x$ in $X$ for every $x\in K$.

## Proof

Fix a convergent strategy. As in the [proof of countable type](convergently-strongly-choquet-implies-countable-type.md),
form a tree of finite plays. The root has region $X$. Given a finite
level whose regions cover $K$, for each $x\in K$ choose a region
containing $x$ and extend its play by marking $x$ there. The replies
are open and cover $K$. Keep finitely many that still cover $K$ as
the next level, each with its parent and play.

All the regions together form a countable family. Fix $x\in K$.
The regions containing $x$ form a subtree meeting every level, since
a child region lies inside its parent. By König's lemma this finitely
branching subtree has an infinite branch. Its successive regions are
the marked sets in a play, so they form a neighbourhood base at some
point $y$. Every neighbourhood of $y$ contains $x$. Since $X$ is
$T_1$, we have $y=x$. $\blacksquare$
