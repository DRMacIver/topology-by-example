# No infinite set is almost contained in every connected witness

This informal argument uses the [boundary test](two-core-boundary-orders.md#testing-small-boundaries-against-a-totally-disconnected-space).
It has not been formalized in Lean.

**Theorem.** Let $X$ be a nontrivial separable metric space that is
connected after every finite deletion, including the empty deletion.
For every countably infinite $A\subset X$ there is an infinite
$E\subseteq A$ such that $X\setminus E$ contains a nondegenerate
connected set. If $X$ is Polish this set can be taken Polish,
by taking a component of the complement.

Thus a proposed construction cannot force all connected witnesses
to have cofinite trace on an infinite set. There is no closedness
or discreteness assumption on that set. Biconnectedness is not
needed.

## A consequence of total disconnectedness

Assume for a contradiction that every infinite subset of $A$
disperses $X$. Every nonempty open set is uncountable by the
distance function and connectedness, so all countable deletions
are dense in $X$.

For disjoint infinite $D,M\subseteq A$ we can thin $M$ to an
infinite $N$ such that **every nonempty clopen of $X\setminus N$
meets $D$ infinitely**. Indeed use the binary splitting tree in the
boundary test on the totally disconnected $Z=X\setminus D$,
retaining points of $M$. We only need arbitrary Cantor labels
on $M$. Assign one bit per split to distinguish the children,
with arbitrary values outside that node. There are countably many
splits since each point of $M$ reaches a singleton at a countable
stage. Thin to a sequence of distinct points with converging labels.

For detail, if a nonempty clopen $H$ of $X\setminus N$ missed $D$,
its closure $L$ in $X$ would lie in $Z$ since $L\setminus H$
lies in $N$. Every nonempty clopen of $L$ meets $N$, since otherwise
it would be clopen in $X$ by relative openness in $X\setminus N$
and closedness in $X$. Each is uncountable since it meets $H$ in a
nonempty relatively open subset of the countable deletion. Follow
the tree with such a clopen until it splits, which it must since
it contains a retained point and is not a singleton. The two parts
are again clopen in $L$. Repetition gives continuum many branches
with pairwise disjoint limiting compact sets of labels in the
closure of the labels of $N$, impossible. If $H$ met $D$ only
finitely, the same argument works in $X$ punctured at those points,
using the very same $Z$ and labels. This proves the assertion.

## Stabilizing the open sets where a colouring must vanish

Reserve an infinite $D\subset A$ leaving an infinite complement in
$A$. Thin that complement as above to $M_0$ so every nonempty
clopen of $X\setminus M_0$ meets $D$ infinitely.

For each finite union $W$ of basic open sets and each $E\subseteq M_0$,
say $E$ allows $W$ if there is a nonempty clopen of $X\setminus E$
disjoint from $W$. This is upward closed by restriction and density.
Enumerate the countably many $W$. At step $n$, if some infinite
subset of $M_n$ does not allow the current $W$, take such a subset
as $M_{n+1}$. Otherwise retain $M_n$. Choose an infinite
$B\subseteq M_0$ almost contained in every $M_n$ by choosing one
fresh point from each.

For each $W$, either every infinite subset of some tail of $B$
allows $W$, or some tail does not allow $W$. Here tails discard
finite initial segments of a fixed enumeration. In fact **if $B$
allows $W$, the first alternative holds**.

To see this, let $H$ witness allowance on $X\setminus B$. It
meets $D$ infinitely by restriction to $X\setminus M_0$. Suppose
$B\setminus F$ does not allow $W$, with $F\subset B$ finite.
Thin $B\setminus F$ to $N$ using $D\cap H$ in place of $D$ in
the first section. In $X\setminus N$ take a nonempty clopen $Q$
missing $F$. This is possible since the space is infinite and
totally disconnected, so repeated splitting gives more than
$|F|$ disjoint nonempty clopens. Then $Q$ meets $D\cap H$.
In $X\setminus(B\setminus F)$ the intersection $Q\cap H$
is nonempty and clopen. Indeed the restriction of $Q$ is clopen
and lies wholly in $X\setminus B$, where $H$ is clopen.
This contradicts failure of allowance.

Consequently whenever $B$ allows $W$, **all but finitely many**
$b\in B$ belong to the ambient interior of the closure of some
nonempty clopen of $X\setminus B$ disjoint from $W$. Otherwise
choose infinitely many exceptions as $D'$ leaving infinitely many
points in the tail of the first alternative. Thin those remaining
tail points to $N$ by the first section for $D'$. Take a witness
to allowance for $N$. It contains a point of $D'$ and hence a
relative neighbourhood there in $X\setminus N$. Restricting to
$X\setminus B$ gives the claimed interior by density, a contradiction.

## Removing all but finitely many defects

Put $T=X\setminus B$. There are uncountably many distinct clopens
of $T$. Indeed for each infinite $E\subseteq B$ restrict a nontrivial
clopen partition of $X\setminus E$ to $T$. The two ambient closures
meet in an infinite subset of $E$, since a finite intersection
would separate a finite puncture. Use an uncountable almost disjoint
family of infinite $E$, for instance the sets of prefixes of
infinite binary sequences coded in $B$.

Code these distinct partitions by listing on each side the ambient
basic opens whose traces lie on that side, in binary coordinates.
Take a nonisolated code, possible by second countability. Call its
sides $P,R$. List the basic opens selected on either side and let
$W_n$ be the union of the first $n$ of them, starting far enough
along that $W_0$ meets both sides. They cover $T$ in the limit.
For each $n$, $B$ allows $W_n$, since a different partition agreeing
on the finitely many selections gives a nonempty clopen of $T$
by symmetric difference, missing $W_n$.

For all but finitely many $b\in B$ choose a clopen $H_b$ of $T$
missing $W_{n(b)}$ whose closure contains a neighbourhood of $b$,
with $n(b)$ tending to infinity. Indeed at enumeration index $j$
use the greatest eligible $n\le j$, skipping if none exists.
The preceding section gives cofinitely many successes for every
fixed $n$. Write $F$ for the finite skipped set.

Now $P\setminus\bigcup_b H_b$ is clopen in $T$, since the family
is locally finite there by the increasing open cover $W_n$. It
still meets $W_0$ and misses $R$. Its ambient closure misses
$B\setminus F$, since on $T$ the closure of $H_b$ has trace
exactly $H_b$. Thus this same set is clopen in $X\setminus F$,
contradicting finite removal.

## A subcandidate avoiding an infinite subset

Suppose now that $X$ is Polish, biconnected and has no dispersion
point, so [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
applies. For each infinite $A$ we can find an infinite $E\subseteq A$
such that $X\setminus E$ **contains a Polish subcandidate**.

First use the theorem on a countably infinite subset to get an
infinite $E_0$ whose complement has a nondegenerate component $C$.
If $C$ has no dispersion point we are done. Otherwise let $p$ be
its [unique dispersion point](two-core-restoration.md#testing-one-core).
Apply the theorem in $X\setminus\{p\}$ to $E_0$. For the resulting
infinite $E\subseteq E_0$, the space $X\setminus E$ has a
nondegenerate component containing both $C$ and a nondegenerate
connected set missing $p$, by biconnectedness. A dispersion point
of that component would disperse $C$, hence equal $p$, impossible.
The component is closed in a Polish space as required.

In particular in the [support case](two-core-transversals.md#the-countable-transversal-test-without-closedness)
there is no infinite set almost contained in every support. Apply
the conclusion and take a support inside the resulting subcandidate.

This excludes the stated trace condition. The proof requires
dispersion on every infinite subset of the starting set, and
does not resolve the general two-core question.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
