---
name: The product criterion for spaces defined by relations on the branches
kind: general
concerns:
  properties: [alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Arity.Uniform.Complete.outcome
---
## Statement

Let $M$ satisfy the three conditions on
[supports on a countable matrix](alpha-4-branch-supports.md).
Use the notation $B,D,C,o,p_b,N$ of those conditions. Call a relation
$R\subseteq B\times B$ a *rule*, and write $R(b,t)$ when the
question $b$ permits answer $t$.

For a rule $R$ let $X_R$ have underlying set $C$.
Isolate all points except $o$. A *test* is a singleton or a set
$p_b[P]$ with $(P,t,a)\in M$ and $R(b,t)$ false.
A basic neighbourhood of $o$ is obtained by deleting finitely many
tests and retaining $o$ itself.

Let $(R_j)_{j\in J}$ be any family of rules. Call it *compatible*
if every choice of questions $b_j\in B$ admits a common answer
$t\in B$, meaning that $R_j(b_j,t)$ holds for all $j$.
Write $X=\prod_{j\in J}X_{R_j}$.

* $X$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and the family is compatible.
* $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md) and the
  [strong Fréchet–Urysohn property](../properties/strongly-frechet-urysohn.md)
  holds in $X$ if and only if $J$ is countable and the family is
  compatible.

## Proof

We first select diagonals when $|J|<\mathfrak c$, then give the
obstructions from incompatibility and from the size of $J$.

*The factors.* The set of cells is countable. Each topology is Hausdorff
since singletons away from $o$ are open and can be deleted at $o$.
For every branch $b$ and every $n$ the sequence $p_b(n,m)$ converges to $o$ as
$m\to\infty$. It visits each singleton at most once, and membership
in any $p_w[P]$ requires $(n,m)\in P$, which happens only finitely
often. In particular row $1$ shows that $o$ is nonisolated. Say $y$
*passes the test* $H$ at $x$ if $N(x,y,H)$ holds. At any $x\in X_R$
a neighbourhood base is given by requiring $y$ to pass finitely many
tests at $x$.

*Selecting through rows.* Suppose $|J|<\mathfrak c$. Take an array
$s:D\to X$ with $x$ in the closure of each row. On $D$ choose an
[ultrafilter](../glossary/filter-and-ultrafilter.md) containing
the row tails and $s^{-1}[U]$ for every neighbourhood $U$ of $x$.
These sets have the finite intersection property since every row meets
each such neighbourhood. For $j\in J$ write $s_j$ for the array in
coordinate $j$. Put $i\in b_j$ exactly when the set of $d$ for which
the finite set in $s_j(d)$ contains $i$ belongs to the ultrafilter.
A condition holds *along the ultrafilter* when the set of $d$ for
which it holds belongs to that ultrafilter.

*At most one exceptional answer per coordinate.* Fix $j$.
For each $(P,t,a)\in M$ consider the condition
$$
 N(x_j,s_j(d),p_{b_j}[P]).
$$
If all these conditions hold along the ultrafilter, use no exception.
Otherwise choose a triple for which the condition fails along the
ultrafilter, and use its answer $t$ as the exception. Then
$R_j(b_j,t)$ holds, since otherwise $p_{b_j}[P]$ would be a test
and the condition would hold along the ultrafilter.

Failure for $P$ gives $s_j(d)\ne x_j$ along the ultrafilter.
Since the singleton tests hold, this forces $x_j=o$. Failure now
gives $s_j(d)\in p_{b_j}[P]$ along the ultrafilter.

For any triple $(Q,u,c)$ with $u\ne t$, the intersection $P\cap Q$
is finite. Since $s_j(d)\ne x_j$ along the ultrafilter, the singleton
tests ensure that $s_j(d)$ avoids $p_{b_j}[P\cap Q]$ there. By
injectivity of $p_{b_j}$, it therefore avoids $p_{b_j}[Q]$ along the
ultrafilter. This proves the condition for every triple with another
answer.

*Passing the tests.* Use the datum with target $x_j$, array $s_j$,
branch $b_j$ and the exception just determined. These data form a
feasible set $A$ of size at most $|J|$. The bit conditions hold by
the ultrafilter decisions and all singleton conditions come from
tests in one coordinate.

Fix any colour $a_0$. If the family is compatible choose a common
answer $t_0$ to the questions $b_j$, and otherwise choose any $t_0$.
Take the [selection](alpha-4-branch-supports.md) $d_k$ for
$A,t_0,a_0$. The points $s(d_k)$ eventually meet each singleton
condition. Every test from a triple on branch $b_j$ at coordinate
$j$ has an answer different from the exceptional answer there,
if any, since the exceptional answer is permitted. In the compatible
case its answer also differs from $t_0$.
Thus the sequence eventually passes each such test, with the
possible exception of colour $a_0$ in the incompatible case.

Consider any other branch $w$ at that coordinate. Choose $i$ where
$w$ and $b_j$ differ. Eventually the $i$th bit of $s_j(d_k)$ agrees
with $b_j$. Such a value can belong to $p_w[D]$ only as $p_w(d)$
with $\pi(d)\le i$. This gives a finite set of possible values.
The singleton conditions therefore give $N(x_j,s_j(d_k),p_w[P])$
eventually for each support $P$.

*Compatible products below the continuum.* Each test is eventually
passed, so $s(d_k)\to x$. Given countably infinite sets converging to
$x$, enumerate them as the rows of $s$. Each has $x$ in its closure.
The range of the diagonal together with the whole first row is a
countably infinite subset of their union meeting infinitely many of
them. Only finitely many of its points lie outside any neighbourhood
of $x$, giving $\alpha_4$.

*Countable products.* Each factor has a countable network of
singletons. If $J$ is countable then $X$ has a
[countable network](countable-network-product.md) and hence
[countable tightness](locally-countable-network-implies-countable-tightness.md).
Given sets $A_n$ with $x\in\bigcap_n\overline{A_n}$, take a countable
subset of each $A_n$ still having $x$ in its closure. These subsets
are nonempty. Enumerate them as the rows of $s$, allowing repetitions.

If the family is compatible and the $A_n$ decrease, the $k$th point
of the convergent diagonal comes from a row of index at least $k$,
hence lies in $A_k$. This proves strong Fréchet selection, which
[implies the Fréchet–Urysohn property](strongly-frechet-urysohn-implies-frechet-urysohn.md)
and hence [sequentiality](frechet-urysohn-implies-sequential.md).

For countable strong fan tightness we may drop both compatibility
and the assumption that the sets decrease. Partition the rows into
infinitely many infinite blocks, one for each colour.
In block $a$ enumerate the rows in increasing order and use the
selection for colour $a$. No row is used twice. Every basic
neighbourhood of $x$ uses only finitely many tests. Choose a colour
absent from all the triples involved. The corresponding selection
eventually lies in this neighbourhood. Thus $x$ is in the closure
of the selected points. Choose arbitrarily in the remaining rows
to obtain countable strong fan tightness.

*Incompatible products.* Take questions $b_j$ with no common
answer. Put $s(d)_j=p_{b_j}(d)$. Every row converges to the point
with all coordinates $o$. Suppose a diagonal $s(d_k)$ through
strictly increasing rows converges to some point. At each coordinate
its values are distinct, so its limit there must be $o$.

The set of $d_k$ is infinite and row-finite. Take a triple $(P,t,a)$
whose support meets it infinitely. Since $t$ fails to be a common
answer, there is some $j$ with $R_j(b_j,t)$ false.
At this coordinate $p_{b_j}[P]$ is a test containing infinitely
many of the diagonal values, at most one of them $o$. This contradicts
convergence.

Consequently $\alpha_4$ fails by the
[diagonal subsequence theorem](alpha-4-subsequence-diagonal.md).
If $J$ is countable, the product has
[countable fan tightness](countable-strong-fan-tightness-implies-countable-fan-tightness.md).
Sequentiality would then give a
[diagonal converging somewhere](sequential-fan-diagonal-somewhere.md)
by applying that result to the ranges of the rows.

*Size obstructions.* Since each factor has a proper nonempty open set,
[$\alpha_4$ requires fewer than $\mathfrak b$ factors](alpha-1-product-bound.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md).
If $J$ is uncountable, choose distinct points $u_j,v_j$ in each factor.
The point $v$ is in the closure of the points differing from $u$ on
only finitely many coordinates. In any countable subset of these points
some coordinate is constantly $u_j$, so $v$ is outside its closure.
This rules out countable tightness and thus both
[sequentiality](sequential-implies-countable-tightness.md) and
[countable fan tightness](countable-fan-tightness-implies-countable-tightness.md).
It rules out their stronger properties as well. $\blacksquare$
