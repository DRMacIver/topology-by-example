---
name: A Lindelöf deleted square from a point-countable base and finite discrete subspaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, point-countable-base]
conclusion: lindelof-deleted-square
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.lindelofDeletedSquare
---
## Statement

Every space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
and a [point-countable base](../properties/point-countable-base.md)
has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md).

## Proof

Let $X$ be such a space. Suppose that
$\{(x_i,y_i):i\in I\}$ is an uncountable discrete subspace of $X^2$
listed without repetition. For each $i$ take a basic rectangle
$U_i\times V_i$ isolating $(x_i,y_i)$ among these points.

For fixed $U$ there are only finitely many $i$ with $U_i=U$.
Indeed the corresponding $y_i$ are distinct and form a discrete set,
each isolated by $V_i$. Thus for any $x$ only countably many $i$
satisfy $x\in U_i$. The same applies to the $V_i$.

Fix an ultrafilter $p$ on $I$ containing all cocountable sets.
We claim that
$$
\{i:\{j:x_j\in U_i\}\in p\}\in p.
$$
Otherwise, for a set of $i$ in $p$ the set of $j$ satisfying
$x_j\notin U_i$ belongs to $p$. The further condition $x_i\notin U_j$
excludes only countably many $j$. We can therefore choose infinitely
many distinct indices satisfying both exclusions for each pair,
by intersecting finitely many members of $p$ at each step.
Their $x_i$ form an infinite discrete subspace, a contradiction.

The same claim holds with $y_i,V_i$ in place of $x_i,U_i$. Choose
an $i$ for which both inner sets belong to $p$. Their intersection
contains a $j\ne i$, contradicting the choice of the rectangles.

Thus the square has countable spread. It has a
[point-countable base](product-point-countable-base.md), so it is
[hereditarily Lindelöf](countable-spread-point-countable-base-imply-hereditarily-lindelof.md).
In particular the complement of the diagonal is Lindelöf. $\blacksquare$
