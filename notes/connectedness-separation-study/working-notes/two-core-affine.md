# A two-cut obstruction for finite endpoint words

This is an informal restriction on a proposed construction in the
[rank one case](two-core-rank.md#rank-one-and-the-cover-alternatives).
It concerns the [infinite-subspace cut model](../conjecture-5-separable-cut-algebras.md#1-the-subgroup-and-its-coset-ring)
and the [finite words in the sequential root argument](archive/n-sequential-roots.md).
The conclusion applies to a uniformly bounded number of labels per
word and to some unbounded lengths. The general two-core question
does not assume such a model.

## From closed pieces to cuts

Suppose a candidate $X$ is covered by closed totally disconnected
subspaces $F,G$ with countably infinite intersection $E$. In the
disjoint sum of the two pieces write $x_v,y_v$ for the two copies
of $v\in E$. A continuous binary function $f$ on the sum has cut
$$
\delta f(v)=f(x_v)+f(y_v)
$$
over the two-element field. A nonempty finite cut is impossible.
Otherwise delete the cut labels from $X$ and glue the restrictions
along the remaining overlap. This gives a continuous function by
the finite closed cover rule. For this argument assume the two pieces
are closures of their exclusive parts. Then both copies of a cut
label are approached from their respective exclusive parts, so both
values occur after deletion. This contradicts
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).

One may always first replace the pieces by the closures of their
exclusive parts. These still cover $X$ by density of the complement
of the countable overlap. Their intersection is still countable and
cannot be finite by finite removal and total disconnectedness.
The endpoint assumptions below concern the resulting pairs.

Let $V$ be the countable direct sum of copies of $\mathbb F_2$,
and $I=V\setminus\{0\}$. Index the overlap by $I$. Suppose there
are finite sets $A_v\subseteq I$ such that for every infinite-dimensional
affine subspace $S$ avoiding zero there is a continuous binary $f_S$
with
$$
f_S(x_v)=|A_v\cap S|\pmod 2,\qquad
f_S(y_v)=f_S(x_v)+1_S(v).
$$
The order of the two endpoints can be chosen separately at each label
and then held fixed. The same hypothesis follows for affine subspaces
from the formulas for infinite-dimensional linear subspaces with zero
omitted, by taking the sum for the direction space and its span with
the translation vector. These affine formulas are compatible with
the modification of deleting $v$ from $A_v$ and interchanging the
endpoints at just that label. Thus assume $v\notin A_v$.

## A sufficient obstruction

Use a free idempotent ultrafilter $p$ on the additive group $V$.
For a binary function $g$ write $p\lim_u g(u)$ for the value on a
member of $p$. Idempotence means
$$
p\lim_u p\lim_v g(u+v)=p\lim_v g(v).
$$
In particular $p$ contains every finite-codimension subgroup, since
its image in a finite quotient is an idempotent group element.

For completeness such a $p$ exists by the compact semigroup argument.
In the compact space of ultrafilters (a closed subset of the binary
cube on all subsets of $V$), the free ultrafilters form a nonempty
closed subspace. Define addition by the iterated limit above with
the left ultrafilter on the outer variable. This operation preserves
freeness, is associative by the threefold limit formula and is
continuous in its left argument for fixed right argument. Choose a
minimal nonempty compact subsemigroup $M$ of the free ultrafilters
by intersecting chains. For $a\in M$, the compact subsemigroup $M+a$
equals $M$. Hence $\{b\in M:b+a=a\}$ is a nonempty compact
subsemigroup, again equal to $M$. Thus $a+a=a$.

Put $A_0=\varnothing$ and
$$
a(s,t)=1_{A_s}(t),\quad
B(s,t)=p\lim_u a(s+u,t),\quad
C(s,t)=p\lim_w B(s,t+w).
$$
The order matters. Idempotence gives
$$
p\lim_u B(s+u,t)=B(s,t),\qquad
p\lim_w C(s,t+w)=C(s,t).
$$

**Claim.** A cut supported on one or two labels exists if for some
such $p$ either of the following holds.

1. $C$ has only finitely many distinct rows.
2. $p\lim_u C(s+u,t)=C(s,t)$ for all $s,t$.

No assumption of a finite bound on the lengths is made in this claim.

## Building two affine subspaces

In case 1 let $r(s)$ denote the row type of $C$ and put
$r^*(s)=p\lim_u r(s+u)$, using the finite set of row types.
Idempotence gives $p\lim_u r^*(s+u)=r^*(s)$. Pick $e\ne 0$ with
$r(e)=r^*(e)$, possible since both functions take $r^*(0)$ on a
member of $p$. At each stage in this case keep all current labels
$s$ in the set $r(s)=r^*(s)=r(e)$. For such $s$, this condition
persists at $s+u$ for $p$-many $u$. In case 2 take any $e\ne 0$.

Start two finite affine spaces $S,T$ at $\{e\}$ and enlarge them
alternately, starting with $S$. All added directions together with
$e$ will be linearly independent. Put $b=B(e,e)$ and $c=C(e,e)$.
For every ordered pair $(s,t)$ taken from opposite spaces maintain
$$
B(s,t)=
\begin{cases}
b & t=e,\\
c & t\ne e,
\end{cases}
\qquad C(s,t)=c .
$$
The initial conditions hold. To enlarge $S$ by a direction $u$,
adjoin $S+u$ to $S$. For each old $s\in S,t\in T$ require
$$
\begin{aligned}
a(s+u,t)&=B(s,t), & B(s+u,t)&=B(s,t),\\
B(t,s+u)&=C(t,s), & C(t,s+u)&=C(t,s),\\
C(s+u,t)&=C(s,t).
\end{aligned}
$$
Each requirement holds for $p$-many $u$ by the definitions and
idempotence, with the last equality using the row condition in
case 1 or the second hypothesis in case 2. Include the row condition
for the new labels in case 1. Exclude the span of all directions
chosen so far together with $e$, and ensure that the new labels
avoid the finitely many elements of all old words. There are only
finitely many constraints, so a choice exists. The same construction
works with $S,T$ interchanged.

Denote the limiting affine spaces by $S,T$ as well. Both have
infinite dimension, avoid zero and intersect just in $e$.
For a label $v$ added to $S$, its word meets the eventual $T$ only
in the $T$ already present at its birth. Consequently
$$
f_T(x_v)=b+(|T_{\rm old}|-1)c\pmod 2.
$$
The analogous formula holds on the other side. Except for the very
first new label, the opposite space already has even size, so these
values all equal $\epsilon=b+c$. Thus the continuous binary function
$$
(f_S+\epsilon)(f_T+\epsilon)
$$
has no cut outside $S\cup T$ and none on the symmetric difference
except possibly at the first new label. At $e$ both functions before
adding $\epsilon$ are zero on $x_e$ and one on $y_e$, since $A_e$
avoids $e$ and all later labels. Their adjusted product changes there
for either choice of $\epsilon$. This proves the claim.

## Scope of the recurrence assumptions

If $|A_v|\le k$ uniformly, each row of $B$ has at most $k$ ones.
Otherwise $k+1$ simultaneous requirements would force one word to
contain $k+1$ labels. Thus $C$ is identically zero. More generally,
if every row of $B$ is finite or cofinite as a subset of $V$, then
$C$ has at most two row types. This includes the unbounded example
in which $A_v$ consists of the nonzero vectors whose highest nonzero
coordinate is strictly below that of $v$. For fixed $s$ the highest
coordinate of $s+u$ escapes every finite bound along $p$.

The two tests do not follow just from having finite words. Here is
a way to see the problem with interchanging limits. For $v,w$ read
their binary supports from low to high, writing a row letter for
each coordinate belonging only to $v$, a column letter for one
belonging only to $w$, and skipping all others. Count transitions
from a column letter to a row letter, modulo two. Use this value
for $a(v,w)$ when $w\ne0$ and the highest coordinate of $w$ is
strictly below that of $v$, using zero otherwise. These are finite
words with zero diagonal.

In $C(s,t)$ the effect is to append a nonempty block of column
letters and then a nonempty block of row letters to the word for
$s,t$. Indeed each new vector can be taken supported strictly above
all the previously fixed coordinates, by the finite-codimension
property of $p$. Thus $C(s,t)$ is the original transition parity
plus one. On unit vectors $s=e_i,t=e_j$ this is zero for $j<i$
and one otherwise, giving infinitely many row types. For $i<j$
appending a high row block to $s$ before taking $C$ changes the
value since the old word ends in a column letter. Hence case 2
fails as well for every $p$. This example concerns the word tests
only. It does not establish a compatible endpoint realization.

The argument rules out the indicated choices of words. It does not
force affine cuts in an arbitrary closed cover, nor does it show that
an arbitrary lift of such cuts has the stated finite word formulas.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
