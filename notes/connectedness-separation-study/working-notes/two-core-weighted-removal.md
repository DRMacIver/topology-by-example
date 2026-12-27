# Removing a set of infinite weight

This extends [infinite removal](two-core-infinite-removal.md).
Both assertions are now proved in
[CandidateWeight](../../../lean/TopologyByExample/Theorems/WeightedRemoval/CandidateWeight.lean),
and the countable family version in
[UniformWeight](../../../lean/TopologyByExample/Theorems/WeightedRemoval/UniformWeight.lean).
The versions for general ideals are in the same directory, in `Candidate`,
`Survival` and `Uniform`. The family argument is in the
[guide to shared deletions](../../deferred-proofs/shared-deletions.md).
The almost disjoint positive sets and the block examples under Scope are
also proved, with a [guide](../../deferred-proofs/block-ideals.md). The
remark there about the separator conclusion is informal.
The [connected deletion proof](../../deferred-proofs/positive-deletions.md)
uses two prescribed open sides to simplify the argument below.
A candidate is a nontrivial Polish biconnected space without a dispersion point.

Let $A$ be a countably infinite subset of a candidate $X$. Give
its points finite nonnegative weights of infinite total sum.

* If deleting any subset of $A$ of finite weight leaves a candidate,
  some subset of **infinite** weight can also be deleted leaving a
  candidate.
* If deleting any subset of finite weight leaves a space **containing**
  a candidate, some subset of infinite weight can also be deleted
  leaving a space containing a candidate.

In both cases one can do this inside any prescribed subset of
infinite weight. In particular, failure of the complement to
contain a candidate cannot be characterized exactly by divergence
of a weighted sum on the deleted set. The second assertion allows
the surviving candidate to vary with the small deletion.

## Ideals and finite blocks

We prove both statements with the finite-weight sets replaced by
any proper $F_\sigma$ P-ideal $I$ on $A$. Here an ideal contains
all finite sets and is closed under subsets and finite unions.
Write *small* for membership in $I$ and *positive* for nonmembership.
The P-ideal condition says that for every sequence of small sets
there is one small set containing each modulo a finite set. For
finite weights one takes the union of tails of the given sets,
trimming the $n$th to weight at most $2^{-n}$. The sets of total
weight at most $n$ are closed in the binary cube by finite partial
sums, giving the $F_\sigma$ condition.

Write $I=\bigcup_n K_n$ with the $K_n$ increasing, compact and
hereditary under subsets. Indeed take finite unions of the closed
sets in an $F_\sigma$ presentation and then take their downward
closures, compact by projecting the closed inclusion relation
between subsets of $A$ in the compact product. Every positive
set contains a finite block outside $K_n$ for each $n$, since
its finite initial segments converge to it. All these properties
persist on restricting to a positive set.

Every positive set contains uncountably many positive sets with
pairwise finite intersections. Assign disjoint finite blocks
to finite binary strings in order of length, choosing a block
outside $K_n$ at length $n$. Only finitely many points have to
be avoided at each step. Each branch union is positive by
heredity. Two different branches share only finitely many blocks.

## The connected deletion

For now let $X$ be any nontrivial connected separable metric space
such that $X\setminus D$ is connected for every small $D$. Suppose
every positive deletion disconnects it. All countable deletions are
dense by the distance function.

As in [infinite removal](two-core-infinite-removal.md#a-thinning-with-finite-initial-segments),
say that $E\subseteq A$ allows $W$ if a nonempty clopen of
$X\setminus E$ misses $W$. This is upward closed in $E$. Enumerate
the nonempty finite unions of basic opens. Starting with $A$,
at step $i$ let $M$ be the remaining positive set and $F_i$ the
finite union of blocks already selected. For the current $W$,
if there is a positive $N\subseteq M$ with $F_i\cup N$ not
allowing $W$, take such an $N$. Otherwise use $N=M$. Select a
finite block in $N$ outside $K_i$ and continue on the rest of $N$.

The union $B$ of selected blocks is positive. Whenever $B$ allows
the $i$th open $W$, so does $F_i\cup E$ for every positive
$E\subseteq B\setminus F_i$. Indeed the negative choice would
preclude allowance by $B$.

Put $T=X\setminus B$. For an allowed $W$ put
$$
D(W)=\{b\in B:\text{ no clopen of }T\text{ missing }W
\text{ has }b\text{ in the interior of its ambient closure}\}.
$$
This set is small. Otherwise take uncountably many pairwise
almost disjoint positive sets $E$ in $D(W)\setminus F_i$ and
witness allowance by clopens $H_E$ of $X\setminus(F_i\cup E)$.
Each misses $D(W)$ since relative openness at a point of that set
would give the prohibited clopen by restriction to $T$. For distinct
$E,G$ the set $H_E\cap H_G$ is clopen after deleting just
$F_i\cup(E\cap G)$. Every surviving point is in at least one
domain. Where only one domain contains the point its clopen is
absent there, and the complement is relatively open in that domain.
More explicitly, represent each clopen by an ambient open and also
by an ambient closed set. Intersecting the two open representatives
or the two closed representatives gives exactly the same trace on
the surviving points, since points in just one domain are excluded
by its representative. The intersection must be empty by finite
removal since it misses $W$. Restricting to $T$ would now give
uncountably many disjoint nonempty opens.

There are uncountably many clopen partitions of $T$. Take an
uncountable almost disjoint family of positive subsets of $B$ and
restrict separations of their complements to $T$. Each partition
has an infinite intersection of ambient side closures contained
in the corresponding deletion, so they are distinct. Code both
sides by which basic opens have trace contained in them and take
a nonisolated code with sides $P,R$. Increasing finite unions
$W_n$ of its selected opens cover $T$, starting with one meeting
both sides. Each is allowed by $B$, by taking a symmetric difference
with another partition agreeing on those finitely many selections.

**Every $J\subseteq B$ containing each $D(W_n)$ modulo finite
sets yields a separator in $J$ up to finitely many extra points.**
Enumerate $B\setminus J$. At index $j$ take the largest $n\le j$
for which the point is outside $D(W_n)$, skipping it if none
exists. Only finitely many points are skipped, and for each $k$
only finitely many chosen indices $n$ are below $k$. Choose a
witnessing clopen for each selected point, missing the corresponding
$W_n$. Their union is clopen in $T$ by local finiteness. Remove
it from $P$. This leaves a clopen still meeting $W_0$ and missing
$R$, whose ambient closure misses all selected points. Thus it
is clopen after deleting $J$ and the skipped points. Taking
ambient side closures supplies the separator.

So far only the $F_\sigma$ condition and connectivity after finite
deletions were needed. Now the P-ideal
condition gives such a $J$ small, by intersecting an upper bound
with $B$. The resulting small deletion disconnects $X$, a
contradiction. Thus a positive connected deletion exists.

## Retaining a candidate

Under the first assertion's hypothesis take a positive $B_0$
leaving a connected complement $Y$. If $Y$ has a dispersion
point $p$, apply the connected deletion argument in
$X\setminus\{p\}$ on $B_0$. Every small deletion there leaves
a connected space by [finite removal](../../../lean/TopologyByExample/Theorems/BiconnectedFiniteRemoval.lean#L357)
in the corresponding candidate. The resulting positive
$B\subseteq B_0$ leaves $X\setminus B$ connected by density
of $Y$. Any dispersion point would have to be the
[unique one](two-core-restoration.md#testing-one-core) of $Y$,
contrary to connectedness after deleting $p$ too. Countable
deletions are Polish. This proves the first assertion.

## Allowing a different subcandidate for each small deletion

Under the second hypothesis write $C_D$ for the unique
nondegenerate component of $X\setminus D$ for small $D$.
It is Polish by relative closedness and has no dispersion point
since it contains a candidate. Write $L_D$ for its ambient
closure. If $D\setminus E$ is finite for small $D,E$, then
$L_E\subseteq L_D$. Indeed deleting $D\setminus E$ from $C_E$
leaves a dense nondegenerate connected subset lying in $C_D$.

By second countability a countable subfamily of the $L_D$ has
the same intersection as the whole family. Take a small upper
bound $J$ modulo finite sets for their indices. The inclusion
just proved makes $L_J$ the least closure. Hence
$L_{J\cup D}=L_J$ for every small $D$. By relative closedness
$$
C_{J\cup D}=L_J\setminus(J\cup D)=C_J\setminus D.
$$
Thus $C_J$ stays a candidate on all small deletions. Given a
positive target $M\subseteq A$, if $M\setminus C_J$ is positive
we can delete that set and keep $C_J$. Otherwise apply the first
assertion inside $C_J$ on $M\cap C_J$. This gives the second
assertion.

## One choice for a countable family

Each assertion also holds simultaneously for countably many
candidates $X_n$, with a common countable set of labels $A$.
A label may designate one point of each space or none, with
distinct labels designating distinct points within each space.
Use the same ideal on the labels throughout.

Starting inside a prescribed positive target, choose nested
positive sets of labels, meeting the requirement for space $n$
at step $n$. This is immediate if the absent labels still form a
positive set there. Otherwise restrict to the present labels and
apply the corresponding assertion. Now take one finite block
outside $K_n$ from the $n$th chosen set for each $n$. Their
union is positive and almost contained in every choice. In the
first assertion additional finite deletions preserve candidacy,
and restoring countably many points in the original space does
too. Indeed even after a further finite deletion the connected
part is dense, so the enlarged space stays connected. In the
second assertion simply puncture the witnessing subcandidate
at the finitely many extra deletions. This proves simultaneity.

## Scope

For example, for disjoint finite sets $A_n$ of sizes tending to
infinity, put weight $1/|A_n|$ on each point of $A_n$. Under the
finite-weight hypothesis we can delete a set whose fractions
in the blocks have divergent sum. This need not include any
whole block. The ideal of sets of uniformly bounded cardinality
per block is $F_\sigma$ but fails the P-ideal condition. Indeed
enumerate each block, then take the sets of points of each fixed
position across blocks. An upper bound modulo finite sets would
contain the first $k$ positions in all sufficiently late blocks
for every $k$. The separator conclusion about $J$ above still
applies under the assumed disconnection of all positive deletions,
but does not give a bounded $J$ in this case.

The argument does not show that the deletions preserving a candidate
form an ideal, nor that a given dispersion set can be split into
two such deletions. The two-core question remains unresolved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
