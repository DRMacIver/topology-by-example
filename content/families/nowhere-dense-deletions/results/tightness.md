---
name: 'Two possible tightness values'
order: 15
status: lean
lean: TopologyByExample.ThinDeletion.dichotomy
when: [second-countable]
---
## Statement

Let $X$ be second countable. The tightness of $X_\kappa$ is
$\aleph_0$ if every nowhere dense subset of $X$ has size
at most $\lambda$. Otherwise it is $\lambda^+$.

## Proof

*When all nowhere dense sets can be deleted.* Take
$x\in\overline A$ in the refinement. If $x\in A$, use $\{x\}$.
Otherwise choose a countable $D\subseteq A$ dense in the
original subspace $A$. Suppose a basic neighbourhood
$V\setminus N$ of $x$ misses $D$. Then in $X$,
$$
 V\cap A\subseteq\overline{V\cap D}\subseteq\overline N.
$$
Thus $V\cap A$ is nowhere dense and can be deleted,
contrary to the [closure test](closure.md).

*An upper bound without the size assumption.* For each
member $U$ of a countable original base, choose $\lambda^+$
points of $A\cap U$ or all of them if fewer. The union of
the choices has size at most $\lambda^+$. It meets every
basic neighbourhood $U\setminus N$ of $x$ with $U$ in the
base. If all points were taken this follows from $x\in\overline A$,
and otherwise $N$ is too small to remove all the chosen points.

*When a larger nowhere dense set exists.* In such a set $F$
take a [point with large traces](condensation.md) for $\mu=\lambda$.
It lies in the refined closure of $F\setminus\{p\}$ by the
[closure test](closure.md), but every subset of that punctured
set of size at most $\lambda$ is [closed](closed-discrete.md).
This gives the lower bound $\lambda^+$. $\blacksquare$
