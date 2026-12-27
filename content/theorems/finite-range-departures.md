---
name: Only countably many principal values can be lost in a connected family
kind: general
concerns:
  properties: [connected, second-countable]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.countable_departures
---
## Statement

Let $P$ be connected and second countable and
$H:P\times X_A\to X_B$ continuous, with the
[finite-range spaces](../spaces/finite-range-evaluations/index.md).
Only countably many $b\in B$ admit $a\in A$ and $p,q\in P$ with
$H(p,e_a)=e_b$ and $H(q,e_a)\ne e_b$.

## Proof

*Choose a departure for each value.* For each such $b$ fix a
witness $a_b$. The parameters at which the corresponding value
equals $e_b$ form a nonempty proper closed set. Choose a boundary
point $p_b$ in it. Arbitrarily near $p_b$ the value lies outside
$D_B$, since [no other evaluation is near $e_b$](finite-range-discrete.md).

*Choose countably many test coordinates.* Use the binary functions
in $X_A$, with cylinders specifying exact values on finitely many
coordinates. For each $t$ in a countable dense subset of $P$, choose
a maximal pairwise disjoint family of cylinders on which $H(t,-)$
has image of uniform diameter at most $1/8$. Such a family exists
by the union of chains. It is countable, since for each fixed
number of coordinates an infinite subfamily would violate
[binary compatibility](infinite-compatible-binary-specifications.md).
Let $C$ be the countable set of coordinates used by all these families.

*Separate the witnesses.* The pairs $(p_b,e_{a_b}|_C)$ in
$P\times\{0,1\}^C$ are distinct and isolated from one another.
Indeed for a fixed $b$ choose an open neighbourhood $V$ of $p_b$ and
a cylinder $W$ about $e_{a_b}$ such that on $V\times W$ the output
in coordinate $\{b\}$ exceeds $3/4$. Suppose $d\ne b$,
$p_d\in V$, and $e_{a_d}$ satisfies the requirements of $W$ in $C$.
Choose a dense-set time $t\in V$ taking $e_{a_d}$ outside $D_B$
and having output less than $1/4$ in coordinate $\{b\}$.
This is possible by the boundary choice, continuity and
[closedness of $D_B$](finite-range-closed.md).

Take a cylinder about $e_{a_d}$ with outputs at $t$ within $1/16$
in uniform distance of that value, imposing also the requirements
of $W$ in $C$. It has output diameter at most $1/8$, so some
chosen cylinder at $t$ meets it by maximality. That chosen cylinder
uses only coordinates in $C$, so it meets $W$ as well. Its outputs
in coordinate $\{b\}$ thus differ by more than $1/8$, a contradiction.
This proves the separation. A discrete subspace of a second
countable space is countable. $\blacksquare$
