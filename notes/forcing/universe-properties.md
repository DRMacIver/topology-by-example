# Topological properties of a universe

The aim is to treat models of ZFC as we treat spaces. Choose topological
statements that ZFC does not decide, regard each as a property a universe may
have, and ask which combinations occur. This note chooses the properties from the ledger of open problems
and says what is known about their combinations. We retain, in some form, all the statements of the
[original ten-question comparison](topological-extremes.md#ten-questions), called the earlier note below.
[Where would a topologist want to live?](topological-extremes.md) combines those ten with the
thirteen exact properties and classifies the maximal and minimal sets of affirmative answers.

There are **27 properties**, in two groups.

* **Thirteen have exact set-theoretic translations.** Which combinations
  occur is then a question of pure set theory. The implications between them allow
  **101 of the 8192** assignments, and [each of these occurs](universe-combinations.md).
* **Fourteen are known to hold in some universe and fail in another**, with no
  exact translation yet.

## How the ledger was sorted

I took every entry with a certified consistency result on at least one side and
no decision in ZFC, together with entries merged into one of these by a proved
equivalence. There are 1154. Of these 270 have both sides, 803 have one, and 81
have only the equivalence. The
[classification](universe-properties.yaml) puts 953 of them in exactly one of 60 classes each,
and records whether the entry is equivalent to the class statement, to its negation, or
only related. *Related* makes no logical claim. The other 201 are listed there and wait for a class.

| | Classes | Entries |
|---|---:|---:|
| Exact properties | 13 | 110 |
| Properties with both sides | 14 | 273 |
| Extended list | 6 | 61 |
| Reserve, one side missing | 18 | 246 |
| Set aside | 9 | 263 |

I also went through the theorem pages that assume an axiom. Several of the best
candidates have no ledger entry in the right form and come from there.

Three tests governed the choice. A property should be a theorem one would like to
have, stated without cardinals where possible. It should not be known to be
equivalent to another. And the list should cover genuinely different mechanisms,
including cardinal arithmetic, small covers, trees, sequences in compacta and separation.

## Thirteen properties with exact translations

*Small* means of size at most $\aleph_1$.
The [profile interpretation](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ProfileInterpretation.lean)
identifies all thirteen fields in the universe of sets with the statements in this table.

| | Property | Equivalent to |
|---|---|---|
| BN | Every nonmetrizable dyadic compactum contains $\beta\mathbb N$. | CH |
| X | Every extremally disconnected closed subspace of a separable compact Hausdorff space is ccc. | $2^{\aleph_1}>\mathfrak c$ |
| D | Every sequentially compact dyadic compactum is metrizable. | $\mathfrak s=\aleph_1$ |
| C | Every small countably compact, separable, first countable, locally compact, normal Hausdorff space is compact. | $\mathfrak t>\aleph_1$ |
| Hu | Every small Lindelöf space is Hurewicz. | $\mathfrak b>\aleph_1$ |
| Me | Every small Lindelöf space is Menger. | $\mathfrak d>\aleph_1$ |
| R | Every small Lindelöf space is Rothberger. | $\operatorname{cov}(\mathcal M)>\aleph_1$ |
| M | Every small crowded separable metrizable space is meagre in itself. | $\operatorname{non}(\mathcal M)>\aleph_1$ |
| E | Every small separable, first countable, locally compact, normal Hausdorff space has countable extent. | no uncountable $Q$-set |
| Z | Every metrizable Rothberger space is countable. | Borel's conjecture |
| Co | Every ccc Corson compactum is metrizable. | $\mathrm{MA}(\aleph_1)$ |
| O | Every ccc linearly ordered space is separable. | Souslin's hypothesis |
| Pa | Every uncountable space with the cofinite topology has a nonconstant path. | $[0,1]$ is a union of $\aleph_1$ disjoint nonempty closed sets |

W of the earlier note is the negation of D, so it is dropped. Hu, Me and R
form a natural scale, and with C, D and M they test six of the
classical cardinals at $\aleph_1$.

**What is proved where.** All thirteen equivalences are
[proved in Lean](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Translations.lean).
For Pa, the [translation to tree codes](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/PartitionTranslation.lean)
also identifies the statement with the closed partition field of the forcing library in the universe of sets.
For Co the step from ccc posets of size $\aleph_1$ having precaliber
$\aleph_1$ to $\mathrm{MA}(\aleph_1)$ is the theorem of Todorčević and Veličković. The arguments for X, Pa
and Z are these.

*X.* The library's [translation](../../data/open-problems/solutions/TBE-OP-5007.yaml)
concerns extremally disconnected compacta of weight at most $\mathfrak c$. A
compact Hausdorff space has weight at most $\mathfrak c$ exactly when it embeds in
a separable compact Hausdorff space. Indeed it then embeds in $[0,1]^{\mathfrak c}$,
which is separable, and a separable regular space has weight at most $\mathfrak c$
since its regular open sets are determined by their traces on a countable dense set.

*Pa.* A partition of $[0,1]$
[gives the paths](../../content/theorems/interval-partition-cofinite-uncountable-implies-nonconstant-path.md).
Conversely, take a nonconstant path into $\omega_1$ with the
cofinite topology. Its nonempty fibres are closed, disjoint and at least two in number.
By [Sierpiński's theorem](../../content/theorems/sierpinski-theorem.md) there are
uncountably many, so exactly $\aleph_1$.

The [equivalence with a partition of Cantor space](../../lean/TopologyByExample/Theorems/UniverseProperties/CantorPartition.lean)
requires care at the dyadic rationals. A partition of the interval pulls back by binary expansion.
Conversely a partition of Cantor space gives a partition of Baire space into at most $\aleph_1$
compact sets, by the argument below for the dominating number. Enumerate the eventually constant
binary sequences as $d_n$. Send each remaining sequence $x$ to the function taking $n$ to
the first index where $x$ and $d_n$ differ. Its graph is closed in the product of Cantor space
with Baire space, since a proposed first disagreement is tested on finitely many bits.
The inverse images of the compact pieces are therefore closed in Cantor space.
Adjoin the singletons of the $d_n$. Now two distinct points with the same binary expansion
value are both singleton pieces. The distinct nonempty images form a closed partition of the
interval. They are nowhere dense, since the singleton pieces have dense union, so there are
uncountably many by the Baire category theorem.

*Z.* [Borel's conjecture gives Z](../../content/theorems/borel-conjecture-rothberger-images.md).
Conversely suppose Z holds and some uncountable set of reals has strong measure zero.
Take a subset $X$ of size $\aleph_1$. If $\mathfrak b=\aleph_1$, a
[bounding scale](../../content/theorems/bounding-scale-rothberger.md) contradicts Z.
So $\mathfrak b>\aleph_1$, and we show that $X$ is Rothberger. Let $(\mathcal U_n)$ be open
covers of $X$. For $x\in X$ let $f_x(n)$ be the least $k\ge1$ for which the ball
$B(x,1/k)$ in $X$ lies in a member of $\mathcal U_n$, and choose $g$ eventually
dominating every $f_x$. Put
$$
X_m=\{x\in X:f_x(n)\le g(n)\text{ for all }n\ge m\}
$$
and pick disjoint infinite sets $A_m\subseteq[m,\infty)$. Since $X_m$ has strong
measure zero, it is covered by sets $S_n$, $n\in A_m$, of diameter less than
$1/(g(n)+1)$. If $S_n$ contains a point $x$ of $X_m$, then $S_n\cap X$ lies in
$B(x,1/f_x(n))$ and so in one member of $\mathcal U_n$. Choose that member, and choose arbitrarily for all other $n$. All the
choices together cover $X$, contradicting Z.

## Which of the 8192 combinations survive

The implications used are these.

* BN implies X, D and Pa, and the failure of C, Hu, Me, R and M.
* X implies E.
* C implies R and Hu, and the failure of D and of E.
* The failure of D implies M and Me. Hu also implies M and Me.
* R implies Me and the failure of Z. Z implies Hu.
* Co implies C and O.
* Pa implies the failure of Me.

The last is the least familiar. Suppose $[0,1]$ is a union of $\aleph_1$ disjoint
nonempty closed sets, called pieces. Let $U$ be the union of all relatively open rational intervals of $[0,1]$ meeting
only countably many pieces, and $F=[0,1]\setminus U$. Only countably many pieces meet $U$,
so $F\ne\varnothing$. If a piece contained $F\cap V\neq\varnothing$ for an open $V$,
then $V$ would meet only that piece and pieces meeting $U$. That is countably many, so
$V\subseteq U$, a contradiction. Hence each piece is nowhere dense in $F$. In particular
$F$ is crowded. Remove countably many pieces whose union contains a countable dense
subset of $F$. What is left of $F$ is a nonempty Polish space, and no nonempty open
subset of it has compact closure in it, since the removed set is dense and has no interior in $F$.
Hence it contains a closed copy of $\omega^\omega$, which is therefore covered by
$\aleph_1$ compact sets. So $\mathfrak d=\aleph_1$. For Cantor space in place of $[0,1]$ this is
[proved in Lean](../../lean/TopologyByExample/Forcing/Universe/Partition.lean).

Here are the assignments realised by the initial library models, with
the order BN X D C Hu Me R M E Z Co O Pa. Pa holds in the random model
by a [theorem of Miller](../../content/axioms/interval-aleph-one-closed-partition.md). In the Sacks model it holds
by Theorems 6.6 and 7.6 of [Moore, Hrušák and Džamonja](https://arxiv.org/abs/math/0608641).

| Pattern | Models |
|---|---|
| `+++-----+---+` | 1 and 5a, CH with a Souslin tree |
| `-++--++-+----` | 5b, Cohen with $2^{\aleph_1}>\mathfrak c$ |
| `--+--++-+----` | 2 and 3, Cohen |
| `--+--++++----` | A, finite-support random iteration |
| `--+----++---+` | 9, random algebra |
| `--+-----+---+` | B, Sacks |
| `--+--+--+----` | 13, Miller |
| `--+-++-+++---` | 11, Laver |
| `-+--+++++----` | 7b, $\mathfrak p<\mathfrak b,\mathfrak s$ |
| `---+++++-----` | 6b and 7a, $\sigma$-centred axiom with a Souslin tree |
| `---+++++--++-` | 4, 6, 8, 10 and 12, $\mathrm{MA}(\aleph_1)$ |

That is eleven patterns. The Dow–Tall and Judah–Shelah models of
the earlier note give at most two more. The library models vary O very little.
It holds in them only together with $\mathrm{MA}(\aleph_1)$.

A [separate note](universe-combinations.md) gives a model for each of the 101
assignments, proved in Lean.

## Fourteen properties without a known translation

The columns give certified hypotheses. The topology is an ordinary Lean theorem
from the hypothesis, and the hypothesis is what the forcing library certifies.

| | Property | Holds under | Fails under | Ledger |
|---|---|---|---|---|
| L | Every perfectly normal compact Hausdorff space is separable. | $\mathrm{MA}(\aleph_1)$ | a Souslin tree | 4829 |
| N | Every perfectly normal countably compact space is compact. | [$\mathfrak t>\aleph_1$](../../lean/TopologyByExample/Theorems/TowerPerfectlyNormal.lean) | $\diamondsuit$ | 4864 |
| K | Every hereditarily separable compact Hausdorff space is perfectly normal. | $\mathrm{MA}(\aleph_1)$ | $\mathfrak b=\aleph_1$ | 4997 |
| T | Every compact Hausdorff space of size at most $\mathfrak c$ is sequentially compact. | $2^{\aleph_1}>\mathfrak c$, or $\mathfrak t=\mathfrak c$ | $\mathfrak s=\aleph_1$ and $2^{\aleph_1}=\mathfrak c$ | 4944 |
| A | Every countably tight compact Hausdorff space is sequential. | PFA with $\mathfrak t=\mathfrak c$ | $\diamondsuit$ | 1340 |
| B | Every completely normal compact Hausdorff space is sequentially compact. | PFA with $\mathfrak t=\mathfrak c$ | $\diamondsuit$ | 1343 |
| J | Every separable completely normal compact Hausdorff space is countably tight. | [no uncountable $Q$-set, or OCA for sets of size $\aleph_1$](../../lean/TopologyByExample/Theorems/CompletelyNormalTightness.lean) | $\mathrm{MA}(\aleph_1)$ with an NSV tower | pages |
| V | Every separable sequentially compact Hausdorff compactum has size at most $\mathfrak c$. | the two-column principle | [$2^{\mathfrak t}>\mathfrak c$](../../lean/TopologyByExample/Theorems/TowerTreeCompactum.lean) | 4999 |
| I | Every infinite compact Hausdorff space contains $\beta\mathbb N$, a point of countable $\pi$-character or a nontrivial convergent sequence. | CH | $\mathfrak s=\aleph_1$ without CH | 0562 |
| Hp | Every completely normal Corson compactum is hereditarily paracompact. | [First-countable separation $F$](topological-models/first-countable.md), in particular under $\diamondsuit$ for stationary systems | An uncountable $Q$-set together with either [a Souslin tree](../../lean/TopologyByExample/OpenProblems/Resolved/CorsonSouslinQ/Answers.lean) or [a nonmeagre set of size $\aleph_1$](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/MeagreConesRule.lean) | 4813 |
| F | Every normal first countable $T_1$ space is $\aleph_1$-collectionwise Hausdorff. | $\diamondsuit$ for stationary systems | $\sigma$-centred axiom without CH | 3688 |
| Mp | The product of two Menger subspaces of $\mathbb R$ is Menger. | the Miller principles | CH | 0145 |
| Al | Every $\alpha_2$ space is $\alpha_1$. | the Laver principles | [$\mathfrak t=\mathfrak b$](../../lean/TopologyByExample/Theorems/TowerAlpha.lean) | 11573 |
| Tr | Every autohomeomorphism of $\beta\mathbb N\setminus\mathbb N$ comes from a bijection between cofinite subsets of $\mathbb N$. | OCA | CH | pages |

The PFA construction for A and B starts with a supercompact cardinal.
There is also a [model with small meagre uniformity](../../lean/TopologyByExample/Forcing/AutomorphismModels/Silver/LargeCover.lean)
that gives both conclusions without that hypothesis. Take
`exists_qSet_smallUniformity_automorphismsInduced true`. Free sequences (FP)
give SA, and SA together with the compact point principle (SQ) gives A.
Inseparable steps (US) give J, so A and J give B.

Full OCA also needs no large cardinal.
[One model built from ZFC](../../lean/TopologyByExample/Forcing/OCAZFC/Model.lean),
called Model 8a here, satisfies OCA, $\mathrm{MA}(\aleph_1)$ and $\mathfrak c=2^{\aleph_1}=\aleph_2$. So
[Tr holds there](../../lean/TopologyByExample/OpenProblems/Resolved/RemainderTrivialUnderOCA.lean).
J comes from the [arithmetic](../../content/theorems/not-two-pow-aleph-one-eq-c-compact-t2-separable-completely-normal-implies-countably-tight.md)
and [OCA](../../content/theorems/oca-compact-t2-separable-completely-normal-countably-tight.md)
theorems and the [Nyikos–Soukup–Veličković compactum](../../content/spaces/nsv-gamma-n-compact/index.md).
For Tr, CH gives an
[autohomeomorphism with exactly one fixed point](../../lean/TopologyByExample/Theorems/RemainderSingleFixedPoint.lean),
obtained by gluing a P-point to its image under a fixed-point-free involution. One
[induced by a bijection between cofinite sets](../../lean/TopologyByExample/OpenProblems/Resolved/RemainderNontrivialUnderCH.lean)
fixes a neighbourhood of each of its fixed points.

Further implications link these to the first group.

* C implies N, E implies J, X implies the failure of V, and the failure of Hu implies the failure
  of Al. If $\mathfrak t=\mathfrak c$ then V fails.
* T implies [$\mathfrak c<2^{\mathfrak h}$](../../lean/TopologyByExample/Theorems/DistributivityCompactum.lean).
* [The first Miller principle is $\mathfrak r=\aleph_1$, and the second is $\mathfrak g>\aleph_1$](../../lean/TopologyByExample/Theorems/MillerCardinals.lean).
* BN implies I and the failure of L, Mp, Al and Tr. X implies T and J.
* If D holds, then [I is equivalent to CH](../../lean/TopologyByExample/OpenProblems/Resolved/MultiCatLayer045.lean),
  and so to BN.
* Co implies L, N and K. L implies O, and K implies Hu.
* [F implies Hp](topological-models/pairs.md#why-f-implies-hp).
* The failure of Me implies the failure of Mp. Indeed Mp fails whenever
  $\mathfrak d\le\mathfrak r$, and in particular if $\mathfrak d=\aleph_1$,
  $\mathfrak b=\mathfrak d$ or $\operatorname{cov}(\mathcal M)=\mathfrak c$, by results of
  Szewczak and Tsaban ([Products of Menger spaces](https://arxiv.org/abs/1603.03361)) and of
  Szewczak, Tsaban and Zdomskyy ([Finite powers and products of Menger
  sets](https://arxiv.org/abs/1903.03170)). I have used the statements but have not checked the proofs.
* F implies E, since a $Q$-set gives a normal separable
  [branch space](../../content/theorems/small-normal-extent.md) with an uncountable
  closed discrete set.

K implies O: a Souslin tree gives a hereditarily separable compact Hausdorff space which is not
perfectly normal. This is [proved in Lean](universe-theorems.yaml).

Without D, only I has an exact reformulation in the library, and it is still about spaces. It says that
if a compact Hausdorff space without nontrivial convergent sequences has a closed subspace
mapping onto $2^{\omega_1}$, then it has one mapping onto $2^{\mathfrak c}$.

## The library models

The table covers the 28 models registered in the library. The models built for single assignments are in
[universe-combinations.md](universe-combinations.md) and [universe-theorems.yaml](universe-theorems.yaml).
An asterisk marks a value that uses an ordinary argument or a published result.
Model 12 starts from a supercompact cardinal. The extra GCH assumption listed for
that model concerns the indicated bound on the power of the continuum.
Other values come from certified hypotheses
through implications proved in Lean. The implications are proved for the stated hypotheses. The
[verification guide](../../docs/verification.md) explains their interpretation in models.
A blank is unknown here.

| Model | BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 1 | ✓ | ✓ | ✓ | – | – | – | – | – | ✓ | – | – | – | ✓ | – | – | – | ✓ | – | – | ✓ | – | ✓ | ✓ | ✓ | – | – | – |
| 2 | – | – | ✓ | – | – | ✓ | ✓ | – | ✓\* | – | – | – | – | – | –\* | – | – | –\* | –\* | ✓\* | ✓ | – |  |  | – | – | –\* |
| 3 | – | – | ✓ | – | – | ✓ | ✓ | – | ✓\* | – | – | – | – | – |  | – | – |  |  | ✓\* | ✓\* | – |  |  |  | – | –\* |
| 4 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  |  |  | – |  | ✓ | – | – | – |  |
| 5a | ✓ | ✓ | ✓ | – | – | – | – | – | ✓ | – | – | – | ✓ | – | – | – | ✓ | – | – | ✓ | – | ✓ |  |  | – | – | – |
| 5b | – | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | – | – | – | – | – | – | – | ✓ | – | –\* | ✓ | – | – |  |  | – | – | –\* |
| 6 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  |  | – | – |  | ✓ | – | – | – |  |
| 6b | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | – | – | – | – | ✓ | – | ✓ |  |  | – | – |  | – | – | – | – |  |
| 7a | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | – | – | – | – | ✓ | – | ✓ |  |  |  | – |  | – | – | – | – |  |
| 7b | – | ✓ | – | – | ✓ | ✓ | ✓\* | ✓ | ✓ | –\* | – | – | – | – | – | – | ✓ | – |  | ✓ | – |  |  |  | – | – |  |
| 8 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  | ✓\* | ✓ | – |  | ✓ | – | – | – |  |
| 8a | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  | ✓ | ✓ | – |  | ✓ | – | – | – | ✓ |
| 9 | – | – | ✓ | – | – | – | – | ✓ | ✓\* | – | – | – | ✓\* | – | –\* | – | – | –\* | –\* | ✓\* |  | – |  |  | – | – |  |
| 9a | – | ✓ | ✓ | – | – | – | – | ✓ | ✓ | – | – | – | ✓\* | – | – | – | ✓ | – | –\* | ✓ | – | – |  |  | – | – |  |
| 9b | – | – | ✓ | – | – | ✓ | – | ✓ | ✓\* | – | – | – | – | – | –\* | – | – | –\* | –\* | ✓\* |  | – |  |  | –\* | – |  |
| 9c | – | ✓ | ✓ | – | – | ✓ | – | ✓ | ✓ | – | – | – | – | – | – | – | ✓ | – | –\* | ✓ | – | – |  |  | –\* | – |  |
| 9d | – | – | ✓ | – | ✓ | ✓ | – | ✓ | ✓\* | –\* | – | – | – | – | –\* | – | – | –\* | –\* | ✓\* |  | – |  |  | – | –\* |  |
| 9e | – | ✓ | ✓ | – | ✓ | ✓ | – | ✓ | ✓ | –\* | – | – | – | – | – | – | ✓ | – | –\* | ✓ | – | – |  |  | – | –\* |  |
| 10 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | –\* |  |  |  |  | –\* | ✓ | – |  | – |  |
| 11 | – | – | ✓ | – | ✓ | ✓ | – | ✓ | ✓\* | ✓ | – | – | – | – | –\* | – | – | –\* |  | ✓\* |  | – |  |  | – | ✓ | –\* |
| 11a | – | ✓ | ✓ | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | – | – | – | – | – | – | ✓ | – |  | ✓ | – | – |  |  | – | ✓ | –\* |
| 12 (supercompact cardinal (+ GCH at κ for ¬(ℵ_ω ≤ 2^c))) | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – |  | ✓ | – | – | – | ✓ |
| 13 | – | – | ✓\* | – | – | ✓ | – | –\* | ✓\* | – | – | – | – | – | –\* | – | – | –\* |  | ✓ | ✓\* | –\* |  |  | ✓ | – | – |
| 13a | – | ✓ | ✓\* | – | – | ✓ | – | –\* | ✓ | – | – | – | – | – | – | – | ✓ | – |  | ✓ | – | –\* |  |  | ✓ | – | – |
| A | – | – | ✓ | – | – | ✓ | ✓ | ✓ | ✓\* | – | – | – | – | – | –\* | – | – | –\* | –\* | ✓\* |  | – |  |  | – | – |  |
| A1 | – | ✓ | ✓ | – | – | ✓ | ✓ | ✓ | ✓ | – | – | – | – | – | – | – | ✓ | – | –\* | ✓ | – | – |  |  | – | – |  |
| B | – | – | ✓ | – | – | – | – | – | ✓\* | – | – | – | ✓\* | – | –\* | – | – | –\* |  | ✓\* | ✓\* | – |  |  | – | – | –\* |
| B1 | – | ✓ | ✓ | – | – | – | – | – | ✓ | – | – | – | ✓\* | – | – | – | ✓ | – |  | ✓ | – | – |  |  | – | – | –\* |

Some of the blanks may be answered in the literature. Most of them are in the columns Hp, F, Tr and B.
The values of F without a star use the uncountable $Q$-set construction inside
[the solution of 3688](../../lean/TopologyByExample/OpenProblems/Resolved/MultiCatLayer036.lean).
Its stated theorem has two further hypotheses that the proof does not use.

## Kept in reserve

**Extended list.** These have both sides but overlap more with the list above.

* Every space of size less than $\mathfrak c$ has weight at most $\mathfrak c$. This is
  exactly $2^\kappa\le\mathfrak c$ for all $\kappa<\mathfrak c$ (10898).
* No special Aronszajn tree is countably paracompact (2576).
* Every regular hereditarily Lindelöf space with a point-countable base is separable (2130).
* Every first countable Tychonoff space of weight less than $\mathfrak c$ embeds densely in a
  first countable countably compact Tychonoff space (1726).
* Every countably tight ccc compact Hausdorff space is separable. This strengthens L and follows
  from [$\mathrm{MA}(\aleph_1)$](../../content/theorems/ma-aleph-one-compact-t2-ccc-countably-tight-implies-separable.md).
* The product of two ccc spaces is ccc. Both sides are classical, from
  $\mathrm{MA}(\aleph_1)$ and from the square of a Souslin line, but the ledger does not
  state it in this form.

**One side missing.** These would be good properties as soon as the other side is available.

| Property | Known side |
|---|---|
| Every regular hereditarily separable space is Lindelöf. | fails if $\mathfrak b=\aleph_1$ |
| Every normal Moore space is metrizable. | fails in Model 7a |
| Every compact Hausdorff space with hereditarily normal square is metrizable. | fails in Model 7a |
| Every perfectly normal locally compact Hausdorff space is paracompact. | fails if $\mathfrak b=\aleph_1$ |
| Every infinite compact Hausdorff space contains $\beta\mathbb N$ or a nontrivial convergent sequence. | fails under $\diamondsuit$ |
| Every separable first countable countably compact Hausdorff space is compact. | fails under CH |
| There is no Dowker space of size $\aleph_1$. | fails under $\diamondsuit$ |
| Every perfectly normal locally connected compact Hausdorff space is metrizable. | fails with a Souslin tree |
| Every regular Lindelöf space has a Lindelöf product with the irrationals. | fails under CH |
| Every extremally disconnected Hausdorff group is discrete. | fails under CH |
| The countable box power of $\mathbb R$ is normal. | holds if $\mathfrak d=\aleph_1$ |
| Every compact Hausdorff space with a small diagonal is metrizable. | holds under CH |
| Every countably tight homogeneous compact Hausdorff space is first countable. | holds under CH |
| Every first countable linearly Lindelöf Tychonoff space is Lindelöf. | holds under CH |

The first four are the ones to complete first, since the ledger or the earlier
note records a published consistency proof of the missing side. The normal Moore space statement
needs large cardinals, and the published proof for perfectly normal locally compact spaces uses a
supercompact cardinal. For most of the others the missing side is an open problem.
The file has four more classes of this kind.

**Set aside.** The largest group consists of statements about cardinals, filters,
almost disjoint families, trees or Banach spaces. They are not
topological, though many will reappear as translations. Next are the special points of
$\beta\mathbb N\setminus\mathbb N$, which would make a second list of their own. A
further family asserts that some space of size less than $\mathfrak c$ has a property
that countable spaces lack. Many such entries are proved equivalent to the
failure of CH, and the unmatched ones are kept separate. Conditional
questions are often half-settled by making their hypothesis false. Such an
entry says nothing about its conclusion, so it is only ever listed as related.

## What to do next

1. Find translations for T, K, N and L, where the present hypotheses on the two sides are
   closest. For T we know that $\mathfrak c<2^{\mathfrak t}$ suffices and
   $\mathfrak c<2^{\mathfrak s}$ is necessary.
2. Fill the blanks of the table, after a literature check. Hp and F at the Cohen and random models are good
   places to begin.

`uv run python -m topology_by_example.universes check` compares the classification with the ledger.
`table` prints the table above, `count` gives the number 101, and `coverage` checks the
list of realised combinations. New ledger entries
make `check` report what has to be added.

## Combinations of all the properties

`uv run python -m topology_by_example.universes` treats the 27 properties together, by the method used for the sparse
studies of spaces. The [principles](universe-principles.yaml) which decide a property in some model
are variables beside the properties, every implication is a clause, and an exact model counter
projects the clauses on the properties. The manuscripts and their tables of values are in
[universe-principles](universe-principles/README.md), and the Lean theorems behind the implications
are listed in [universe-theorems.yaml](universe-theorems.yaml).

* `count` gives the number of combinations which the implications allow, and `--level lean` uses only
  those proved in Lean.
* `basis` projects the Lean rules onto the 27 properties and checks a
  [minimum clause basis](topological-models/basis.md). Use `--exact` or
  `--further` for either group alone. Use `--csv` for every minimal
  excluded combination and its supporting Lean theorems.
* `targets` ranks the possible further implications by the number of combinations they would exclude,
  leaving out those which a known model refutes. `undecided` lists the assignments to the thirteen
  exact properties for which a value of another property is unknown.
* `remaining` compares the allowed combinations with those realised by one Lean theorem and with the
  questions listed as open.
* `pairs` gives the [directed implications](topological-models/pairs.md) between the
  fourteen further properties. Use `pairs --csv` for a proof or a countermodel
  and its supporting rules for each settled question. Use `pairs --assume GCH`
  to restrict the table to [properties left variable by GCH](topological-models/conditional.md),
  adding `--signed` to see the four possible joint values of each pair.
  Use `pairs --conditions` for minimal additional hypotheses among the thirteen
  exact properties.
* `matrix` gives one row per exact profile and a column for each further property.
  Use `matrix --csv` for the full list of proof references, or add
  `--row realised_hechler_noTree` to inspect a particular profile.
  An implication applies throughout a profile. A witness to a sign
  requires one simultaneous model claim, closed under the implications.
  A dagger identifies a witness that starts with a supercompact cardinal.
  The report uses the inputs of the `universe-profiles`, `universe-interpretations`,
  `universe-rules` and `universe-joint`
  sections of `python -m topology_by_example.catalogue`.
* `unproved` lists the implications which do not follow from the named Lean theorems. A rule carries the
  label `lean` in the tables if it does follow from them. Two rules on principles are left,
  `PF => C2` and `C2, ~X, T => SU`. `definitions` lists the principles without
  a definition in Lean or a form for models of ZFC.

A combination counts as realised only if a single Lean theorem gives one model with the whole of it.
A question is listed as open only with a record of the attempts on both sides and the point at which
each stopped.

### The state of the calculation

The implications proved in Lean allow 47,360 combinations of the 27 properties. They leave 101
assignments to the thirteen exact properties, and each of these is realised by a model in Lean.

For each further property, a profile can force a sign, admit witnesses of both
signs, have a witness of one sign only, or have neither. The “Decided” column
counts only profiles that force a sign. Run
`uv run python -m topology_by_example.universes matrix --summary` to reproduce the table.

| Property | Both occur | Decided | One occurs | Neither |
|---|---:|---:|---:|---:|
| L | 15 | 64 | 6 | 16 |
| N | 52 | 26 | 17 | 6 |
| K | 13 | 82 | 2 | 4 |
| T | 5 | 86 | 4 | 6 |
| A | 46 (1†) | 23 | 26 | 6 |
| B | 28 | 0 | 49 (1†) | 24 |
| J | 29 | 66 | 2 | 4 |
| V | 16 | 34 | 17 | 34 |
| I | 0 | 68 | 7 | 26 |
| Hp | 43 | 22 | 24 | 12 |
| F | 58 | 35 | 6 | 2 |
| Mp | 10 | 26 | 65 | 0 |
| Al | 10 | 65 | 24 | 2 |
| Tr | 86 | 2 | 10 | 3 |
| Total | 411 (1†) | 599 | 259 (1†) | 145 |

The counts in parentheses (†) are included in their entries. In these cases every recorded witness to one sign assumes a supercompact cardinal.

The [full matrix](topological-models/matrix.md) gives all 1,414 answers, including the
gaps. For 108 pairs the profile implies the property and for 491 it implies its negation.
For 411 further pairs there are witnesses on both sides. In particular the
[Silver and Cohen iteration](../../lean/TopologyByExample/Forcing/TowerPoints/Result.lean)
gives J and Tr together with $\mathfrak t>\aleph_1$ and a Souslin tree.
The [free or bounded principle](topological-models/handoff.md#free-sets-with-a-small-bounding-number)
gives L in both random models with a small bounding number and no Souslin tree.
[Ranked splitting](topological-models/handoff.md#splitting-with-countably-supported-codes)
gives counterexamples to B in six more random extensions.
The [compact neighbourhood iterations](topological-models/handoff.md#keeping-a-tower-and-changing-the-tree)
give ¬A and ¬J together in both large tower number profiles without Martin's axiom.
A [Q-set iteration](topological-models/free-qset.md) gives L with an uncountable
$Q$-set and $\mathfrak s=\aleph_1<\mathfrak b=\mathfrak c=\aleph_2$.
A [moving list](topological-models/orbit.md) gives L and ¬A together with an
uncountable $Q$-set and $\mathfrak t=\aleph_1<\mathfrak s=\mathfrak b=\mathfrak c=\aleph_2$.
The [labelled tower models](topological-models/labelled-towers.md)
refute J at these cardinal values with or without a Souslin tree.
At the same values, a [permutation tower](topological-models/orbit.md#permuting-the-promises)
gives $¬Tr$ for either choice of the Souslin hypothesis.
[Four more towers](topological-models/handoff.md#permutation-towers-without-q-sets)
give $¬Tr$ without uncountable $Q$-sets or Souslin trees, three of them together
with $L$ and $2^{\aleph_1}>\mathfrak c$.
A [pruned forest](topological-models/handoff.md#small-splitting-and-large-bounding-in-the-power-gap)
gives $¬Tr$ in a fourth profile with that power inequality and no Souslin trees.
A [diagonal automorphism](topological-models/orbit.md#a-diagonal-automorphism)
gives $¬Tr$ with a small nonmeagre set, an uncountable $Q$-set and a Souslin tree.
A [forest with countable traces](topological-models/handoff.md#countable-traces-in-the-power-gap)
gives $¬Tr$ with a small nonmeagre set, no Souslin trees and $\mathfrak c=\aleph_2<2^{\aleph_1}$.
[Further forest iterations](topological-models/covered-forests.md) give the missing sign
of L in four profiles and of B in two, all with the same strict power inequality.
[Compact L-spaces with ladder uniformisation](topological-models/handoff.md#compact-l-spaces-with-ladder-uniformisation)
give $¬Hp$ and $¬L$ together in four profiles. Each already had a witness to $Hp$.
This gives **1,009 settled pairs without a large cardinal hypothesis**.
Assuming a supercompact cardinal gives A with a large tower number and a
Souslin tree, settling one more pair. With that assumption 259 pairs have a
witness on one side and 145 have neither.
The [common relation construction](topological-models/free-branches.md) gives
$K,L$ together with $2^{\aleph_1}>\mathfrak c$. Its two variants with
$\mathfrak b=\aleph_1$ give $L,¬K$ with the same strict power inequality
and either value of the splitting number at continuum $\aleph_2$.
The [fourth model](topological-models/free-branches.md#small-splitting-and-large-bounding)
keeps $L$ with $\mathfrak s=\aleph_1<\mathfrak b=\mathfrak c=\aleph_2<2^{\aleph_1}$
and refutes $A,B,N$ together. The [narrow variant](topological-models/free-branches.md#the-two-choices-of-bounding-number)
does the same with $\mathfrak b=\aleph_1$ as well.
The [model of Martin's axiom with compact points](topological-models/handoff.md#martins-axiom-and-compact-points)
gives A and the [Dow compactum model](topological-models/handoff.md#a-nonsequential-compactum-with-martins-axiom)
gives ¬A, both with Martin's axiom. The only remaining use of a
supercompact cardinal outside the 1,010 settled pairs is for B in the large
tower number profile with a Souslin tree.
Including drafts checked by a second reader brings the total to 1,012.

A combination of all 27 properties needs all its values in one model.
Twenty-four of the 47,360 allowed assignments are realised in this sense in Lean.
Among them is a [model of CH without Souslin trees](topological-models/handoff.md#ch-without-souslin-trees)
in which B fails.
The [minimum clause basis](topological-models/basis.md) describes the current
propositional constraints on these assignments.

Four questions, listed under `open` in [universe-principles.yaml](universe-principles.yaml),
have a record of longer attempts on both sides. The [audit of signed implications](universe-implications.md)
leaves 43 implications undecided by the Lean results, counting a contrapositive only once.
Of these, 37 remain undecided even with the drafts. The
[triple audit](universe-implications.md#which-triples-are-missing) leaves 809 signed triples
for which every pair has a witness but the triple is neither excluded nor witnessed, even on paper.

The [handoff](topological-models/handoff.md) describes the next constructions and
links to the relevant Lean modules.

This note was written by Claude (Anthropic's AI model) and updated by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
The new forest results were integrated by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
