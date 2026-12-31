# What a counterexample to first-countable Scott sobriety would contain

**TBE-OP-6120 remains open.** Zhengmao He's Problem 4.6 asks whether a
dcpo with a first-countable, locally compact Scott topology must be sober.
The [catalogue equivalence](../../lean/TopologyByExample/OpenProblems/Resolved/FirstScottEquivalence.lean)
turns any counterexample into one with the particular profile asked for in
TBE-OP-6120.

Write $x\le y$ when $x\in\overline{\{y\}}$. Say the principal ideal
$\downarrow x$ has **countable tests** if there are open sets $B_j$ of the
ambient space, indexed by natural numbers, such that for $u,v\le x$,

$$
(\forall j,\ u\in B_j\Rightarrow v\in B_j)\quad\Longrightarrow\quad u\le v.
$$

A countable base for the subspace $\downarrow x$ supplies such tests by
lifting each basic open set to an ambient open set.

## An equivalent existence question

The Lean theorem [`op6120_iff`](../../lean/TopologyByExample/Wip/Scott6120.lean)
says that the requested profile exists exactly when some first-countable
locally compact Scott dcpo contains a point $x$ and a sequence $(p_i)$ with
all of the following properties.

1. The ideal $\downarrow x$ has no countable tests.
2. The $p_i$ are pairwise incomparable, all above $x$, and converge to
   **every** point of the space.
3. For every $z$ the set $\{i:p_i\le z\}$ is finite.
4. For every finite $F\subseteq\mathbb N$ there is a decreasing sequence
   $(a_k)$ above every $p_i$ with $i\in F$. No lower bound of $(a_k)$
   dominates two distinct terms of $(p_i)$, even if the indices are
   outside $F$.

In particular, every finite subset of the sequence has an upper bound,
and no infinite subset does. For the converse direction of the equivalence,
properties 2 and 3 already suffice. Every two nonempty opens contain a
common tail, so the whole space is irreducible. A generic point would
dominate every term.

## How to obtain the sequence

[`separable_counterexample`](../../lean/TopologyByExample/Wip/ScottUniversalSequence.lean)
first reduces the problem to a closed, separable, irreducible subspace
without a greatest point. Indeed, in a closed irreducible set without a
generic point some pair has no common upper bound in the set. Otherwise
the directed supremum would be generic. First countability and
irreducibility give a sequence in the set converging to the pair and to
each of its own terms. Every open meeting the closure of its range thus
contains a tail. This closure contains the pair and inherits the Scott
dcpo structure, first countability and local compactness.

Work in that subspace. The local bases at a countable dense set give a
countable list of nonempty open sets such that each nonempty open contains
a member of the list. Their intersection is empty since a point belonging
to every nonempty open would be greatest. The result on principal ideals
below gives a nonempty open $W$ containing no point with countable tests.
Starting in $W$, refine the list to decreasing nonempty opens $U_i$ with
$U_{i+1}\ll U_i$, where $\ll$ denotes the way-below relation on opens.
Every nonempty open still contains some $U_i$.

The lower-bound argument below gives $x\in W$ and incomparable $p_i\ge x$
in $U_i$ satisfying property 4. Membership in $U_i$ gives convergence to
every point. For each $z$ the open complement of $\downarrow z$ is
nonempty, so it contains a tail. This gives property 3.

## Two sufficient conditions for sobriety

### Countable tests on principal ideals

[`ScottIdeals.soberSpace`](../../lean/TopologyByExample/Wip/ScottPrincipalIdeals.lean)
proves sobriety for a first-countable locally compact Scott dcpo if, in
each closed irreducible set, points with countable tests are relatively
dense. In particular, **second countability of each point closure suffices**.

Here is the change to the [second-countable argument of He and Zhang](../../content/theorems/second-countable-locally-compact-scott-d-space-implies-sober.md).
Let $A$ be closed and let the compact sets $K_i$ satisfy
$K_{i+1}\subseteq\operatorname{int}K_i$. Choose one point $c_i$ with
countable tests in each $A\cap K_i$. Work in the lower set
$D=\bigcup_i\downarrow c_i$. Combine the tests with the complements of
$\downarrow c_i$. This single list detects $u\le v$ whenever $v\in D$,
even for $u$ outside $D$. Indeed, if $v\le c_i$, the complement test
forces $u\le c_i$ first.

Use the minimal points of $K_i$ belonging to $D$. The countable ordinal
rank induction still works because the lower bound of a subsequence of
points of $D$ belongs to $D$. The delicate step is taking limits of the
columns of finite increasing chains. The set $D$ need not be closed.

At a minimal point $y$ record an index $m$ with $y\le c_m$, together
with the truth value of each test at $y$. For a positive test $B_j$ also
record a finite cover of $K_i\setminus B_j$ by tests missing $y$. Such
tests cover because every point of $K_i$ below $y$ equals $y$. Compactness
gives finiteness. The existing finite-chain selection argument stabilises
these countably many records one at a time. The extra index traps each
column eventually in a compact $K_i\cap\downarrow c_m$ inside $D$.
A cluster point there has exactly the eventual test values, by the
finite covers. Comparing adjacent columns gives increasing cluster points,
whose supremum belongs to $A$ and to the saturation of every $K_i$.

Local compactness and irreducibility let us nest such compact
neighbourhoods inside any sequence of opens meeting $A$, provided the
points with tests are relatively dense. Thus all the opens have a common
point in $A$. Applying this to local bases at any two points gives a
common upper bound in $A$, hence a generic point.

### A finite bound on incompatible lower bounds

For a decreasing sequence $a$ put $L(a)=\bigcap_k\downarrow a_k$. Call
two members incompatible in $L(a)$ if no member of $L(a)$ dominates both.
Suppose that for each $x$ there is a finite bound $n(x)$ on the size of
a pairwise incompatible family in $L(a)\cap\uparrow x$, uniform over
all decreasing $a$. The [lower-bound proof](../../lean/TopologyByExample/Wip/ScottLowerBounds.lean)
gives the Baire property on every closed subspace of a core-compact Scott
dcpo under this hypothesis, and sobriety with first countability. If every
bounded decreasing sequence has an infimum, the bound $1$ works everywhere.

The [coherent proof](../../journal/00102-first-countable-scott-sobriety/article.md)
uses greatest ultrafilter limits to get an increasing chain. Here we use the
[grid of decreasing sequences](../../lean/TopologyByExample/Theorems/CoherentLocalScottGrid.lean)
and keep all lower bounds. Given nonempty $U_{i+1}\ll U_i$ with empty
intersection, the grid supplies decreasing columns $a^i$ such that
$L(a^i)\subseteq L(a^{i+1})$ and $L(a^i)$ meets $U_i$. Write
$E=\bigcup_i L(a^i)$.

At each depth $i$ some $q\in E\cap U_i$ has no extension in $E$ meeting a
sufficiently late $U_j$. Otherwise one could successively extend points
in $E\cap U_i$ into arbitrarily late opens and take the directed supremum.
Choose such points successively beyond all earlier cutoffs. No pair has a
common upper bound in $E$. The Scott lower-bound lemma applied inside
$U_1\ll U_0$ gives a subsequence above one $x\in U_0$. Every finite
subset lies in a single $L(a^i)$, giving property 4 and violating any
proposed bound at $x$. The Lean argument also works relative to a closed
set and allows an auxiliary lower subset meeting all the opens.

## Remaining gap

Each term of a column for $F$ dominates the entire finite family.
Yet among the lower bounds of that column, even a single pair from $F$
would have no common upper bound. A finite bound $n(x)$ guarantees a
compatible pair as soon as $|F|>n(x)$. The countable tests give a
different way to choose compatible limits. First countability supplies
a neighbourhood base at each point separately, while the test argument
needs a single countable list that works throughout a principal ideal.
The missing step is to obtain compatible choices without either extra
hypothesis, or to construct a Scott dcpo exhibiting all four properties
above.

The four files are in `Wip`. To check them from `lean/`, run

```sh
lake build --wfail TopologyByExample.Wip.Scott6120
lake lint -- --no-build TopologyByExample.Wip.ScottLowerBounds \
  TopologyByExample.Wip.ScottPrincipalIdeals \
  TopologyByExample.Wip.ScottUniversalSequence TopologyByExample.Wip.Scott6120
```

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
