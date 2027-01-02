---
name: 'A countable set preserving both transversal dichotomies and all five $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.simultaneous_support
---
## Statement

Fix a point $x$ of a space $X$. There is a countable set
$D\subseteq X$ containing $x$ with the following property.

For every embedding $f\colon Y\to X$ with $D\subseteq f[Y]$ and
every $y\in Y$ with $f(y)=x$, each of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies holds at $y$ exactly when it holds at $x$.

## Proof

For each condition failing at $x$, choose one sequence of countably
infinite sets witnessing the failure. Include $x$ and all the points
of all the chosen sets in $D$, and no others. This gives a countable
set even if no condition fails.

Identify $Y$ with $f[Y]$, so $y$ corresponds to $x$. A set in this
subspace converges to $x$ there if and only if it does so in $X$,
since the neighbourhoods in the subspace are traces of neighbourhoods
in $X$.

*Conditions holding at $x$ persist in the subspace.* For the
[$\alpha$-properties](alpha-properties-hereditary.md), a solution
lies in the union of the input sets. For either dichotomy, take
disjoint rows in the subspace such that every thinning admits the
required convergent transversal there. These transversals still
converge in $X$. Intersect the set given by the dichotomy at $x$
with the union of the rows. It converges in the subspace and keeps
all its intersections with the rows.

*Failures at $x$ persist in the subspace.* All the chosen rows lie
in $D$. A solution in the subspace to a failed $\alpha$-condition
would also solve the same problem in $X$. For a failed dichotomy,
every thinning of the chosen rows admits a convergent transversal
of the required kind in $X$. Each transversal lies in the union
of the rows, so it still converges in the subspace. For the full
dichotomy no set converging to $x$ in $X$ contains almost all of
infinitely many of the chosen rows. For the partial dichotomy no
such set meets infinitely many of the chosen rows in infinite sets.
The same obstruction remains in the subspace in either case.
$\blacksquare$
