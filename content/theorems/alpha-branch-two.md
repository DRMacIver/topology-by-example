---
name: 'Two tests for $\alpha_2$ on compactified branches'
kind: general
concerns:
  properties: [alpha-2, hurewicz]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.two_iff_tests
---
## Statement

Let $T\subseteq 2^{\mathbb N}$ and write $d(x,y)$ for the first
coordinate where two **distinct** paths differ. The compactified
[Ψ-space](../families/psi-spaces/index.md) $K(T)$ of the branches
of $T$ has [$\alpha_2$](../properties/alpha-2.md) if and only if
both of the following tests hold.

* **Missing paths.** Every countable subset of $2^{\mathbb N}\setminus T$
  is contained in an ambient [$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md)
  disjoint from $T$.
* **Present paths.** Given $y_n\in T$ and infinite $L_n\subseteq\mathbb N$,
  there are infinite $M_n\subseteq L_n$ such that for every $x\in T$,
  $x\ne y_n$ and $d(x,y_n)\in M_n$ hold together for only finitely
  many $n$.

## Proof

For a finite string $p$ write $[p]$ for its cylinder. A path
*visits* $p$ if it belongs to $[p]$. As in the
[branch bound criterion](alpha-branch-borel.md), test rows of
nodes visited only finitely often by each $x\in T$.

*Necessity.* An empty family of missing paths is contained in
the empty $G_\delta$. Otherwise list the paths, repeating them
if the family is finite, and use their branches as rows.
Each $x\in T$ visits only finitely many nodes of each such row
since it differs from the missing path. Apply $\alpha_2$ to
obtain a set $B$ of nodes visited
infinitely often by every path in that family and only finitely
often by paths in $T$. The required ambient set is
$$
\bigcap_j\bigcup\{[p]:p\in B,\ |p|\ge j\}.
$$

For the second test, in row $n$ take the first departures from
$y_n$ at levels in $L_n$. At level $k$ this is the string of
length $k+1$ agreeing with $y_n$ up to $k$ and flipping bit $k$.
Each path visits at most one node of this row. Apply $\alpha_2$
and let $M_n$ consist of the selected levels at least $n$ in row
$n$. A path meeting the answer only finitely often cannot visit
selected nodes of unbounded length.

*Sufficiency.* Let the rows be $S_n$. For each $n$ choose a path
$y_n$ such that every initial segment of $y_n$ is extended by
infinitely many members of $S_n$. One obtains this by repeatedly
taking a successor with infinitely many extensions. Treat the two
types of centre separately. Skip an absent type and repeat rows
if a type occurs only finitely often but at least once.

Choose decreasing open sets $U_j$ containing all the missing
centres with $\bigcap_j U_j$ disjoint from $T$.
At stage $j$ take one node of length at least $j$ from each of the
first $j$ rows of this type, with cylinder contained in $U_j$.
Each $x\in T$ misses all sufficiently late stages.

For a centre $y_n\in T$, remove from $S_n$ its finitely many
initial segments of $y_n$. Every remaining $p$ first differs
from $y_n$ at some $k<|p|$, the same $k$ for all paths in $[p]$.
Let $L_n$ be the set of such $k$. It is unbounded by the choice
of $y_n$. Thin to $M_n$ by the second test and select a node
realising each retained level. Every path in $T$ visits nodes
in only finitely many of these rows, and visits each finitely.

The union of the two selections gives $\alpha_2$. $\blacksquare$

The first test is automatic if $T$ is
[Hurewicz](../properties/hurewicz.md), by applying the
[intermediate $\sigma$-compact set theorem](hurewicz-g-delta-hulls.md)
to the complement of the countable set. The second is automatic
on a [$\lambda$-set](alpha-branch-lambda.md).

The tests are independent. Full Cantor space
[fails the second](alpha-branch-meagre.md) and satisfies the first
vacuously. An [unbounded family of coded paths](alpha-branch-normal-size.md)
can be a $\lambda$-set and fail the first.
