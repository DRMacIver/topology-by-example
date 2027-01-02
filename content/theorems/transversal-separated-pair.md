---
name: 'Separating converging sets from sets missing a neighbourhood'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.separated_iff_network
---
## Statement

Two families $\mathcal I,\mathcal J$ of subsets of a set $D$ are
*countably separated* if there is a countable family $\mathcal W$
of subsets of $D$ such that for each $A\in\mathcal I$ and
$B\in\mathcal J$ some $W\in\mathcal W$ makes both
$$
 A\setminus W\qquad\text{and}\qquad B\cap W
$$
finite. Such a $W$ is a *separator* for $A,B$.

Let $x$ be a point of a space $X$ and $D\subseteq X$ countable.
The point $x$ may lie outside $D$. Consider two families on $D$.

* $\mathcal C_{x,D}$ consists of sets $A\subseteq D$ converging
  to $x$, meaning that $A\setminus U$ is finite for every
  neighbourhood $U$ of $x$.
* $\mathcal J_{x,D}$ consists of sets $B\subseteq D$ missing
  some neighbourhood of $x$.

The families $\mathcal C_{x,D}$ and $\mathcal J_{x,D}$ are countably
separated if and only if there is a countable
[$cs^*$-network at $x$ on $D$](transversal-network-full.md).
This is a family of subsets of $X$ such that for every open
neighbourhood $U$ of $x$ and every infinite $A\in\mathcal C_{x,D}$,
some member lies in $U$ and meets $A$ in an infinite set.

## Proof

*From separators to a network.* Include every set $W\setminus F$
where $W$ belongs to the separating family and $F$ is a finite
subset of $D$. There are only countably many such sets because
$D$ is countable.

Given $U$ and $A$ as above, separate $A$ from $D\setminus U$.
The resulting $W$ has only finitely many points outside $U$.
Deleting them gives a member of the new family inside $U$ that
contains all but finitely many points of $A$.

*From a network to separators.* Take the traces on $D$ of all
finite unions of network members, including the empty union.
This family is countable. For $A\in\mathcal C_{x,D}$ and
$B\in\mathcal J_{x,D}$ choose an open neighbourhood $U$ of $x$
disjoint from $B$. Every infinite subset of $A$ still converges
to $x$, so some network member inside $U$ meets it in an infinite set.

By the [finite union lemma](transversal-infinite-hits.md),
finitely many such members cover all but finitely many points
of $A$. Their union has trace disjoint from $B$, as required.
$\blacksquare$

## Orthogonality

For arbitrary $D\subseteq X$, the [orthogonal](transversal-single-ideal.md)
of $\mathcal J_{x,D}$ is $\mathcal C_{x,D}$. A converging set meets
each member of $\mathcal J_{x,D}$ finitely. Conversely, testing
against $D\setminus U$ for every open neighbourhood $U$ of $x$
gives convergence. $\blacksquare$

If $x\notin D$ and $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
and [T₁](../properties/t1.md), the
[reverse identity](transversal-punctured-network.md) also holds on
countable $D$. In that case a single ideal suffices to test for
the network.
