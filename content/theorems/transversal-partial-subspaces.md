---
name: 'A subspace test for the partial transversal dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.partialDichotomy
---
## Statement

Suppose a family $\mathcal K$ of subspaces of $X$
[covers convergence on countable sets](transversal-full-subspaces.md).
Then $X$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if each member of $\mathcal K$ does.

## Proof

*From the subspaces to $X$.* Let $(S_i)$ be disjoint rows converging
to $x$. Suppose no set converging to $x$ meets infinitely many of
these rows in infinite sets. Choose $K_n$ as in the hypothesis for
$D=\{x\}\cup\bigcup_i S_i$. We construct a thinning with no converging
infinite partial transversal.

At stage $n$, write $R_i$ for the rows remaining from earlier stages.
For every $i$ with $R_i\cap K_n$ finite, remove that intersection.
For the other indices first restrict to $R_i\cap K_n$. If there are
infinitely many such indices, apply the partial dichotomy in $K_n$
to those restricted rows. Its first alternative would have held for
the original rows. Thin them so that no converging set in $K_n$ meets
infinitely many of them, since one could choose a partial transversal
from those meetings. If there are only finitely many indices, this
already holds. Thus any set in $K_n$ converging to $x$ meets only
finitely many of the rows left at this stage.

For $T_i$ take row $i$ just after stage $i$. A partial transversal
converging to $x$ is contained in some $K_n$ apart from finitely
many points. For $i\ge n$, $T_i$ is contained in row $i$ as it
stood just after stage $n$. The part of the transversal in $K_n$
therefore meets only finitely many $T_i$. Disjointness ensures that
its finitely many remaining points also meet only finitely many
$T_i$. Hence its domain is finite.

*From $X$ to each subspace.* Any partial transversal converging in a
subspace converges in $X$. A converging set supplied by the first
alternative in $X$ can be intersected with the subspace, preserving
all the row intersections. $\blacksquare$
