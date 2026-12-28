---
name: Index bounds for closed families in countably compact $\Delta$-spaces
kind: general
concerns: {properties: [delta-set-space, countably-compact]}
status: lean
lean: TopologyByExample.DeltaSetSpace.FreeFamily.longFamily
---
## Statement

Let $X$ be a [countably compact](../properties/countably-compact.md)
[$\Delta$-space](../properties/delta-set-space.md). Suppose a maximal
family $\mathcal M$ of closed sets with the finite intersection
property has empty intersection. There is a nonempty well-ordered
set $I$ and a family $(C_i)_{i\in I}$ of closed subsets of $X$ with
the following properties.

* The total intersection is empty, but
  $\bigcap_{i\le j}C_i$ is nonempty for every $j\in I$.
* Every sequence in $I$ has a strict upper bound in $I$.
* For every $i\in I$, put $I_i=\{j\in I:j\le i\}$. Every map
  $I_i^{\mathbb N}\to I$ has a strict upper bound for its range in $I$.

## Proof

Let $\kappa$ be the least size of a subfamily of $\mathcal M$ with
empty intersection. This is uncountable by countable compactness.
Any intersection of fewer than $\kappa$ members of $\mathcal M$
belongs to $\mathcal M$. Otherwise, by maximality, one more member
would make the intersection empty.

Take $I$ to be the initial ordinal of cardinality $\kappa$, and
enumerate a witnessing subfamily as $(C_i)_{i\in I}$. Each $I_i$
has size less than $\kappa$, so each initial intersection belongs
to $\mathcal M$. Choose $r:X\to I$ with $x\notin C_{r(x)}$ for each
$x$. Extend $\mathcal M$ to an ultrafilter $\mathcal U$ on $X$.
Since $r(x)>i$ on the initial intersection through $i$, the map
$r$ is unbounded on every member of $\mathcal U$.

For any map $f:X\to I_i$, only finitely many fibres meet every
member of $\mathcal M$. Otherwise, choose countably many distinct
such fibres and assign the value $n$ on the $n$th, zero elsewhere.
This contradicts the [boundedness of natural-valued maps on some member](delta-set-space-maximal-closed-family.md).
For each of the other fibres choose a member of $\mathcal M$ missing
it. These fewer than $\kappa$ chosen members have intersection in
$\mathcal M$. Consequently finitely many fibres of $f$ have union
in $\mathcal U$, and one of them belongs to $\mathcal U$.

By [countable completeness](delta-set-space-maximal-closed-family.md),
the same conclusion holds for maps $X\to I_i^{\mathbb N}$, by taking
one fibre in $\mathcal U$ for each coordinate and intersecting.
It also holds for maps $X\to\mathbb N$.

For either $Y=I_i^{\mathbb N}$ or $Y=\mathbb N$, suppose a map
$g:Y\to I$ had no strict upper bound. For every $x$ choose
$f(x)\in Y$ with $r(x)\le g(f(x))$. A fibre of $f$ belonging
to $\mathcal U$ would bound $r$ there, a contradiction.
$\blacksquare$
