---
value: true
status: lean
lean: TopologyByExample.OscillatingSupports.hereditarilyLindelof
---
Let $\mathcal U$ be any family of open sets in $X$. We will select
countably many members with the same union.

**Matching a finite pattern.** Fix $p\in 2^m$ and a family $F$ of
$m$-tuples $t$ of admitted labels. Require that for each tuple, at
each rank, a single clopen subset of the code space realizes the
prescribed bits on all its entries of that rank. This holds whenever
some row takes the prescribed values on the tuple, since the row
is continuous in the column code on each rank and we need match only
finitely many codes.

Suppose $F$ contains tuples with all ranks arbitrarily high.
There is a countable $S\subseteq F$ such that for every sufficiently
large $\gamma$ some $t\in S$ satisfies $b_\gamma(t_i)=p_i$ for all
$i<m$. To see this, let $O_t$ be the interior in
[Moore's L-space](../moore-zfc-l-space/index.md) of the set of
$\gamma$ matching $p$ on $t$. For each distinct rank $\beta$ in
$t$, choose a clopen $B_n$ realizing its prescribed bits and require
$p_\gamma(\beta)\in U_n$. These open conditions suffice for
$\gamma\in O_t$.

By the uniform Kronecker theorem, from any starting values at these
distinct ranks a bounded number of simultaneous steps by their
independent circle generators suffices to meet the open conditions.
Restrict to tuples with a common bound $N$ and a common number of
distinct ranks, retaining arbitrarily high tuples. This is possible
since a countable union of bounded sets of countable ordinals is
bounded. If an unbounded set of ordinals missed all the $O_t$,
apply Moore's oscillation theorem to this set and the tuples of
distinct ranks. It supplies one such tuple and $N+1$ ordinals
of the set above the tuple, with the oscillation counts at all
its ranks increasing by one at each step. The corresponding circle
values therefore follow the simultaneous translation just described.
One ordinal must lie in $O_t$, a contradiction.
[Hereditary Lindelöfness of Moore's space](../moore-zfc-l-space/hereditarily-lindelof.md)
now gives $S$ by reducing the union of these open sets.

**Countable choices.** For a countable ordinal $\theta$ consider all
finite conjunctions of tests of the following form on admitted
labels $a$.
$$
x_a(\beta,t)=i\quad\text{for every admitted }(\beta,t)
\text{ with }t\in B_n,\qquad \beta\leq\theta.
$$
Here each test fixes $\beta,n,i$. There are countably many such
conjunctions. At any given row they suffice to impose arbitrary
finite coordinate conditions of ranks at most $\theta$, by continuity
in the column code.

Start at $\theta=0$. For each $m,p$ and conjunctions
$P,Q_0,\ldots,Q_{m-1}$ at this stage, form the family $F$ of
tuples as above, requiring also that
* $t_i$ has rank above $\theta$ and satisfies $Q_i$ for each $i$,
* some member of $\mathcal U$ contains every $x_a$ with $a$
  satisfying $P$ and $x_a(t_i)=p_i$ for all $i$.

For each family having arbitrarily high tuples, take $S$ as above
and select one such cover member for each tuple in $S$. Increase
$\theta$ strictly, going above all ranks of entries of the selected
tuples and above all exceptional ordinals for matching. For each
family lacking arbitrarily high tuples, also go above a bound on
the minimum rank of its tuples. There are only countably many
choices at the stage. Repeat and let $\delta$ be the supremum of
the successive bounds.

For the rows represented at rank at most $\delta$, add countably
many more members of $\mathcal U$. For each conjunction at $\delta$
whose trace on these rows lies in one member, select such a member.
This covers the part of the original union on these rows, since
they vanish at all coordinates of rank at least $\delta$.

**The higher rows.** Suppose $x_a\in V\in\mathcal U$ and
$r(a)>\delta$. Fix its witness $\gamma\geq r(a)$. Choose a
cylinder about $x_a$ inside $V$ relative to $X$, dropping tests
at unadmitted labels. Separate its coordinates into ranks below
$\delta$ and a tuple $t$ of ranks at least $\delta$. Write
$p_i=x_a(t_i)$.

For each $i$ truncate $x_{t_i}$ to $D_\delta$, putting zero
elsewhere. The resulting row is represented at rank $\delta$.
Indeed its restrictions to the earlier ranks are still continuous
in the code. It retains the same witness for admission, since in
comparing rows of rank below $\delta$ all tests at ranks at least
$\delta$ may be dropped.

Apply the admission condition for $a$ at each truncated row. For
labels $d$ of rank below $\delta$ we can again drop the tests at
higher or equal ranks. Thus finitely many tests at ranks below
$\delta$, agreeing with $x_{t_i}$ there, suffice to ensure
$x_a(d)=b_\gamma(d)$ except for finitely many ranks below $\delta$.

Take a stage $\theta$ above all these exceptional ranks and test
ranks, including those of the original cylinder below $\delta$.
Choose $P$ satisfied by $a$ imposing the original lower tests, and
$Q_i$ satisfied by $t_i$ imposing the lower tests for agreement
with $b_\gamma$. Then $t$ belongs to that stage's family $F$.
All its ranks are at least $\delta$, so the family had arbitrarily
high tuples. Since $\gamma>\delta$, a selected tuple $u$ matches
$p$ for $b_\gamma$. Its entries have ranks strictly between
$\theta$ and $\delta$, and satisfy the $Q_i$. Hence
$x_a(u_i)=b_\gamma(u_i)=p_i$, placing $x_a$ in the cover member
selected for $u$. $\blacksquare$
