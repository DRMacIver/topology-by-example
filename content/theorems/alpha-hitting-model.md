---
name: 'Small simultaneous splitters and failure of small hitting subfamilies in one model'
kind: general
status: lean
lean: TopologyByExample.Forcing.Nonmeagre.exists_model
---
## Statement

There is a countable transitive model of ZFC satisfying all of the
following assertions, with families and cardinalities computed
inside the model.

* Every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
  family of subsets of $\mathbb N$ in Cantor space has an
  [$\omega$-splitting](alpha-hitting-splitting.md) subfamily of
  size at most $\aleph_1$.
* Some [$\omega$-hitting family](alpha-hitting-comparison.md)
  of infinite subsets of $\mathbb N$ has no hitting subfamily
  of size at most $\aleph_1$.
* The continuum $\mathfrak c$ equals $\aleph_2$.
* The [bounding number](bounding-dominating-splitting-numbers.md)
  satisfies $\mathfrak b>\aleph_1$.
* The [covering number for category](../axioms/meagre-covering-aleph-one.md)
  satisfies $\operatorname{cov}(\mathcal M)>\aleph_1$.

## Proof

We iterate the [forcing on strings](alpha-hitting-tests.md).
Tests using finite measures give the positive splitting assertion.
The range of each new sequence of strings will witness failure
of hitting for families from earlier stages.

### The iteration

Take a countable transitive model of ZFC, for instance one of
the [four models of the category invariants](four-universes-cichon-separation.md).
Its constructible universe $M$ is still countable and transitive
and satisfies ZFC and [CH](../axioms/ch.md) by Gödel's theorem.

In $M$ iterate for $\lambda=\omega_2^M$ stages with finite
supports. At each stage use the forcing on strings computed in
the current extension. Two conditions with the same stem have
a common extension obtained by taking unions of the forbidden
sets. Since there are only countably many stems the forcing has
the [countable chain condition](../glossary/forcing.md), which
[finite support iterations preserve](transversal-directed-random.md).
In particular cardinals and cofinalities are preserved.

*Sizes of early stages.* A condition in the forcing on strings
can be coded by a real since both the strings and the possible
stems form countable sets. Thus under CH the conditions can be
labelled by $\omega_1$, allowing repetitions and reserving label
zero for the weakest condition. These labels are available at every
stage by induction. Indeed, if earlier stages use these labels,
an iteration to $\beta<\lambda$ has a dense set of size at most
$\aleph_1$, using finite supports and decided ordinal labels as
in the [finite support construction](transversal-directed-random.md).
One countable deciding antichain per bit then gives at most
$(\aleph_1)^{\aleph_0}=\aleph_1$ names needed for reals by CH
in $M$. This proves CH at $\beta$. By the forcing theorem choose
in the ground model a name for such a labelling at each stage.
This defines the iteration in $M$.

Choose a generic filter by meeting the countably many dense sets
of $M$ in succession. Write $V_\beta$ for the extension to
stage $\beta$ and $N=V_\lambda$. This is again a countable
transitive model of ZFC. In the last iteration the same name
count gives $\mathfrak c\le\aleph_2$, since in $M$ every
countable sequence of ordinals below $\omega_2$ is bounded there,
so $(\aleph_2)^{\aleph_0}=\aleph_2$.

Each real in $N$ belongs to some $V_\beta$ with $\beta<\lambda$,
since the union of the supports of its deciding antichains is
countable in $M$. By regularity of $\lambda$ in $N$, all members
of any family there of at most $\aleph_1$ reals occur by a common
stage. Indeed, a name for an enumeration indexed by an ordinal
at most $\omega_1$ needs at most $\aleph_1$ countable deciding
antichains for its bits.

### Simultaneous splitting

For each nonmeagre family $\mathcal I$ in $N$,
[reflection](alpha-hitting-reflection.md) gives an early stage
$V_\alpha$ and a subfamily $\mathcal K$ in $N$ of size at most
$\aleph_1$ consisting of reals from that stage. For every sequence
of tests there, some $A\in\mathcal K$ has $H(A)$ meeting every
good test in the sequence.

By CH at each early stage the next forcing has the
[required countable tests](alpha-hitting-tests.md) for all the
reals of that stage. The [preservation theorem](alpha-hitting-preservation.md)
therefore makes $\mathcal K$ an $\omega$-splitting family in $N$.

### Reals added at a single stage

Fix a stage $\beta<\lambda$. The union of the generic stems gives
a sequence of binary strings $(s_n)$, since at each stem the
forbidden strings have finite weight and the available lengths
are unbounded. Indeed, all strings of each length together have
weight one.

*Domination.* For a function $f\in\mathbb N^{\mathbb N}$ in
$V_\beta$ enlarge the forbidden set at every stem of length $n$
by all strings of length at most $f(n)$. This adds finite weight
at each stem. Thus a dense set of conditions enforces
$|s_n|>f(n)$ from the end of the current stem onwards. The
sequence of lengths eventually dominates every old function.
Taking $\beta$ beyond the appearance of all members of any family
of size at most $\aleph_1$ in $N$ shows $\mathfrak b>\aleph_1$.
Since $\mathfrak b\le\mathfrak c\le\aleph_2$, this also proves
$\mathfrak c=\aleph_2$.

*Category.* Read the first bit of each $s_n$, using zero for the
empty string. Either value can be prescribed for the next bit
since the strings beginning with that bit have infinite total
weight. Thus one can extend the stem to realise any prescribed
finite continuation of these bits. The resulting real avoids
every closed nowhere dense set coded in $V_\beta$, since every
prefix has an extension whose cylinder misses the set.

A family of at most $\aleph_1$ meagre subsets of Cantor space in
$N$ is covered by at most $\aleph_1$ closed nowhere dense sets.
Their codes are reals, obtained by recording the finite prefixes
of their points. All codes occur by some common stage, and the
condition that every prefix extends to one outside the code is
absolute between stages. The real just constructed at that stage
escapes the cover. This gives the asserted covering number bound.

*Failure of hitting.* Identify $\mathbb N$ with the finite binary
strings. In $N$ take the family of all infinite sets containing
at most one string of each length. This family is $\omega$-hitting.
Given a sequence of infinite sets, visit each term infinitely often
and on each visit choose from it a string of a previously unused
length. This is possible since every length has only finitely many
strings.

For a subfamily of size at most $\aleph_1$ take $\beta$ so that
each member is in $V_\beta$. Each member has weight at most
$\sum_n2^{-n}=2$, so it can be added to the forbidden sets at
all stems by strengthening any condition. By genericity the
sequence $(s_n)$ eventually avoids each such member. Its range
is infinite by domination, and meets every member of the given
subfamily finitely. This proves the second assertion.
$\blacksquare$
