---
name: Groupable ω-subcovers give the Reznichenko property for pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.t1, ~arg1.omega-choose-groupable, ~arg2.metrizable, result.reznichenko]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reznichenko_of_groupable
lean_proof: 'fun h ↦ @TopologyByExample.PointwiseFunctionSpace.reznichenko_of_groupable X _ h Y _'
---
## Statement

Let $X$ be a [$T_1$ space](../properties/t1.md) in which every open
$\omega$-cover has a [groupable ω-subcover](../properties/omega-choose-groupable.md).
For every [metrizable](../properties/metrizable.md) space $Y$, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Reznichenko property](../properties/reznichenko.md).

## Proof

For finite $X$ the function space embeds into a finite product of
metrizable spaces. It is first countable and $T_1$, so
[the conclusion follows](frechet-urysohn-t1-implies-reznichenko.md).

Suppose $X$ is infinite. Choose distinct points $z_n\in X$ and a
compatible metric $d$ on $Y$. Let $f\in\overline A\setminus A$.
Since $X$ is [ω-Lindelöf](omega-choose-groupable-implies-omega-lindelof.md),
[countable tightness](pointwise-function-space-countable-tightness.md)
gives a countable $C\subseteq A$ with $f\in\overline C$. Assign distinct
natural numbers $r(g)$ to the functions $g\in C$.

For $g\in C$ and $0\le n\le r(g)$ put
$$
U_{g,n}=\{x\in X:d(g(x),f(x))<1/(n+1)\}\setminus\{z_n\}.
$$
These proper open sets form an $\omega$-cover. Indeed, given a finite
$F\subseteq X$, choose $n$ with $z_n\notin F$. Removing the finitely
many functions of rank less than $n$ from $C$ preserves $f$ in its
closure, since the function space is $T_1$. A remaining function
approximates $f$ on $F$ to within $1/(n+1)$.

[Group the labels](groupable-indexed.md) and project each finite
block to its functions. To approximate $f$ on $F$ to within $\varepsilon$,
choose $N$ with $1/(N+1)<\varepsilon$ and test the grouping on
$F\cup\{z_0,\ldots,z_{N-1}\}$. Each sufficiently late block contains a
label covering this entire set. Its precision index is at least $N$.
Thus the projected blocks eventually meet every neighbourhood of $f$.

Each $g$ occurs in at most $r(g)+1$ labels, so the projected blocks
are point-finite. [Thinning them](reznichenko-point-finite.md)
gives disjoint blocks as required. $\blacksquare$
