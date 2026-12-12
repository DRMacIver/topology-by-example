# Two tests for uncountable families of disjoint dispersion sets

This informal argument removes the finite-maximum hypothesis from
the [component intersection argument](two-core-intersection.md).
It distinguishes two tests according to whether the deletions must
be closed. In the case where the tests differ, there is a countable
decreasing sequence of stages indexed by ordinals, with a precise
restriction on where the nonclosed deletions can accumulate.

A candidate is a nontrivial Polish biconnected space without a
dispersion point. Subcandidates are Polish in their own topology.
A core is a closed countable dispersion set. Any subcandidate inherits
all the original disjoint cores by restriction, so in particular both
cores in the question survive every passage below.

Call a subset large if it contains a nondegenerate connected subset
without a dispersion point. For a candidate $Y$ write
$$
\mathcal B(Y)=\{S\subseteq Y:S\text{ countable and }
Y\setminus S\text{ is not large}\}.
$$
Let $\mathcal B_c(Y)$ be the relatively closed members. These families
include the countable dispersion sets and the cores respectively.
A transversal meets every member of the specified family.

## The alternatives

Starting with any candidate, the following tests in order give three
cases.

1. Some subcandidate has uncountably many pairwise disjoint cores.
2. Case 1 fails, but some subcandidate has uncountably many pairwise
   disjoint countable dispersion sets. In such a subcandidate and all
   its subcandidates there is a **proper nonempty closed set** $K(Y)$
   defined intrinsically below. Every further subcandidate meets it
   infinitely. It lies in a single [real-function class](two-core-levels.md).
   The iteration below reaches the empty set at a countable ordinal.
3. Neither occurs. Every subcandidate contains a further subcandidate
   $Z$ with a countable set $T\subset Z$ such that **every countable
   deletion missing $T$ leaves $Z$ a candidate**. Any two such sets
   $T$, even for different subcandidates, have infinite intersection.
   They have an exact duality with the families $\mathcal B(Y)$ below.

This is a division into cases, with no assertion that any of them can
be realized. In particular the third case requires more than a
transversal for the separators of one fixed space.

## Passing from deletions to dispersion sets

For either family, failure of a countable transversal gives a disjoint
family $(S_\xi)_{\xi<\omega_1}$ by avoiding the countable union of
previous choices. Conversely no countable set meets every member of
such a disjoint family. The slight enlargement from dispersion sets
to $\mathcal B$ costs at most one puncture on an uncountable subfamily.

Indeed the complement of $S_\xi$ is totally disconnected or has a
unique nondegenerate component with a dispersion point $p_\xi$.
In the second case adjoin that point to $S_\xi$. If the first case
occurs uncountably often we are done. If some $p$ occurs uncountably
often, puncture the candidate at $p$ and use the corresponding
$S_\xi$ unchanged. Otherwise choose uncountably many disjoint
enlargements recursively. Each point belongs to only countably many
enlargements so every countable initial selection excludes only
countably many indices. Relative closedness is preserved throughout.
We use [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
to keep the punctured space a candidate.

## A canonical closed set when case 1 fails

Every subcandidate $Y$ now admits a countable transversal $T$ for
$\mathcal B_c(Y)$. For each relatively closed countable $S$ missing
$T$, let $C_S$ be the unique nondegenerate component of $Y\setminus S$.
This component is a candidate since the complement is large and the
component is relatively closed in the Polish complement. Put
$$
K_T(Y)=\bigcap_{S}\overline{C_S}^{\,Y}.
$$
It is nonempty by the [closed deletion proof](two-core-intersection.md#the-intersection-and-the-closed-deletion),
which uses only the transversal property. Increasing $T$ increases
$K_T(Y)$. There is a greatest such closed set $K(Y)$, attained by
some countable $T$. Indeed from each basic open meeting the union
of these closed sets choose a transversal whose set meets it. Enlarge
one transversal by all these countably many choices. Its closed set
contains a dense subset of the union, hence the union itself.
Any further countable enlargement still attains $K(Y)$.

For a subcandidate $Z\subseteq Y$,
$$
K(Z)\subseteq Z\cap K(Y).
$$
Use in $Y$ an attaining transversal enlarged by one attaining $K(Z)$.
Every deletion in the intersection for $Y$ restricts to an allowed
one in $Z$, and the component in $Z$ lies in the corresponding
component in $Y$. Taking relative closures gives the inclusion.
Consequently $Z\cap K(Y)$ is infinite, since a finite intersection
could be punctured away. The complement of $K(Y)$ in $Y$ cannot be
large, since the closure of a witness in that open subspace would
be a subcandidate. Thus after at most one puncture $K(Y)$ disperses
the remaining space. In particular, if it is countable it gives a
core there.

For every $S$ avoiding the chosen attaining $T$, one even has
$K(C_S)=C_S\cap K(Y)$. To see the reverse inclusion, $T\cap C_S$
is a transversal in $C_S$ since any relatively closed countable $R$
missing it there gives a relatively closed countable $S\cup R$
missing $T$ in $Y$. The component after deleting $R$ from $C_S$ is
$C_{S\cup R}$, whose closure in $C_S$ contains $C_S\cap K(Y)$.

Every continuous function with at most countably many uncountable
fibres takes one value on $K(Y)$, by cutting between two proposed
values at a countable level missing $T$. Also, $K(Y)=Y$ implies
that $T$ meets every countable closed separator. Indeed $C_S$ would
be dense in $Y$ and relatively closed in $Y\setminus S$, hence
equal to that complement. In fact $Y\setminus A$ is then connected
for every countable $A$ missing $T$. A separation would yield a
closed separator in $A$ by intersecting the ambient closures of the
two sides, since $Y\setminus A$ is dense.
Conversely, if there is a countable transversal for the countable
closed separators, add it to an attaining $T$. Now every allowed
deletion leaves a connected dense subspace, so $K(Y)=Y$.

## Iteration in case 2

Start afresh in a subcandidate $Y$ with uncountably many disjoint
countable dispersion sets. Every subcandidate inherits that family,
so none can have $K(Y)=Y$, by the preceding paragraph.

Define an operation $L$ on closed subsets $W$ of $Y$. If $W$ is
not large take $L(W)=\varnothing$. Otherwise its unique nondegenerate
component $Z$ is a closed candidate and we take $L(W)=K(Z)$.
This is closed and strictly smaller than $W$ when $W$ is nonempty.
The operation is monotone, since in the large case the components
are nested and the preceding inclusion applies. The same comparison
works between relative closed sets in two nested subcandidates
whenever the smaller closed set is contained in the larger one.

Start at $W_0=Y$, apply $L$ at successors and intersect at limits.
The first empty stage $\rho$ is countable. Each nonempty stage loses
a basic open meeting it and missing its successor, and a basic open
cannot be used twice. This argument concerns closed sets and uses no
connectedness of limit intersections.

One can choose $Y$ of least such rank among its subcandidates.
All further subcandidates then have the same rank by monotonicity.
Each nonempty stage meets every subcandidate infinitely, by comparison
at that stage and finite removal. If some nonempty stage is countable,
the process stops at the very next step, and that stage disperses $Y$
by the same open-complement argument, up to one puncture.

## Localization at a step

For each large stage $W$ with component $Z$, one can choose $\omega_1$
pairwise disjoint countable sets $E_\xi\subseteq Z$ such that
$$
E_\xi\cup L(W)\text{ is closed in }W,\qquad
C\subseteq L(W)
$$
for every nondegenerate connected $C\subseteq W$ avoiding $E_\xi$.
At each choice enlarge the attaining transversal in $Z$ by all
earlier choices and any prescribed countable set, then use the
[localized sequence of deletions](two-core-intersection.md#the-intersection-and-the-closed-deletion).
Its set $E$ misses that enlarged transversal. The preceding closure
at each term forces every connected witness avoiding $E$ into
$K(Z)$. All nondegenerate connected subsets of $W$ lie in $Z$.
The choices can even be made disjoint across all the countably many
stages by scheduling the stages for each ordinal $\xi$ in turn.

In particular suppose $K(Y)$ is countable. Take $W=Y$ and include
$K(Y)$ in the prescribed countable set. Each $E_\xi$ is a countable
dispersion set, closed in $Y\setminus K(Y)$, hence a $G_\delta$ in
$Y$. For **each** subcandidate $Z\subseteq Y$, all but countably
many of the traces $E_\xi\cap Z$ accumulate at infinitely many
points of $K(Y)\cap Z$. Otherwise uncountably many traces have the
same finite set of missing closure points, since there are countably
many finite subsets of $K(Y)$. Puncturing $Z$ there would give
uncountably many disjoint closed cores, contrary to exclusion of
case 1. The exceptional indices can depend on $Z$.

## The countable transversal test without closedness

For any candidate $Y$ call a countable $T\subseteq Y$ a support if
some subcandidate $Z\subseteq Y$ stays a candidate after deletion
of **any** countable subset of $Z$ missing $T$. We may always trim
$T$ to $T\cap Z$. Then
$$
T\text{ is a support in }Y
\quad\Longleftrightarrow\quad
T\text{ meets every member of }\mathcal B(Y).
$$
The forward implication follows by restricting deletions to $Z$.
For the converse use the [least closure argument](../conjecture-5-impossibility-route.md#2-every-polish-biconnected-space-has-a-countable-dispersion-set)
on all countable deletions missing $T$. Each complement is large.
As above take a countable list giving the intersection of the
component closures. Now the **entire union** $A$ of the list is
allowed, so its component closure $F$ is the least one. Its component
$Z=F\setminus A$ is a candidate. For any further countable
$B\subseteq Z$ missing $T$, the component after deleting $A\cup B$
has exactly the same closure and equals $Z\setminus B$, proving
the equivalence.

For a fixed witness $Z$, its required stability is equivalent to
$T$ meeting **every countable closed separator of $Z$ infinitely**.
If a separator has finite trace, delete first its part off $T$ and
then that finite trace, contradicting stability and finite removal.
Conversely after any allowed deletion and a further finite deletion,
a separation would give a closed separator in the deleted set by
density. All these punctures are therefore connected, so the first
deletion cannot have left a dispersion point. The complement is
Polish since the deletion was countable. In particular $K(Z)=Z$ in
case 3. For any countable list of cores one may restrict $Z$ further
by deleting the union of their parts outside $T$. It is still a
witness for the same support, and all the listed inherited cores
now lie entirely inside $T$.

Any two supports, even in different subcandidates of the ambient
candidate, meet infinitely. Otherwise puncture their common finite
part from the witnesses and trim the supports. The remaining disjoint
supports still work by finite removal applied after any allowed
countable deletion. Write $Z_0,Z_1$ for these witnesses. Partition
their overlap between the two sides, retaining all exclusive points
and each witness's own support. Require each resulting set to meet
every nonempty compact perfect subset of its witness. This is possible
by the [paired Bernstein construction](../conjecture-5-impossibility-route.md#16-a-countable-dispersion-set-inside-a-polish-intersection).
Only countably many points are reserved for the supports, and before
each requirement fewer than continuum many have been used. The
resulting sets are dense in their witnesses. A separation of one
would give a closed separator in the witness missing the support.
It must be countable since every uncountable closed subset contains a
nonempty compact perfect set. This contradicts the support property,
so the two sets are disjoint nondegenerate connected sets.

In case 3 every subcandidate admits a support by the first test on
$\mathcal B$ and the equivalence. This gives the reverse duality too.
For any countable $S\subseteq Y$,
$$
S\in\mathcal B(Y)
\quad\Longleftrightarrow\quad
S\text{ meets every support in }Y.
$$
Indeed if $Y\setminus S$ is large, the closure of a witness in that
Polish complement is a subcandidate and has a support there disjoint
from $S$. In particular every support is itself in $\mathcal B(Y)$,
since it meets all supports. Removing the dispersion point of the
possible nondegenerate component off the support thus makes its
complement totally disconnected. This is an allowed deletion on the
witness if the point belongs to it. Neither of two disjoint cores
can be a support in $Y$.

The restriction to countable sets in the dualities matters. They
do not decide arbitrary partitions of the ambient space. The three
cases still leave the two-core existence question unresolved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
