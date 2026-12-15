---
name: Menger products under $\mathfrak u<\mathfrak g$
origin: literature
status: open
properties: [metrizable, menger, omega-menger]
combinations: [[metrizable, menger, ~omega-menger]]
references:
  - {source: zdomskyy-2018-menger, locator: "Theorem 1.1 and Question 1.2"}
---
## Statement

Assume $\mathfrak u<\mathfrak g$. Must every [metrizable](../properties/metrizable.md)
[Menger space](../properties/menger.md) be [ω-Menger](../properties/omega-menger.md)?

Here $\mathfrak u$ is the least size of a base of a nonprincipal ultrafilter on
$\mathbb N$. A base is a subfamily of the ultrafilter such that each member of
the ultrafilter contains a member of the subfamily.

A family of infinite subsets of $\mathbb N$ is *groupwise dense* if it has
both of the following properties.

* If $A$ belongs to the family and $B$ is infinite with $B\setminus A$ finite,
  then $B$ belongs to the family.
* For each partition of $\mathbb N$ into finite intervals there are infinitely
  many intervals whose union belongs to the family.

The *groupwise density number* $\mathfrak g$ is the least size of a collection
of groupwise dense families with empty intersection.

## Equivalent product question

The question is equivalent to asking whether the product of two metrizable
Menger spaces must be Menger under the same assumption.

Suppose products preserve the Menger property for metrizable spaces.
Then every positive finite power of a metrizable Menger space $X$ is Menger.
Partition the turns of a sequence of $\omega$-covers of $X$ into infinite
blocks indexed by the positive integers. On block $n$ replace each member
$U$ by $U^n$. These sets cover $X^n$. Menger selections on that block give
finitely many original members per turn which together capture every
$n$-tuple, each in a single member. Combining the blocks gives an
$\omega$-cover.

Conversely, suppose every metrizable Menger space is $\omega$-Menger.
For two such Menger spaces $X,Y$, their disjoint sum $Z$ is metrizable
and Menger, by making finite selections on each summand and combining them.
Thus $Z$ is $\omega$-Menger. Given a sequence of open covers of $Z^2$,
the case that one has a finite subcover is immediate. Otherwise for each
cover take all open sets $U\subseteq Z$ for which $U^2$ is covered by
finitely many of its members. These form an $\omega$-cover. Indeed, around
each ordered pair in the square of a given nonempty finite set,
including the diagonal, choose a rectangle
inside a cover member. At each point intersect the finitely many coordinate
neighbourhoods chosen for it, then take the union of these intersections.
No such $U$ can equal $Z$. Taking finite selections from the $\omega$-covers
and returning to their finite witnesses shows that $Z^2$ is Menger.
Its closed subspace $X\times Y$ is Menger as well, since each relatively open member
of a cover lifts to an open set in the ambient space. Enlarge each lift
by the open complement of the subspace, make finite selections and
restrict back to the subspace. The empty subspace is Menger directly.

## What is known

The implication holds in the Miller model, where $\mathfrak u<\mathfrak g$.
Under the [continuum hypothesis](../axioms/ch.md) the
[special Luzin set](../spaces/special-luzin-set/index.md) is metrizable
and [Rothberger](../spaces/special-luzin-set/rothberger.md), [hence Menger](../theorems/rothberger-implies-menger.md),
and [fails to be ω-Menger](../spaces/special-luzin-set/omega-menger.md).
This example does not settle the question under $\mathfrak u<\mathfrak g$.
