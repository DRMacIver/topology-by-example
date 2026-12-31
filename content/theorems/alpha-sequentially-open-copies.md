---
name: The $\alpha$ properties on a cover by sequentially open copies
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.SequentialCopies.space_iff
---
## Statement

Suppose a nonempty space $X$ is covered by subspaces homeomorphic to
$Y$, each of which is *sequentially open* in $X$. This means that
whenever a sequence in $X$ converges to a point in the subspace, the
subspace contains a tail of the sequence. Then $X$ and $Y$ agree on
each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md).

## Proof

Each property is [hereditary](alpha-properties-hereditary.md).
Since there is at least one copy of $Y$, this gives one direction.

Conversely, suppose $Y$ has the property in question. Given the
convergent sets $S_n$ at $x\in X$, choose a copy $C$ containing $x$.
Each $S_n\setminus C$ is finite, since otherwise a sequence of distinct
points in it would converge to $x$ without ever entering $C$.

The sets $S_n\cap C$ are still infinite, converge to $x$ in $C$ and
remain pairwise disjoint if that was required. Amalgamate them in
$C$. The resulting set converges to $x$ in $X$. Any row captured up to
finitely many omissions still has only finitely many omissions in the
original family. Infinite or nonempty intersections are preserved as
well. $\blacksquare$
