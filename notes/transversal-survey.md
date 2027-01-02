# Sufficient conditions for the two transversal dichotomies

There are two independent questions about a family of converging rows.
How often can we meet the rows after they have been thinned? How much
of the original rows can we then keep? Write $F$ for the
[full transversal dichotomy](../content/properties/full-transversal-dichotomy.md)
and $P$ for the [partial transversal dichotomy](../content/properties/partial-transversal-dichotomy.md).

* For $F$, assume that **every** simultaneous thinning to infinite
  subsets permits a converging set meeting **all** rows. Then one
  converging set must almost contain infinitely many original rows.
* For $P$, assume that every thinning permits a converging set meeting
  **infinitely many** rows. Then one converging set must meet infinitely
  many original rows in infinite sets.

The input rows are pairwise disjoint, countably infinite and converge
to the same point. All witnesses converge to that point. The hit witness
and, for $P$, the set of successful indices can depend on the thinning.
The two factorisations
$$
 \alpha_{1.5}\iff\alpha_2\land F,\qquad
 \alpha_3\iff\alpha_4\land P
$$
explain which questions remain once the hit requirements are automatic.
See the [upper](../content/theorems/alpha-2-full-transversal-dichotomy-implies-alpha-1-5.md)
and [lower](../content/theorems/alpha-4-partial-transversal-dichotomy-implies-alpha-3.md)
upgrades and the [account of the four gaps](alpha-gaps.md).

## What suffices

The survey uses all 273 counted properties, including conditions that
may force a space to be small or empty. The two dichotomies are
uncounted. Both participate in implications, contraposition and
derivation of the profiles of spaces.

Here is the complete list of **weakest classes in the recorded theory**
among sufficient conjunctions of one or two counted properties. Each
sufficient singleton or pair implies a row in its column. Conjunctions
that are provably impossible are discarded, and logically equivalent
ones are identified. The entries marked “stronger” suffice too, by way
of a weaker row. A dash has an actual counterexample. The table stays
the same if negated hypotheses are admitted.

| Hypothesis | Full | Partial |
| --- | --- | --- |
| $\alpha_{1.5}$ | weakest | stronger |
| $\alpha_3$ | — | weakest |
| A $\sigma$-locally finite $k$-network | weakest | weakest |
| Locally countable and weakly first countable | weakest | weakest |
| Perfectly normal and hemicompact | weakest | weakest |
| Hereditarily paracompact and $k_{\omega,3}$ | weakest | weakest |
| Monotonically normal and strategically $k$-Menger | weakest | weakest |
| Submetrizable and strategically $k$-Menger | weakest | weakest |
| $G_\delta$ points and $k_{\omega,3}$ | weakest | stronger |
| Hereditarily realcompact and strategically $k$-Menger | — | weakest |

There are eight rows marked weakest in each column. All 56 directed
comparisons between distinct rows in the Full column are refuted by
spaces in ZFC. In the Partial column 55 are refuted that way. The
remaining comparison is equivalent to the absence of measurable
cardinals. The distinction between the logical and topological
questions thus matters even for these short lists.

### Which single properties suffice

In ZFC the 41 positive singletons for $F$ all imply $P$. The only
extra positive singletons for $P$ are $\alpha_2$ and $\alpha_3$.

* Four of the 41 use the network theorem even when the corresponding
  $\alpha$-property need not hold. They are having a countable
  $k$-network, having a $\sigma$-locally finite $k$-network, being an
  $\aleph_0$-space and being an $\aleph$-space.
* The remaining 37 imply $\alpha_{1.5}$. Here is the full list by
  property identifier, so it can be checked directly against the
  [property pages](../content/properties/).

~~~text
alexandrov                 alpha-1                    alpha-1-5
anticompact                artinian                   completely-metrizable
corson-compact             countable-sets-closed      developable
discrete                   eberlein-compact           empty-space-property
finite                     finitely-many-open-sets    first-countable
go-space                   hereditarily-connected     linearly-orderable
locally-finite             locally-metrizable         locally-orderable
locally-pseudometrizable   metrizable                 moore-space
p-space                    polish                     proximal
pseudometrizable           second-countable           semimetrizable
sequentially-discrete      sigma-locally-finite-base  stonean
subsingleton               ultrametrizable            w-space
well-based
~~~

All other positive singleton implications have counterexamples in ZFC
except $\alpha_2\Rightarrow F$. This last assertion over all spaces is
exactly $\alpha_2\Rightarrow\alpha_{1.5}$ by the upper upgrade. The
[second matrix](../content/spaces/matrix-alpha-2/index.md) refutes it
under CH and [Dow’s implication](../content/theorems/laver-alpha-2-implies-alpha-1.md)
proves it under the Laver principles. In particular, failure of the
unconditional SAT implication here has a different meaning from the
failure for $\alpha_3$, which is witnessed in ZFC by the
[tagged level space](../content/spaces/tagged-level-space/index.md).

The signed search adds the negations of exactly four single properties
for **both** goals. They are the two size tests “at least three points”
and “at least four points”, nondegeneracy and the existence of a
nontrivial convergent sequence. Their negations imply the relevant
$\alpha$-properties. The remaining negated singletons have ZFC
counterexamples, six per goal supplied by disjoint sums.

### All the pairs that go beyond the corresponding $\alpha$-property

There is a short description of the 67 pairs for Full and the 74
for Partial which survive deletion of the singleton routes and the
corresponding $\alpha$ route. In each row take **any one** property
on the left with **any one** on the right. Use the following two lists.

* $C$ consists of countability, countable infinitude and local countability.
* $K$ consists of hemicompactness, $k_{\omega,1}$, $k_{\omega,3}$
  and the strategic and Markov versions of each of $k$-Menger and
  $k$-Rothberger.

| First property | Second property | Full | Partial |
| --- | --- | ---: | ---: |
| Cosmic, monotonically normal, perfectly normal, perfectly normal $T_1$, having a separable compression, a $\sigma$-space, submetrizable, or **for Partial only** hereditarily realcompact | Any of $K$ | 49 | 56 |
| Any of $C$, having a countable network, a $G_\delta$ diagonal, $G_\delta$ points, a $G_\delta$ space, hereditarily Lindelöf, hereditarily paracompact, Markov Rothberger, or having a $\sigma$-locally finite network | $k_{\omega,3}$ | 11 | 11 |
| Any of $C$ | Symmetrizable or weakly first countable | 6 | 6 |
| Markov Rothberger | Symmetrizable | 1 | 1 |

The two occurrences of Markov Rothberger concern ordinary open covers.
In $K$ the games use $k$-covers. The network in the second row has
no compact-set requirement.

Every combination in this table holds on a ZFC example failing
**even $\alpha_4$**. Exactly two spaces are needed.
The [sequential fan](../content/spaces/sequential-fan/index.md)
covers the first two rows and the
[symmetric fan](../content/spaces/symmetric-fan/index.md) the last
two. A single example covering all four would be
[Hausdorff](../content/theorems/k-omega-3-space-implies-t2.md)
by the second row and weakly first countable by the third. It would
therefore have [$\alpha_1$](../content/theorems/weakly-first-countable-locally-hausdorff-implies-alpha-1.md)
and hence $\alpha_4$.

Each hypothesis in every pair is essential.
The spaces below witness this simultaneously for the whole table.

### How the common criteria work

The first source of sufficient conditions is the
[countable network test for converging sets](../content/theorems/transversal-network-tests.md).
On each countable subspace it suffices to have countable $cs^*$-character.
This only asks for a countable family at each point such that any
sequence converging there has a subsequence in a member lying inside
a prescribed neighbourhood.

* A $\sigma$-locally finite $k$-network has only countably many nonempty
  traces on a countable subspace. Each layer contributes finitely many
  members through each point. This gives a countable $k$-network there,
  hence [countable $cs^*$-character](../content/theorems/countable-k-network-cs-star.md).
* In a locally countable weakly first countable space, restrict to a
  countable open neighbourhood and use the
  [weak base theorem](../content/theorems/countable-weakly-first-countable-implies-countable-k-network.md).
  The resulting local networks again give
  [countable $cs^*$-character](../content/theorems/local-countable-k-network-cs-star.md).

The second source is the [strategic $k$-Menger game](../content/properties/strategically-k-menger.md).
For a countable support $D$, a winning strategy gives countably many
relatively compact sets $V_n$ such that every compact $K$ has
$K\cap D\subseteq V_n$ for some $n$. Here each open cover of the
ambient space has a finite subfamily covering $V_n$. To see why
countability is possible, at every finite history keep one
continuation for each point of $D$ that the strategy can miss.
A compact set evading all the resulting bounds would give a losing
play. This [compact trace argument](../content/theorems/transversal-game-traces.md)
needs no separation axiom.

At points of countable closed pseudocharacter these pieces are
[first countable](../content/theorems/transversal-relative-bases.md).
The results on passing to countably many subspaces for
[$F$](../content/theorems/transversal-full-subspaces.md) and
[$P$](../content/theorems/transversal-partial-subspaces.md)
apply since a converging set with its limit is compact. This explains
the following five pairs.

* **Submetrizability and the strategy.** Balls shrinking to a point in
  the coarser metric topology give countable closed pseudocharacter.
  One can replace submetrizability by a separable metrizable
  compression. The strategy implies Lindelöfness, which passes to
  the coarser topology [and gives separability](../content/theorems/submetrizable-lindelof-implies-separable-compression.md).
* **$G_\delta$ points and $k_{\omega,3}$.** The compact exhaustion gives
  Hausdorffness and hemicompactness, hence the strategy. Lindelöfness
  and Hausdorffness turn $G_\delta$ points into
  [countable closed pseudocharacter](../content/theorems/lindelof-t2-gdelta-points-imply-countable-closed-pseudocharacter.md).
  The space is also regular and Lindelöf, hence realcompact. Its
  [$G_\delta$ points give hereditary realcompactness](../content/theorems/realcompact-gdelta-points-implies-hereditarily-realcompact.md).
  This explains why this pair drops out of the weakest list for $P$.

* **Monotone normality and the strategy.** Pass to the closure of
  the countable support, which still admits the strategy. This
  separable monotonically normal space is hereditarily Lindelöf
  and Hausdorff. Apply the
  [monotone normality argument](../content/theorems/monotonically-normal-strategically-k-menger-implies-full-transversal-dichotomy.md).
* **Hereditary paracompactness and $k_{\omega,3}$.** Again the closure
  of the support is hereditarily Lindelöf, and Hausdorffness supplies
  $R_1$. Apply the argument for
  [hereditarily paracompact spaces](../content/theorems/r1-hereditarily-paracompact-game-partial-transversal.md).
* **Perfect normality and hemicompactness.** Even the strategy in place
  of hemicompactness suffices. Perfect normality gives $R_1$, countable
  paracompactness and, with Lindelöfness, hereditary Lindelöfness.
  The [quotient argument](../content/theorems/r1-hereditarily-lindelof-game-full-transversal.md)
  uses countable closed pseudocharacter in the Hausdorff quotient
  identifying topologically indistinguishable points. There is no
  $T_1$ assumption on the original space here.

For this last pair one can use any of hemicompactness, the Markov
$k$-Rothberger or $k$-Menger property, or the strategic $k$-Rothberger
or $k$-Menger property. Hemicompactness gives the strongest game
strategy by successively covering the terms of a cofinal sequence of
compacta. In this setting even the weakest strategy
[gives hemicompactness](../content/theorems/hereditarily-lindelof-countably-paracompact-strategically-k-menger-hemicompact.md).
For the monotone normality pair, the two strategic games agree
by [countable paracompactness](../content/theorems/countably-paracompact-strategic-k-menger-strategic-k-rothberger.md).

### The extra criterion for Partial

In a hereditarily realcompact strategically $k$-Menger space one has
regularity, so [compact subspaces cover convergence on each countable support](../content/theorems/transversal-game-regular.md).
Each compact piece has pointwise countable type and is hereditarily
realcompact, hence [has $\alpha_3$](../content/theorems/hereditarily-realcompact-pointwise-countable-type-alpha-3.md).
The partial subspace theorem now gives
[$P$ on the whole space](../content/theorems/hereditarily-realcompact-strategically-k-menger-implies-partial-transversal-dichotomy.md).
The two strategic games agree here too, since a regular Lindelöf
space is paracompact.

This argument genuinely singles out $P$. The
[tagged level compactum](../content/spaces/tagged-level-compactum/index.md)
is compact Hausdorff and hereditarily realcompact. Compactness gives
all the strategies. The space has $\alpha_3$ but fails $F$. Adding a
sequential fan as a disjoint summand keeps this pair and even destroys
$\alpha_4$. Thus the $\alpha_3$ property used in the argument belongs
to the compact pieces and can fail on the space itself.

## Separating the criteria

Here is a compact certificate for the comparisons. Let $S$ denote the
[sequential fan](../content/spaces/sequential-fan/index.md), and use
$\sqcup$ for disjoint sum. Each example satisfies the row at its left.
In each column in which the row is marked weakest it fails every
other weakest row, with just the cardinal exception discussed below.

| Condition or pair | Example |
| --- | --- |
| The relevant $\alpha$-property | [Long ray](../content/spaces/long-ray/index.md) |
| $\sigma$-locally finite $k$-network | [Rationals $\sqcup S$](../content/spaces/rationals-plus-sequential-fan/index.md) |
| Local countability with weak first countability | [$\omega_1$](../content/spaces/omega-one/index.md) $\sqcup$ [symmetric fan](../content/spaces/symmetric-fan/index.md) |
| Perfect normality with the strategy | [Indiscrete pair](../content/spaces/indiscrete-pair/index.md) $\sqcup$ [double arrow](../content/spaces/double-arrow/index.md) $\sqcup S$ |
| Hereditary paracompactness with $k_{\omega,3}$ | [Uncountable Fort space](../content/spaces/fort-uncountable/index.md) $\sqcup$ [double arrow cylinder](../content/spaces/double-arrow-cylinder/index.md) $\sqcup S$ |
| Monotone normality with the strategy | [$\omega_1+1$](../content/spaces/omega-one-plus-one/index.md) $\sqcup S$ |
| Submetrizability with the strategy | [Cantor space with countable deletions](../content/spaces/deletion-cantor/index.md) $\sqcup S$ |
| $G_\delta$ points with $k_{\omega,3}$ | [Double arrow square](../content/spaces/double-arrow-square/index.md) $\sqcup S$ |
| Hereditary realcompactness with the strategy | [Tagged level compactum](../content/spaces/tagged-level-compactum/index.md) $\sqcup S$ |

The reason a small table suffices is that all properties used in the
representatives, taking the strategic game version of the perfect
normality pair, hold on a binary sum exactly when they hold on both
summands. A positive sign must hold everywhere, while different
summands can disprove different competing conditions. Every example
in the table except the long ray even fails $\alpha_4$ by
[reflection to the summands](../content/theorems/sum-alpha-4-reflects.md).
For example, in the perfect normality row the indiscrete pair removes
Hausdorffness, the double arrow prevents a $\sigma$-locally finite
$k$-network, and the fan prevents $\alpha_4$. In the hereditary
paracompactness row the Fort space rules out $G_\delta$ points and
the cylinder rules out monotone normality.

**The cardinal exception.** On a hereditarily paracompact
$k_{\omega,3}$-space the strategy is automatic, and hereditary
realcompactness is [equivalent to having cardinality below every
measurable cardinal](../content/theorems/transversal-game-cardinality.md).
Consequently the implication to the hereditary realcompactness pair
on **all** spaces is [equivalent to the absence of measurable cardinals](../content/theorems/transversal-game-comparison.md).
Indeed, if a measurable cardinal exists, use its discrete space in
place of the discrete part of the Fort summand. If none exists,
the hereditary paracompactness row can be dropped from the Partial
list. The seven remaining criteria are still separated by the same
ZFC examples. This compares the ZFC list under the added hypothesis.
Recomputing the entire list with additional axioms is a separate
operation.

### Removing one of the two hypotheses

For each retained hypothesis in the four-row table we have
a ZFC counterexample to the corresponding singleton implication.
This includes every pair in the four-row table. Take the first row
below when retaining the left-hand hypothesis of any pair. When
retaining the right-hand hypothesis, use the second row below for
symmetrizability or weak first countability, and the third for $K$.

| Retained hypothesis | Fails Full | Fails Partial |
| --- | --- | --- |
| Any left-hand hypothesis, including hereditary realcompactness | [Tagged level space](../content/spaces/tagged-level-space/index.md) | [Space of stars and branches](../content/spaces/star-branch-space/index.md) |
| Weak first countability or symmetrizability | [Tagged level line](../content/spaces/tagged-level-line/index.md) | [Line of stars and branches](../content/spaces/star-branch-line/index.md) |
| Any of $K$ | [Continuum cube](../content/spaces/continuum-cube/index.md) | The same cube |

The two countable spaces in the first row are Hausdorff and almost
discrete. Almost discreteness supplies hereditary paracompactness
and, with $T_1$, monotone normality. Countability gives local
countability and a countable network. In a countable $T_1$ space
every closed set is a $G_\delta$, so normality gives perfect normality.
The Hausdorff completely regular topology with a countable network
admits a separable metrizable compression, and each subspace is Lindelöf
and completely regular Hausdorff. Enumerating the points gives a Markov
Rothberger strategy by covering the current point at each turn. The
two lines retain the failures with symmetrizability. The cube
is compact Hausdorff and has at least $\mathfrak b$ non-indiscrete
factors, so both dichotomies fail.

## Reading and reproducing the enumeration

Run [the survey](transversal-survey.py) at the repository root.

~~~sh
uv run --no-sync python notes/transversal-survey.py --verify --compare --csv work/transversals.csv
uv run --no-sync python notes/transversal-survey.py --verify --compare --signed --csv work/transversals-signed.csv
~~~

The first run uses 37,128 unordered positive pairs. Here are the
counts at commit `0d4b05419f`, with 273 counted properties, 40,702
ZFC clauses and 4,623 named space records. Later additions to the
theory or the examples can change them. Each column partitions the
pairs.

| Outcome for a positive pair | Full | Partial |
| --- | ---: | ---: |
| Incompatible hypotheses | 224 | 224 |
| Sufficient, one hypothesis already suffices | 10,227 | 10,688 |
| Neither singleton sufficient in the clauses, via $\alpha_{1.5}$ or $\alpha_3$ respectively | 1,118 | 1,132 |
| Neither singleton sufficient in the clauses, beyond that $\alpha$ route | 67 | 74 |
| Counterexample with no extra hypothesis | 22,082 | 22,192 |
| Counterexample under additional assumptions only in this search | 1,004 | 33 |
| No conclusion or witness in this search | 2,406 | 2,785 |

Thus there are 1,185 and 1,206 sufficient pairs respectively after
removing all pairs with a sufficient singleton. The last two rows
measure the reach of the search. A counterexample with an axiom
guard does not decide what happens without the guard, and missing
evidence is not a claim that a question is open.

The second run uses 546 literals and 148,512 pairs of distinct
underlying properties. A tilde denotes negation. The extra sufficient
pairs beyond the $\alpha$ route are exactly the same 67 and 74.
In this run the script can use disjoint sums for premises involving
negations. These witnesses are recorded as expressions in named spaces,
with each sign justified by an unconditional equivalence for sums.
The singletons and the eligible pairs always have separate counts.

For context-specific results use, for example,

~~~sh
uv run --no-sync python notes/transversal-survey.py --assume cohen-row-traces --verify
uv run --no-sync python notes/transversal-survey.py --assume laver-principles --verify
~~~

Each command takes the closure of the assumption and uses only named
examples for which all the requirements are covered in that context.
The comparison table concerns the ZFC calculation.

### Checks and limitations

1. For a premise $Q$, first test the joint satisfiability of $Q$ and
   the background clauses. Then test $Q\land\neg F$ or $Q\land\neg P$
   in the same theory. An inconsistent premise is kept separate.
   A third query with the negation of the corresponding $\alpha$-property
   isolates the consequences already explained by that property.
2. Each SAT model certifies many positive or signed queries at once.
   With the verification option every answer is also recomputed by
   direct queries using a second solver. Mutual implication identifies
   equivalent premises. The script checks that each representative
   suffices, that no two in the same list imply one another in the
   clauses and that each reported route is a valid implication.
3. For counterexamples, only established signs on a named space with
   jointly supported assumptions, or consequences of the stated rules
   on sums, count as witnesses. The check also tests the known signs
   together against the theory. The comparison option independently
   reads the required positive and negative signs for the table of
   spaces and checks the availability of each sum rule. It also
   reconstructs the four-row table of extra pairs, compares it with
   the enumeration and checks both deletions and an example failing
   $\alpha_4$ for every pair.
4. A propositional model alone never certifies a topological
   counterexample. The clauses used are the property theory from
   [the model-counting conventions](model-counting.md), before
   projecting away uncounted properties. In particular the survey
   does not assert that every topologically sufficient pair has
   already been recognised.
