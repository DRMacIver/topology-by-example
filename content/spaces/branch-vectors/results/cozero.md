---
name: Failure of cozero complementation under Martin's axiom at $\aleph_1$
status: lean
axioms: [martins-axiom-aleph-one]
lean: TopologyByExample.BranchVectors.not_cozero
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../../../axioms/martins-axiom-aleph-one.md).
The [span of branch indicators](../index.md) is not
[cozero complemented](../../../properties/cozero-complemented.md).

## Proof

Write $X$ for the span and consider
$$
U=X\setminus\{x:\exists t\in C,\ \forall n,\ x(t|n)\ge 1\}.
$$
This is a cozero set. In $\mathbb R^T\times C$, for each fixed $n$
the function $(x,t)\mapsto x(t|n)$ is continuous, since the prefix
is locally constant. Thus the simultaneous inequalities define a
closed set. Its projection to $\mathbb R^T$ is closed by compactness
of $C$. The complement in the metrizable space $\mathbb R^T$ is
cozero, and its continuous inverse image in $X$ is $U$.

Call $(x,t)$ good if
$$
11/8\le x(t|n)\le13/8\qquad\text{for every }n.
$$
For each marked branch $a\in L$ the vectors satisfying
$\sup_n |x(a|n)-3/2|<1/8$ form a nonempty open set disjoint from $U$,
since it contains $\tfrac32 e_a$ and each such $(x,a)$ is good.

**Unmarked branches.** If $(x,t)$ is good and $t\notin L$, then
$x\in\overline U$. First, the map $s\mapsto e_s$ is continuous at
such a branch $t$. Indeed, each node value is locally constant. On
each marked branch $a$, the restriction of $e_s$ is determined by
the first bit where $s$ and $a$ differ, which is constant near $t$.

Let $t_n$ differ from $t$ only at bit $n$, numbering bits from zero.
The vectors
$$
x_n=x+\tfrac23(e_{t_n}-e_t)
$$
therefore converge to $x$. Each $x_n$ belongs to $U$. To see this,
observe that every vector in $X$ takes at each node the sum of its
values at the two children, since each indicator does. Thus at a
child branching away from $t$ the value of $x$ is at most
$13/8-11/8=1/4$. A branch differing from $t$ before or at bit $n$
therefore sees a value of $x_n$ at most $1/4+2/3<1$ at its first
divergence. Any other branch sees a value at most $13/8-2/3<1$
at depth $n+1$.

**Passing to a limit.** Suppose a cozero set $V$ is disjoint from
$U$ and their union is dense. For each $a\in L$ take $x_a\in V$
in the open set above, so $(x_a,a)$ is good. Write $V$ as a
countable union of closed sets. Since $L$ is uncountable, we can
restrict to uncountably many $a$ with $x_a$ in one closed set
$F\subseteq V$ and with representations
$$
x_a=\sum_{i=1}^m c_i e_{b_i},
\qquad |c_i|\le M
$$
for fixed integers $m,M$. Let $S$ be the set of chosen tuples
$(a,(c_i),(b_i))$ in the compact second countable Hausdorff space
$P=C\times[-M,M]^m\times C^m$.

Let $K$ consist of the points of $P$ whose every neighbourhood meets
$S$ in uncountably many points. This is closed, and $S\setminus K$
is countable since it is covered by the countably many basic open
sets meeting $S$ countably. Thus $K$ is nonempty and each nonempty
relatively open subset of $K$ contains uncountably many points of $S$.

For each $d\in L$ impose the following requirements on a point of $K$.

* The first coordinate is different from $d$.
* For each $i$, either $b_i\ne d$ or $b_i$ is constantly $d$ on a
  relative neighbourhood of the point in $K$.

The first condition is open dense since the first coordinates on $S$
are distinct. The other conditions exclude just the boundaries
in $K$ of closed fibres, so they too are open dense. Taking the
finite intersection for each $d$ leaves $\aleph_1$ dense open
requirements. By the [dense intersection theorem](../../../theorems/ma-aleph-one-dense-open-intersection.md)
there is a point $p\in K$ meeting all of them.

On $K$ the map taking a tuple to $\sum_i c_i e_{b_i}$ is continuous
at $p$, since every branch coordinate there is either unmarked or
locally constant. Write $x$ for its value and $t$ for the first
coordinate of $p$. By density of $S\cap K$ in $K$ we have $x\in F$,
and continuity of evaluation at each prefix makes $(x,t)$ good.
But $t$ is unmarked, so $x\in\overline U$, contradicting $x\in V$.
$\blacksquare$
