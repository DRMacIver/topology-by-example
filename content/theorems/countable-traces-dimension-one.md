---
name: A dimension bound of one for locally countable families of fibres
kind: general
concerns: {properties: [normal, t1, dim-at-most-one, embeddable-in-real-line]}
status: lean
lean: TopologyByExample.ChartDimension.CountableTraces.one
---
## Statement

Let $X$ be a [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) space. Let $p:X\to J$ be a continuous
surjection onto a subspace of the line, with each fibre
[embeddable in the line](../properties/embeddable-in-real-line.md).
Suppose every point has a neighbourhood meeting only countably
many fibres. Call $D(S)=\overline{p(S)}$, with closure in $J$,
the *trace* of $S$, and suppose
$D(A)\cap D(B)$ is countable whenever $A,B$ are disjoint closed
sets in $X$. Then $X$ has
[covering dimension](../properties/dim-at-most-one.md)
$\dim X\le 1$.

## Proof

Take two pairs $A,B$ and $E,F$ of disjoint closed sets. Choose a
real coordinate $q$ embedding each fibre in the line. Every subspace
meeting only countably many fibres is Lindelöf, being a countable
union of second-countable spaces.

*An exceptional neighbourhood.* Put $T=D(E)\cap D(F)$. The closed
subspace $p^{-1}(T)$ is Lindelöf. Cover it by countably many open
sets each meeting only countably many fibres, and write $W$ for
their union. By normality choose $V$ open with
$$
p^{-1}(T)\subseteq V\subseteq\overline V\subseteq W.
$$
Then $D(V)$ is countable. In fact, it is contained in
$$
p(W)\cup\big(D(\overline V)\cap D(X\setminus W)\big)
$$
by surjectivity.

*The first partition.* Choose a continuous real function $f$ equal
to zero on $A$ and one on $B$. Choose $1/3<t<2/3$ different from
the countably many values taken by $f$ on
$V\cap q^{-1}(\mathbb Q)$. Start with the two disjoint open sets
$$
U=\{f<1/3\}\cup(V\cap\{f<t\}),\qquad
U'=\{f>2/3\}\cup(V\cap\{f>t\}).
$$
Their traces lie in the respective closed sets
$$
H=D(\{f\le 1/3\})\cup D(V),\qquad
H'=D(\{f\ge 2/3\})\cup D(V).
$$
These have countable intersection $C$.

In $J\setminus C$ choose disjoint open sets $L,R$ containing the
restrictions of $H,H'$ respectively and covering all but countably
many points. To see this, on the irrational points of $J\setminus C$
use the [partition avoidance argument for a zero-dimensional
subspace](dimension-from-zero-dimensional-cover.md). It applies
since $J\setminus C$ is second countable and completely normal.
The uncovered points in this space are then rational.

Since $C$ is closed, $L,R$ are open in $J$. Adjoin $p^{-1}(L)$
to $U$ and $p^{-1}(R)$ to $U'$. These enlarged sets are disjoint
because $L$ misses $H'$ and $R$ misses $H$. Their union has
complement $P$ projecting to a countable set. This is the desired
first partition. It also satisfies
$$
P\cap V\subseteq\{f=t\},\qquad q(P\cap V)\cap\mathbb Q=\varnothing.
$$

*The second partition.* Every point of $P$ has a clopen neighbourhood
in $P$ missing $E$ or $F$. Outside $V$ one of the two traces misses
the abscissa, and the countable subspace $p(P)$ has a clopen basis.
Pull back a clopen neighbourhood missing that trace.

At a point of $P\cap V$ choose a closed neighbourhood in $P$
contained in $V$ and missing one of $E,F$. This neighbourhood is
regular and Lindelöf, hence normal. It is a countable union of relatively closed fibre
slices, each homeomorphic to a subspace of the irrationals. Each
slice is Lindelöf with a clopen basis and so has covering dimension
at most zero. The [countable closed sum theorem](covering-dimension-countable-closed-sum.md)
gives the same bound on the neighbourhood. Choose a relatively
clopen neighbourhood of the point inside its interior, using
[ultranormality](ultranormal-iff-covering-dimension-zero.md). This
is clopen in $P$.

Now $P$ is Lindelöf. Take a countable subcover by these clopen
sets and subtract earlier members from each one. Group the resulting
disjoint pieces into a clopen separation of $P\cap E$ and $P\cap F$.
Adjoin the two clopen parts to $E,F$ respectively. The enlarged sets
are disjoint and closed in $X$, so normality gives disjoint open
neighbourhoods. The complement of their union is a partition between
$E,F$ missing $P$. The [partition criterion](partitions-imply-covering-dimension.md)
now gives $\dim X\le 1$. $\blacksquare$
