---
name: 'Cofinite capture on the grid with height bounds'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
  spaces: [height-bound-grid]
status: lean
lean: TopologyByExample.Alpha.Transversal.Paths.bounded_full
---
## Statement

Use the [second test on binary words](transversal-path-tests.md) with
any positive scale as specified there.
Suppose $S_r\subseteq D$ for $r\in\mathbb N$ are infinite sets passing
the test. Suppose also that whenever we thin each $S_r$ to an infinite
$T_r$, some set passing the test meets every $T_r$.
Then a single set passing the test contains all but finitely many
points of $S_r$ for **every** $r$. The rows may overlap.

## Proof

Call a set *small* if its intersection with each $S_r$ is finite.
The bound here must work in all rows at once. At a path outside
$R\cup L$ we want a small cone. At $b_i$ we want a cone $U$ on
which the excess set
$$
 H_i(U)=\{(p,m)\in U:m>f_i(|p|)\}
$$
is small.

*Common depth.* In either case write $E_k$ for the set to be made
small, at depth $k$. The $E_k$ decrease, and every set passing the
test misses some $E_k$. For each $r$ take the least $k_r$ such that
$S_r\cap E_{k_r}$ is finite. When $k_r>0$ thin the row to the infinite
set $S_r\cap E_{k_r-1}$. Leave the other rows unchanged.
A set passing the test meets every thinned row. It misses some $E_k$,
so $k_r\le k$ for all $r$. Thus $E_k$ is small.

*One small set per cone.* The cones depend only on finite words, so
there are countably many. Choose a small set $M(U)$ for each cone $U$
by the following rule.

* If $U$ is small take $M(U)=U$.
* Otherwise take $M(U)=H_j(U)$ for the least $j$ making this set
  small, if such a $j$ exists.
* In the remaining case take $M(U)=\varnothing$.

Whenever $H_i(U)$ is small, every point in it of sufficiently great
word length belongs to $M(U)$. In the second case this follows from
$j\le i$ and eventual domination. The choice of $j$ uses all scale
indices, regardless of whether $b_j$ runs through the cone.

*Capture.* Enumerate the cones $U$ by their defining words.
In row $r$ remove $M(U)$ for the first $r$ cones and let $A$
be the union of the remainders. Only
finitely many points were removed per row. Each $M(U)$ meets $A$
finitely since only finitely many rows contribute points to it.

At a path outside $R\cup L$ take the small cone $U$ found above.
The intersection $A\cap U$ is finite, so a deeper cone misses $A$.
At $b_i$ choose a cone $U$ there with $H_i(U)$ small. Take a depth
large enough for the comparison with $M(U)$ and greater than every
word length in $A\cap M(U)$. In this deeper cone all points of $A$
satisfy the required height bound. $\blacksquare$
