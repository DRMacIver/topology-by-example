---
name: Scott spaces from finite requirements on rows
kind: general
concerns:
  properties: [t0, scott, compact-open-basis]
status: lean
lean: TopologyByExample.RowIncidence.Family.properties
---
## Statement

Let $I,D$ be sets. For each $i\in I$ write $R_i=\{i\}\times D$ for
the corresponding row of $I\times D$. Let $\mathcal P$ be a family of
subsets of $I\times D$, closed under taking subsets and containing
$\varnothing$ and every row. Call its members *tests*.

Adjoin to the tests a distinct point $d_i$ for each $i\in I$, called
the foot of row $i$. Write
$$
\uparrow F=\{t\in\mathcal P:F\subseteq t\}.
$$
The *row incidence space* $X$ has as a basis all $\uparrow F$ for
finite $F\subseteq I\times D$, together with all
$$
B(i,A)=\{d_i\}\cup\uparrow(\{i\}\times A)
\qquad(i\in I,\ A\subseteq D\text{ finite}).
$$

Then $X$ is a [$T_0$](../properties/t0.md)
[Scott space](../properties/scott.md) with a
[basis of compact open sets](../properties/compact-open-basis.md).
The intersection of two compact open sets is compact.

## Proof

*The basis and order.* The proposed sets cover $X$. On the tests, an
intersection of two basic sets amounts to imposing the union of their
finite requirements. The intersection includes a foot precisely when
both sets are of the form $B(i,A)$ for the same $i$, and then it is
$B(i,A_1\cup A_2)$. Thus the sets form a basis.

The [specialisation order](../glossary/specialisation-preorder.md)
on tests is inclusion, as witnessed by the requirements consisting of
a single entry. Each foot is minimal, since all tests and all other
feet have neighbourhoods omitting it. Moreover $d_i\le t$ for a test
$t$ exactly when $R_i\subseteq t$, by the neighbourhoods $B(i,A)$.
This is a partial order, so $X$ is $T_0$.

*Compactness.* If $\uparrow F$ is nonempty, $F$ is a test by closure
under subsets. Any open set containing $F$ contains $\uparrow F$.
Hence every basic set of the first form is compact, and so is every
$B(i,A)$ by adjoining one point. Each compact open set is a finite
union of basic sets. Closure of the basis under binary intersections
now gives the assertion about intersections.

*Open sets are Scott-open.* Let $E$ be a nonempty directed subset
having a supremum. If it contains only feet it is a singleton.
Otherwise its tests are cofinal in $E$, since a common upper bound of
a point and a test must be a test. Their union is contained in any
upper bound of $E$, so it too is a test. It is therefore the supremum.
Each finite subset of the union lies in one of the tests of $E$ by
directedness. Thus every open set containing the supremum meets $E$,
and open sets are upper sets by the definition of the order.

*Scott-open sets are open.* A test $t$ is the supremum of the directed
family of its finite subsets. A Scott-open set containing $t$ contains
some finite $F\subseteq t$, hence $\uparrow F$. If it contains $d_i$,
it also contains $R_i$ and therefore $\uparrow F$ for some finite
$F\subseteq R_i$. Writing $F=\{i\}\times A$ gives a neighbourhood
$B(i,A)$ of $d_i$ inside the set. $\blacksquare$
