---
name: Continuum powers of separable nontrivial T₁ spaces are not countable dense homogeneous
kind: general
concerns:
  properties: [separable, t1, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.ContinuumPower.not_cdh
---
## Statement

Let $Y$ be a [separable](../properties/separable.md) [$T_1$](../properties/t1.md)
space with at least two points. Then the product $Y^{[0,1]}$ is not
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Write $P$ for the product. It has a countable dense set $D$. Indeed,
label its coordinates by distinct binary sequences. Fix a countable dense
set in $Y$. For each $k$, use all assignments of its elements to the
binary words of length $k$ to obtain points of $P$, by reading the first
$k$ digits of each label. These countably many points meet each nonempty
basic open set, since finitely many distinct labels are distinguished by
some finite initial segments of equal length.

Now relabel the coordinates bijectively by the subsets of $\mathbb N^2$.
Call a subset $S$ sparse if for all sufficiently large $n$, the set of
$m$ with $(n,m)\in S$ is finite. Finite unions of sparse sets are sparse.

Choose $a\ne b$ in $Y$ and write $p$ for the constant function with value
$a$. For each $d\in D$ and each $(n,m)\in\mathbb N^2$, replace the value
of $d$ by $b$ at every sparse coordinate $S$ containing $(n,m)$. The set
$A$ of all resulting points is countable and dense. Indeed, to meet a
basic open set choose $d$ there and a pair outside the union of the
finitely many sparse coordinates it restricts.

No sequence in $A$ converges to $p$. Otherwise choose a representing pair
for each term. For each sparse $S$ the pairs must eventually avoid $S$,
since $Y\setminus\{b\}$ is an open neighbourhood of $a$. Every finite
union of whole rows of $\mathbb N^2$ is sparse. Thus the first coordinates
of the pairs tend to infinity, making the set of all chosen pairs itself
sparse, a contradiction.

For a second countable dense set $B$, close $D$ under finitely many changes
of the following kind. At one of a fixed countably infinite set of
coordinates, replace $a$ by $b$ or any other value by $a$. Each point of
$B$ is a limit of a sequence of other points of $B$, obtained by changing
one coordinate at a time in the original point, at successively distinct
coordinates. No homeomorphism can therefore carry $A\cup\{p\}$ onto $B$.
$\blacksquare$
