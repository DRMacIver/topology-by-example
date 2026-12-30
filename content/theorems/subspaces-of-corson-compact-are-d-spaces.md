---
name: Subspaces of Corson compact spaces are D-spaces
kind: general
concerns: {properties: [corson-compact, van-douwen-d-space]}
status: lean
lean: TopologyByExample.Subspaces.dSpace_of_corsonCompact
references:
  - {source: gruenhage-2011-d-spaces, locator: "Theorem 4.3", note: "states that Corson compacta are hereditarily D-spaces"}
---
## Statement

Every subspace of a [Corson compact space](../properties/corson-compact.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Take $Y\subseteq K\subseteq\mathbb R^\Gamma$, where $K$ is compact
and each of its points has countable support. Fix an assignment of open
neighbourhoods $N(y)$ in $Y$. Write $N[D]=\bigcup_{d\in D}N(d)$.

*Finite coordinate tests.* At each $y$ choose finitely many requirements
of the form $x_\gamma\in(a,b)$, with rational endpoints, which hold at
$y$ and together imply $x\in N(y)$ for $x\in Y$. Let $P_y$ consist of
the requirements whose intervals omit zero, and $G_y$ of the rest.
At any $d\in Y$ only countably many different sets $P_y$ can be satisfied,
since their coordinates lie in the countable support of $d$.

*Partial selections.* Consider the closed discrete sets $D\subseteq Y$
with this extra property. If some $d\in D$ satisfies $P_y$, then
$y\in N[D]$. Order these sets by extension, allowing $E$ to extend $D$
if $D\subseteq E$ and $(E\setminus D)\cap N[D]=\emptyset$.

The union $U$ of a chain still has the extra property. In particular
every point $x\in\overline U$ belongs to $N[U]$, since the open
neighbourhood specified by $P_x$ meets $U$. Choose $d\in U$ with
$x\in N(d)$. The extension rule implies that $U\cap N(d)$ lies in
any chain member containing $d$. This member is closed discrete, so
$x$ cannot be an accumulation point of $U$. Thus $U$ is closed discrete
and is an upper bound. As the empty set qualifies, Zorn's lemma gives
a maximal $D$.

*Extending a partial selection.* Suppose some $d_0\in Y$ is outside
$N[D]$. Add $d_0$ at stage zero. At later finite stages add only
finitely many points at a time, each outside the neighbourhoods of
all previously selected points, including those of $D$.

Each added $d$ creates a request for each $P$ it satisfies, to cover
the points $y$ with $P_y=P$. While processing a request we may create
countably many more. Number all requests created at stage $i$ by distinct
integers $j\ge 0$ and process them at stage $1+\langle i,j\rangle$,
using an injective pairing with $\langle i,j\rangle\ge i$.

A request concerns a set $A$ of points with common $P_y$ and a list
$H_y\subseteq G_y$ of tests left at each $y\in A$. Every point of $A$
satisfies all tests in $G_y\setminus H_y$ for every $y\in A$. Initially
$H_y=G_y$. When processing the request restrict $A$ to the points still
uncovered. Let $V_y$ consist of the points of $K$ satisfying $H_y$.

* If the $V_y$ cover $K$, select the centres $y$ of a finite subcover.
  Their $N(y)$ cover $A$ by the common tests and the condition on the
  tests already removed.
* Otherwise take $z\in K$ outside the union. Each $y\in A$ has a test
  in $H_y$ failing at $z$. Only countably many tests can occur this way,
  as their intervals contain zero and their coordinates must lie in the
  support of $z$. For each such test $t$ create a request for the points
  with $t\in H_y$, removing $t$ from their lists. All these points satisfy
  $t$, so the condition on removed tests is preserved.

Every target is covered after finitely many stages. As long as it is
uncovered, the second case passes it to a later request with a strictly
shorter list.

The union $E$ of $D$ and the new selections therefore has the extra
property. Again every $x\in\overline E$ lies in some $N(d)$ for $d\in E$.
This neighbourhood meets $E$ only in $D$ and the finitely many points
added up to and including the stage of $d$, or only in $D$ if $d\in D$.
That set is closed discrete since singletons are closed. Thus $E$ is
closed discrete and strictly extends $D$, a contradiction. Hence
$N[D]=Y$. $\blacksquare$
