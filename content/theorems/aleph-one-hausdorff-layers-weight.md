---
name: A weight bound from countably many Hausdorff subspaces at $\aleph_1$
kind: general
concerns:
  properties: [cardinality-aleph-one, coherent, d-space, core-compact, weight-at-most-c]
status: lean
lean: TopologyByExample.CoreWeight.weight_of_hausdorff_layers
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).
If $X$ is the union of countably many Hausdorff subspaces $A_n$,
then its [weight is at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Choose a family $\mathcal B$ of at most $\mathfrak c$ open sets
containing $X$ and the complements of closures of countable sets.
Close the family under finite intersections, finite unions and interiors
of countable intersections. For each member $O$ and each $x\in O$,
also include an open neighbourhood of $x$ way below $O$. Iterating
these operations through $\omega_1$ stages suffices, since every
countable family of inputs is available at a countable stage and
$\mathfrak c^{\aleph_0}=\mathfrak c$.

Write $L\ll O$ when every open cover of $O$ has a finite subfamily
covering $L$. If $L\ll O\in\mathcal B$, the neighbourhoods just
chosen yield $W\in\mathcal B$ with $L\subseteq W\ll O$ by taking a
finite union. We also use interpolation in a core-compact space to
insert an open set between two opens related by $\ll$.

Suppose $x\in U$ with $U$ open and no member of $\mathcal B$ containing
$x$ lies in $U$. We construct open sets $L_n,W_n$ and closed sets $F_n$
with
$$
x\in L_n\ll U\cap W_n,\qquad W_n\in\mathcal B,\qquad F_n\subseteq X\setminus U.
$$
Every member of $\mathcal B$ containing $L_n$ must meet $F_n$.
Start with $W_0=X$, $F_0=X\setminus U$ and $x\in L_0\ll U$.
At each step we arrange $W_{n+1}\ll W_n$, $F_{n+1}\subseteq F_n$
and $F_{n+1}\cap W_{n+1}\cap A_n=\varnothing$.

Interpolate $L_n\ll T\ll U\cap W_n$.

* If some $O\in\mathcal B$ containing $T$ misses $F_n\cap A_n$,
  keep $L_n,F_n$ unchanged. Choose $L_n\ll S\ll T$ and then
  $S\subseteq W_{n+1}\ll O\cap W_n$ with $W_{n+1}\in\mathcal B$.
* Otherwise extend the family of all members of $\mathcal B$
  containing $T$, together with $F_n\cap A_n$, to an ultrafilter.
  Finite intersections are nonempty by assumption. Its set of limits $K$
  is closed and contained in $F_n$. At most one limit belongs to $A_n$,
  since the ultrafilter contains $A_n$ and that subspace is Hausdorff.

  Set $F_{n+1}=K$ and interpolate
  $T\ll L_{n+1}\ll S\ll U\cap W_n$. Every $O'\in\mathcal B$ containing
  $L_{n+1}$ meets $K$. Indeed, choose $V\in\mathcal B$ with
  $T\subseteq V\ll O'$. Then $V$ belongs to the ultrafilter. If $O'$
  contained no limit, it would be covered by opens outside the
  ultrafilter, finitely many of which would cover $V$, an impossibility.

  Now $O=W_n\setminus\overline{K\cap A_n}$ belongs to $\mathcal B$
  and contains $U\cap W_n$. Choose $S\subseteq W_{n+1}\ll O$ with
  $W_{n+1}\in\mathcal B$. Since $T\subseteq O$, some point of
  $F_n\cap A_n$ belongs to $O$. This point lies in $F_n\cap W_n$
  but outside $F_{n+1}$.

The layers cover $X$, so $\bigcap_n(F_n\cap W_n)$ is empty.
By [stabilisation](aleph-one-way-below-stability.md) the second
case can occur only finitely many times. From some $N$ onwards both
$L_n$ and $F_n$ are constant. The interior of $\bigcap_n W_n$ belongs
to $\mathcal B$ and contains $L_N$, so it meets $F_N$. This contradicts
the empty intersection and proves that $\mathcal B$ is a basis. $\blacksquare$
