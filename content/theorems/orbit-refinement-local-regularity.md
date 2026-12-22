---
name: Local regularity and open refinements along homeomorphism orbits
kind: general
concerns: {properties: [regular, open-orbits, submetacompact, paracompact]}
status: lean
lean: TopologyByExample.OrbitRefinements.regular_of_good
---
## Statement

Suppose each point of $X$ has a [regular](../properties/regular.md)
neighbourhood in the subspace topology. Assume that for every open
cover $\mathcal U$ and $x\in X$ there are a homeomorphism $e$ of $X$
onto itself, an open cover $\mathcal V$ refining $\mathcal U$ and an
open neighbourhood $W$ of $e(x)$ with the following properties.

* Only finitely many members of $\mathcal V$ contain $e(x)$.
* Every member of $\mathcal V$ meeting $W$ contains $e(x)$.

Then $X$ is regular.

## Proof

Take an open neighbourhood $O$ of $x$. Regularity passes to subspaces,
so the interiors of the given regular neighbourhoods form an open cover
by regular subspaces. Apply the hypothesis to this cover and $x$, and
write $p=e(x)$.

For each of the finitely many $V\in\mathcal V$ containing $p$, choose
an open neighbourhood $A_V$ of $p$ in $V$ whose closure in $V$ lies
in $e(O)\cap V$. This is possible since $V$ is a subspace of a regular
member of the original cover. As $V$ is open, $A_V$ is open in $X$.

Put $A=W\cap\bigcap_{V\ni p}A_V$. This is an open neighbourhood of $p$.
If $y\in\overline A$, choose $V\in\mathcal V$ containing $y$. This
open set meets $A$, hence meets $W$ and contains $p$. Thus
$y\in V\cap\overline{A_V}\subseteq e(O)$. Consequently
$e^{-1}(\overline A)$ is a closed neighbourhood of $x$ inside $O$.
$\blacksquare$
