# Property clamping: settling the most restrictive properties

Fixing one property can leave very few full profiles (an assignment of true or false to all 312 properties).
`python -m topology_by_example.property_clamp` lists the literals with at most 1000 profiles allowed by the ZFC
theorems and what is left of each (`docs/agents/tools.md`, "Property clamping"). This note records the first pass,
of 2026-12-22.

| Literal | Allowed before | Unresolved before | Allowed now | ZFC examples | Independent | Above a measurable |
|---|---|---|---|---|---|---|
| `empty-space-property` | 1 | 0 | 1 | 1 | | |
| `subsingleton`, `~nondegenerate` | 2 each | 0 | 2 each | 2 | | |
| `~at-least-three-points` | 5 | 0 | 5 | 5 | | |
| `~at-least-four-points` | 21 | 12 | 14 | 14 | | |
| `discrete` | 14 | 6 | 14 | 8 | 5 | 1 |
| `indiscrete` | 14 | 7 | 14 | 8 | 5 | 1 |
| `ordinal-space` | 745 | 732 | 58 | 26 | 27 | 5 |

No other property or negated property allows at most 1000 profiles. The next smallest were `stonean` (1208),
`has-cofinite-topology` (3158) and `partition-topology` (3391). Every other literal allows more than 6000.

**Ordinal spaces.** The 58 profiles are 16 countable ones and 42 uncountable ones. Up to homeomorphism the
uncountable examples come from the initial ordinal $E$ of a cardinal $\kappa$ and its one-point compactification $A$:
$E$, $A$, $A \sqcup A$, $A \sqcup \mathbb N$ and $A \times \mathbb N$, one of each for each class of $\kappa$ that the
cardinality properties distinguish. The first uncountable ordinal has a profile of its own, with one version under CH
and one under its negation. The implications that cut 745 profiles to 58 are the theorems
`content/theorems/ordinal-space-*` on first countability, finite Cantor–Bendixson rank, the Lindelöf property and
the compact-open topology.

**Measurable cardinals.** The seven profiles of the last column say that the cardinality is at least a measurable
cardinal. ZFC with no measurable cardinals excludes them. If a measurable cardinal exists, they are realised: see the
general theorems `existence-discrete-above-measurable`, `existence-indiscrete-above-measurable` and
`existence-ordinal-profiles-above-measurable`. The consistency of a measurable cardinal does not follow from that of
ZFC, so these profiles cannot be independent in the sense used elsewhere, and the tool marks them `excluded*`.

## Classes above the threshold

The threshold of 1000 profiles misses classes that are determined by the cardinality and one or two further facts.
`--at-fixed-size` finds candidates by fixing the cardinality first, and conjunctions of two or three properties give further
ones. Results of the second pass:

| Class | Unresolved before | Allowed now | ZFC examples | Independent | Above a measurable | Open |
|---|---|---|---|---|---|---|
| `has-cofinite-topology` | most of 3158 | 16 | 8 | 7 | 1 | 0 |
| `connected+embeddable-in-real-line` | 12 | 8 | 2 | 6 | | 0 |
| `connected+linearly-orderable+separable` | 12 | 8 | 2 | 6 | | 0 |
| `connected+topological-manifold+dim-at-most-one` | 12 | 6 | 2 | 4 | | 0 |
| `compact+t2+almost-discrete` | 8 | 9 | 3 | 5 | 1 | 0 |
| `polish+countable` | 6 | 21 | 21 | | | 0 |
| `partition-topology+homogeneous` | 66 | 79 | 30 | 40 | 9 | 0 |
| `finitely-many-open-sets+homogeneous` | 16 | 27 | 15 | 10 | 2 | 0 |
| `metrizable+countable` | 56 | 32 | 32 | | | 0 |
| `door+finite` | 33 | 20 | 20 | | | 0 |
| `door+metrizable` | 6 | 41 | 17 | 20 | 4 | 0 |
| `almost-discrete+locally-finite` | 23 | 27 | 15 | 10 | 2 | 0 |
| `almost-discrete+second-countable` | 58 | 20 | 20 | | | 0 |
| `door+aleph-zero-space` | 81 | 91 | 10 | | | 81 |

**Cofinite spaces.** For a cofinite space with at least two points, every homotopical property reduces to the existence of a nonconstant path. A cofinite space with at least
$\mathfrak c$ points has one, and a countable one does not. Between these cardinalities it has one if $[0, 1]$ is a union
of $\aleph_1$ disjoint nonempty closed sets, and none under Martin's axiom.

**Curves.** A manifold of covering dimension at most one is discrete or locally homeomorphic to $\mathbb R$, because a chart of
dimension at least two contains a closed square. So the connected ones are the empty space, a point, the circle and the line.

**Homogeneous partition spaces.** Such a space is determined by the number $\kappa$ of classes and their common size $\lambda$. The
spaces `content/spaces/indiscrete-blocks-*` realise the pairs that the cardinality properties distinguish. For classes of measurable
size see `existence-indiscrete-blocks-above-measurable`.

**Countable metrizable spaces.** An infinite one has an uncountable, nonabelian homeomorphism group with an element of
infinite order. If its homeomorphism group is topological in the compact-open topology, the space is compact or discrete, and if
its orbits are open, there are at most two. The spaces that are not completely metrizable and have an isolated point then differ in
four respects: open orbits, the Baire property, finitely many orbits and the homeomorphism fixed-point property. The remaining
combinations are realised by sums of countable ordinal spaces with $\mathbb Q$ or with
`content/spaces/rationals-with-isolated-points`, in which $\mathbb Q$ is the set of limit points of a dense set of isolated points.

**Door spaces.** In a door space two nontrivial specialisations share their first or their second point. So a finite door
space that is not discrete is the sum of a finite discrete space with a particular point topology or an excluded point topology. The
theorems `content/theorems/door-*` on rigidity, abelian homeomorphism groups and point stabilizers exclude everything else. A metrizable door space is discrete or almost
discrete, and the infinite ones are determined, as far as the properties here are concerned, by their cardinality and by whether the
point that is not isolated has a compact or a countable neighbourhood. If it has neither, the examples are the stars
`content/spaces/metric-star-*` and the post office metric. The profiles above a measurable cardinal are realised by
`existence-almost-discrete-above-measurable`.

**Almost discrete spaces.** Let $p$ be the nonisolated point of a second countable almost discrete space and $M$ the intersection of
its neighbourhoods. The space is determined up to homeomorphism by the size of $M$, by whether $M$ is open, by whether $p$ has a compact neighbourhood, and
by the number of points outside a small neighbourhood of $p$. If $M$ is open, the space is a sum of an excluded point
space and a discrete space. If not, it is a sum of a discrete space with a convergent sequence or a metric fan in which the limit or the
vertex may be replaced by a larger set. The theorems `content/theorems/almost-discrete-*` exclude everything else.

**What is left.** The class `door+aleph-zero-space` has 81 unresolved profiles. These spaces are countable, but they need not be first countable, so their
profiles depend on finer properties of filters on $\mathbb N$ (the $\alpha_i$-properties, fan tightness, the Pytkeev and Reznichenko properties).

A scan of all pairs of literals with at most 100 allowed profiles leaves these unresolved (allowed, open):

| Pair | Allowed | Open |
|---|---|---|
| `almost-discrete+finitely-generated-homology` | 27 | 4 |
| `alexandrov+biconnected` | 32 | 6 |
| `finite+hereditarily-connected` | 24 | 12 |
| `partition-topology+toronto` | 41 | 13 |
| `completely-metrizable+real-tvs-topology` | 99 | 16 |
| `rigid+stonean` | 47 | 30 |
| `door+second-countable` | 65 | 32 |
| `countable-pi-weight+stonean` | 64 | 58 |
| `finite-cantor-bendixson-rank+hereditarily-connected` | 75 | 70 |
| `door+aleph-zero-space` | 91 | 81 |

## The partition of the interval and random reals

Miller (1980, Theorem 5) attributes to Stern and to Kunen that the statement holds in every random real extension of a model
of CH. We give an argument. Let $M$ be a model of ZFC and CH, and add $\kappa$ random reals to $M$ with a measure algebra.

Work in $M$. By CH there are $\aleph_1$ Borel probability measures on $[0, 1]$. List them as $(\mu_\alpha)_{\alpha < \omega_1}$. We
construct increasing countable families $\mathcal F_\alpha$, $\alpha < \omega_1$, of pairwise disjoint nonempty closed nowhere dense
subsets of $[0, 1]$, starting with $\mathcal F_0 = \emptyset$ and taking unions at limits. Given $\mathcal F_\alpha$, let $U$ be the complement of $\bigcup \mathcal F_\alpha$. By the Baire
category theorem $U$ is nonempty. The measure $\mu_\alpha$ has only countably many atoms, so there is a countable dense set
$D \subseteq [0, 1]$ with $\mu_\alpha(D) = 0$. By inner regularity there are countably many pairwise disjoint closed sets
contained in $U \setminus D$ whose union has the same $\mu_\alpha$-measure as $U$. They are nowhere dense, because they miss $D$.
Add the nonempty ones to $\mathcal F_\alpha$ to obtain $\mathcal F_{\alpha+1}$, and if there are none, add a one-point subset of $U$. Then
$\mu_\alpha(\bigcup \mathcal F_{\alpha+1}) = 1$. Let $\mathcal F$ be the union of all the families $\mathcal F_\alpha$. It has $\aleph_1$ members.

In the extension, replace each member of $\mathcal F$ by the closed set with the same code. These sets are pairwise disjoint,
since disjointness of closed subsets of $[0, 1]$ is absolute, and nonempty, since they contain points of $M$. For each $\alpha$
the countable union $\bigcup \mathcal F_{\alpha+1}$ is a Borel set coded in $M$, and its reinterpretation is the union of the reinterpreted
members. Let $x \in [0, 1]$ be a point of the extension. A name for $x$ and the
measure on the algebra determine a Borel probability measure on $[0, 1]$ in $M$, the distribution of $x$, and $x$ lies in every
Borel set coded in $M$ which has full measure for this distribution. The distribution is $\mu_\alpha$ for some $\alpha$, so $x$ belongs to
a member of $\mathcal F_{\alpha+1}$. Hence $\mathcal F$ gives a partition of $[0, 1]$ in the extension. The forcing has the countable
chain condition, so it preserves cardinals, and $\mathfrak c \ge \kappa$ in the extension. For $\kappa = \aleph_3$ this gives
$\aleph_2 < \mathfrak c$.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
