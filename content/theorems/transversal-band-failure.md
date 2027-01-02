---
name: 'Two convergence tests forcing failure of the partial dichotomy in a product'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.failure
---
## Statement

A set *converges* to a point if each neighbourhood of the point
contains all but finitely many members of the set.

Fix a [fast dominating scale](transversal-fast-scale.md)
$(f_i)_{i<\mathfrak b}$. Let $p:D\to X$ and $q:D\to Y$ be injections
from $D=\mathbb N^3$ into two spaces. Suppose $x\in X$ and $y\in Y$
satisfy the following for every $A\subseteq D$.

* $p[A]$ converges to $x$ exactly when for each $n$ only finitely
  many $k$ occur in triples $(n,k,m)\in A$.
* $q[A]$ converges to $y$ exactly when $A$ is
  [good](transversal-band-topology.md). That is, for each $i$ and
  all sufficiently large $n$, the points of $A$ with $k\le f_i(n)$
  have $m\le f_i(n+1)$.

Then the [partial transversal dichotomy fails](../properties/partial-transversal-dichotomy.md)
at $(x,y)$ in $X\times Y$.

## Proof

We identify convergence on the paired grid with the
[two families of tests on triples](transversal-grid-partial.md).
Write $r(d)=(p(d),q(d))$. The set $r[A]$ converges to $(x,y)$
exactly when both projected sets converge to the respective points.
Indeed, the projections are continuous. Conversely, take a basic
neighbourhood $U\times V$ of $(x,y)$. Since $p$ and $q$ are injective,
the finite sets $p[A]\setminus U$ and $q[A]\setminus V$ each have
finite preimage. Together those preimages account for every $d\in A$
with $r(d)\notin U\times V$.

*From the two conditions to the tests.* For $a\in\mathbb N$ and
$i,j<\mathfrak b$ take
$$
\begin{aligned}
 E_{a,i}&=\{(n,k,m)\mid n=a,\ m\le f_i(k)\},\\
 F_{i,j}&=\{(n,k,m)\mid k\le f_i(n),\ f_i(n+1)<m\le f_j(n)\}.
\end{aligned}
$$
Suppose both conditions hold on $A$. Each $E_{a,i}$ meets $A$
in finitely many points, since there are only finitely many $k$
at $a$ and $m$ is bounded for each. Each $F_{i,j}$ can meet $A$
only at the finitely many exceptional $n$ for $i$. At each of
these $n$ both $k$ and $m$ are bounded.

*From the tests to the two conditions.* Suppose $A$ meets each
test finitely. If infinitely many $k$ occur at some $a$, choose
one $m(k)$ for each, extending by zero elsewhere. Some $f_i$
eventually dominates $m$, giving infinitely many points of $A$
in $E_{a,i}$. If goodness fails at $i$, choose an offending point
$(n,k(n),m(n))$ at each of infinitely many distinct $n$. Again
extend $m$ by zero. Some $f_j$ eventually dominates it, giving
infinitely many points of $A$ in $F_{i,j}$. Both are contradictions.

*The rows.* Enumerate the pairs $(n,k)$ without repetitions and
use the rows $\{r(n,k,m)\mid m\in\mathbb N\}$. They are disjoint
and countably infinite by injectivity. At fixed $(n,k)$ each test
bounds $m$, so the row on the grid meets it only finitely. Thus
each image row converges to $(x,y)$.

The scale is a [$\mathfrak b$-scale](bounding-scales.md), since
[domination implies unboundedness](bounding-dominating-splitting-numbers.md).
Thus the [grid argument for this scale](transversal-grid-partial.md)
applies to these $E_{a,i}$ and $F_{i,j}$. Choose one point from
each row of any thinning. Infinitely many of the corresponding
triples can be retained while meeting every test finitely. Their
images give a converging infinite partial transversal.

If $C$ converges to $(x,y)$, the subset
$C\cap r[D]$ still converges. Hence $r^{-1}(C)$ meets every test
finitely. By the same grid argument it has infinite intersection
with only finitely many rows. Thus $C$ cannot meet infinitely many
rows in infinite sets. $\blacksquare$
