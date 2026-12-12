# Replacing a disjoint family by scattered dispersion sets

This is an informal argument using the [avoidance relation](two-core-avoidance.md)
and the [scattered graph refinement](two-core-scattered.md). It has
not been formalized in Lean.

**Theorem.** Let $X$ be a nontrivial Polish biconnected space.
The following are equivalent.

1. There are uncountably many pairwise disjoint countable dispersion
   sets in $X$.
2. For every countable $D\subseteq X$ there is a countable scattered
   dispersion set disjoint from $D$.
3. There are uncountably many pairwise disjoint countable scattered
   dispersion sets in $X$.

Indeed 2 gives 3 by recursion of length $\omega_1$ avoiding the
previous choices, and 3 implies 1. We prove 1 implies 2. The
hypothesis passes to every nondegenerate connected subspace by
restriction. The argument allows dispersion points.

Consequently **any candidate with uncountably many disjoint
countable dispersion sets would give a positive answer to the
two-core question**. A candidate is a space as above without a
dispersion point. Apply the graph theorem to two disjoint scattered
dispersion sets successively. Both become closed discrete, and
the other members of the scattered family remain scattered. Every
connected subset is preserved. Thus in the [transversal division](two-core-transversals.md)
the second case suffices too, allowing a change of topology.

## One step inside a closed connected space

Fix a countable prohibition $D$. Work in a closed nondegenerate
connected subspace $Y$ of $X$, writing $D$ also for its trace.
We need either a scattered dispersion set missing $D$, or a
countable scattered set $E$ missing $D$ and a proper closed
$F\subset Y$ such that
$$
E\cap F=\varnothing,\qquad
C\subseteq F\quad\text{for every nondegenerate connected }
C\subseteq Y\setminus E.
$$

For each closed countable $S\subset Y$ missing $D$, the complement
is either totally disconnected, immediately giving the first
outcome, or has a unique nondegenerate component $C_S$ by
biconnectedness. Assume the latter throughout and form
$$
K=\bigcap_S\overline{C_S}^{\,Y}.
$$
This set is nonempty unless we already have the first outcome.
Indeed choose an increasing sequence $S_n$ giving the same
intersection by second countability and finite unions. Start with
$S_0=\varnothing$ and put $F_n=\overline{C_{S_n}}^{\,Y}$. The
closed sets $F_n$ decrease. If their intersection were empty,
$$
E'=\bigcup_{n\ge0}(F_n\cap S_{n+1})
$$
would be closed countable by local finiteness. Any nondegenerate
connected set avoiding it lies inductively in each $C_{S_n}$,
an impossibility. This is the [localized deletion argument](two-core-intersection.md#the-intersection-and-the-closed-deletion).
Closed countable subsets of $Y$ are scattered by Baire.

Use the equivalence relation on $Y$ in which points are inequivalent
if they can be separated by open sides with countable remainder
missing any prescribed countable set. Transitivity of equivalence
follows by adding the middle point to the prohibition. All of $K$
lies in a single class $F$. Indeed for a cut avoiding $D$ the
component for its remainder lies on one side, so its closure
misses the other open side.

There is more than one class. To see this, a universal relation
would give a countable set meeting all countable closed separators
by the [countable basis argument](two-core-avoidance.md#a-countable-choice-of-cuts).
Explicitly, for each pair of basic opens admitting a countable
transversal for all cuts containing them on opposite sides, take
one such transversal. If a cut escapes their countable union,
choose one basic open inside each side. Cuts
containing those opens on opposite sides can avoid every countable
set, witnessing distinct classes. Yet no countable transversal
exists here. Each of the uncountably many disjoint dispersion sets
inherited by $Y$ contains a closed separator, by intersecting the
closures of two open sides of its disconnected complement. The
complement is dense and nontrivial since $Y$ is crowded Polish.

## Keeping the deletion off the class

For each $y\notin F$ there is an open $U$ containing $F$ whose
closure misses $y$ and whose boundary is countable and misses
$D$. This follows from the [whole-class separation argument](two-core-avoidance.md#separating-entire-classes-by-closed-countable-deletions).
In detail include in the prohibition the countable union of
transversals just constructed. Separate a representative of $F$
from $y$ by three cuts with pairwise disjoint remainders avoiding
the prohibition and $D$. None of the sides about $y$ meets $F$,
and each point of $F$ misses at most one partition. Take $U$ where
at least two of the first sides occur. The intersection of the
three opposite sides is a neighbourhood of $y$ disjoint from $U$.
The boundary lies in the union of the remainders. In particular
$F$ is closed.

Choose a countable list $U_n$ of these opens with
$\bigcap_n\overline{U_n}=F$, by taking a countable subcover of
the exterior. Put
$$
E=\bigcup_n\left(\partial U_n\cap
                 \bigcap_{i<n}\overline{U_i}\right).
$$
This misses $F$ since every $U_n$ contains $F$. It is locally a
finite union of closed sets off $F$, hence relatively closed and
countable in the open Polish space $Y\setminus F$. Thus it is
scattered.

For each $n$, the component associated with $\partial U_n$ lies
inside $U_n$. Otherwise it lies outside $\overline{U_n}$ and
its closure misses $K$, impossible since $\varnothing\ne K\subseteq U_n$.
Now any nondegenerate connected set avoiding $E$ lies inductively
in every $U_n$. Once it lies in the previous opens it misses the
entire next boundary, so it lies in the indicated component. This
gives the required confinement to $F$.

## The transfinite union

Begin with $Y=X$. At each step with the second outcome retain the
deletion $E$ and pass to the unique nondegenerate component of
$F$, stopping if there is none. At a limit take the intersection
of the preceding closed spaces and again pass to its unique
nondegenerate component if present. Components are closed, and the
choice is unique by biconnectedness of $X$. In the first outcome
retain the scattered dispersion set and stop. There are only
countably many steps, since every proper successor decrease loses
a basic open meeting the current closed space and missing the next.

The union of all retained sets is countable and misses $D$.
A nondegenerate connected set avoiding it would survive every step,
including limits, and contradict the stopping condition. To check
scatteredness take any nonempty subset of the union and the **first**
stage represented in it. Isolate a point within its part at that
stage. All later deletions are in a closed set disjoint from this
stage's deletion, so shrinking the neighbourhood isolates the
point in the whole subset. This is why the boundaries were taken
off the entire class before passing to the next stage.

This theorem does not establish existence of the hypothesized
family. In particular the [countable support case](two-core-transversals.md#the-countable-transversal-test-without-closedness)
remains possible in a hypothetical example with two cores.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
