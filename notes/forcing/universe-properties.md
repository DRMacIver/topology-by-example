# Topological properties of a universe

22 December 2026

The aim is to treat models of ZFC as we treat spaces. Choose topological
statements that ZFC does not decide, regard each as a property a universe may
have, and ask which combinations occur. This note does the first step, choosing the
properties. It starts from the ledger as it stands on the branch of
[topological extremes](topological-extremes.md), whose ten statements are all kept
in some form.

I recommend **27 properties**, in two groups.

* **Thirteen have exact set-theoretic translations.** For these the first of
  the two planned steps is finished, and the question of which combinations
  occur is already one of pure set theory. The implications I know allow
  **101 of the 8192** assignments. The 28 library models and the two extra
  models of the earlier note realise at most 22 of them.
* **Fourteen are known to hold in some universe and fail in another**, with no
  exact translation yet. Here the reduction is the next job.

## How the ledger was sorted

I took every entry with a certified consistency result on at least one side and
no decision in ZFC, together with entries merged into one of these by a proved
equivalence. There are 957. Of these 162 have both sides, 754 have one, and 41
have only the equivalence. The
[classification](universe-properties.yaml) puts each in exactly one of 60 classes
and records whether it is equivalent to the class statement, to its negation, or
only related. *Related* makes no logical claim.

| | Classes | Entries |
|---|---:|---:|
| Exact properties | 13 | 110 |
| Properties with both sides | 14 | 275 |
| Extended list | 6 | 61 |
| Reserve, one side missing | 18 | 247 |
| Set aside | 9 | 264 |

I also went through the theorem pages that assume an axiom. Several of the best
candidates have no ledger entry in the right form and come from there.

Three tests governed the choice. A property should be a theorem one would like to
have, stated without cardinals where possible. It should not be known to be
equivalent to another. And the list should cover genuinely different mechanisms,
including cardinal arithmetic, small covers, trees, sequences in compacta and separation.

## Thirteen properties with exact translations

*Small* means of size at most $\aleph_1$.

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

**What is proved where.** The equivalences for BN, D, C, R, M and E are in Lean
([5000](../../data/open-problems/solutions/TBE-OP-5000.yaml),
[the ten statements](../../lean/TopologyByExample/Theorems/TopologicalAlternatives.lean),
[C](../../content/theorems/small-normal-compactness.md),
[E](../../content/theorems/small-normal-extent.md)).
For Hu and Me both directions are in Lean as
[separate theorems](../../lean/TopologyByExample/Theorems/CohenAndRandomTopology.lean),
using an unbounded or dominating family of size $\aleph_1$ as the bad space.
For O, use the [Souslin line](../../content/spaces/suslin-line/index.md) in one
direction and the classical passage from a nonseparable ccc order to a Souslin tree
in the other. The rest need a word.

*Co.* The [equivalence with a precaliber statement](../../data/open-problems/solutions/TBE-OP-7198.yaml)
is in Lean. It says that every ccc poset of size at most $\aleph_1$ has precaliber
$\aleph_1$. That this gives $\mathrm{MA}(\aleph_1)$ is a published theorem of
Todorčević and Veličković, which is not in the library.

*X.* The library's [translation](../../data/open-problems/solutions/TBE-OP-5007.yaml)
concerns extremally disconnected compacta of weight at most $\mathfrak c$. A
compact Hausdorff space has weight at most $\mathfrak c$ exactly when it embeds in
a separable compact Hausdorff space. Indeed it then embeds in $[0,1]^{\mathfrak c}$,
which is separable, and a separable regular space has weight at most $\mathfrak c$
since its regular open sets are determined by their traces on a countable dense set.

*Pa.* [One direction](../../content/theorems/interval-partition-cofinite-uncountable-implies-nonconstant-path.md)
is in Lean. For the other, take a nonconstant path into $\omega_1$ with the
cofinite topology. Its nonempty fibres are closed, disjoint and at least two in number.
By [Sierpiński's theorem](../../content/theorems/sierpinski-theorem.md) there are
uncountably many, so exactly $\aleph_1$.

*Z.* [Borel's conjecture gives Z](../../content/theorems/borel-conjecture-rothberger-images.md)
in Lean. Conversely suppose Z holds and some uncountable set of reals has strong measure zero.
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

The [next note](universe-combinations.md) gives models for all 101
assignments, with Lean proofs for 93 and
[informal forcing constructions](eight-models/README.md), not verified by Lean, for eight.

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
| Hp | Every completely normal Corson compactum is hereditarily paracompact. | $\diamondsuit$ for stationary systems | An uncountable $Q$-set together with either [a Souslin tree](../../lean/TopologyByExample/OpenProblems/Resolved/CorsonSouslinQ/Answers.lean) or [a nonmeagre set of size $\aleph_1$](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/MeagreConesRule.lean) | 4813 |
| F | Every normal first countable $T_1$ space is $\aleph_1$-collectionwise Hausdorff. | $\diamondsuit$ for stationary systems | $\sigma$-centred axiom without CH | 3688 |
| Mp | The product of two Menger subspaces of $\mathbb R$ is Menger. | the Miller principles | CH | 0145 |
| Al | Every $\alpha_2$ space is $\alpha_1$. | the Laver principles | [$\mathfrak t=\mathfrak b$](../../lean/TopologyByExample/Theorems/TowerAlpha.lean) | 11573 |
| Tr | Every autohomeomorphism of $\beta\mathbb N\setminus\mathbb N$ comes from a bijection between cofinite subsets of $\mathbb N$. | OCA | CH | pages |

The positive sides of A and B currently use a supercompact cardinal. Full OCA needs no large
cardinal: [one model built from ZFC](../../lean/TopologyByExample/Forcing/OCAZFC/Model.lean), called
Model 8a here, satisfies OCA, $\mathrm{MA}(\aleph_1)$ and $\mathfrak c=2^{\aleph_1}=\aleph_2$. So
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
* The failure of Me implies the failure of Mp. Indeed Mp fails whenever
  $\mathfrak d\le\mathfrak r$, and in particular if $\mathfrak d=\aleph_1$,
  $\mathfrak b=\mathfrak d$ or $\operatorname{cov}(\mathcal M)=\mathfrak c$, by results of
  Szewczak and Tsaban ([Products of Menger spaces](https://arxiv.org/abs/1603.03361)) and of
  Szewczak, Tsaban and Zdomskyy ([Finite powers and products of Menger
  sets](https://arxiv.org/abs/1903.03170)). I have used the statements but have not checked the proofs.
* F implies E, since a $Q$-set gives a normal separable
  [branch space](../../content/theorems/small-normal-extent.md) with an uncountable
  closed discrete set.

The earlier note also states that K implies O, through a compact S-space built from a Souslin
tree. I did not find a source for the compact version, so it is not used here. This leaves K
blank in some models with a Souslin tree.

Without D, only I has an exact reformulation in the library, and it is still about spaces. It says that
if a compact Hausdorff space without nontrivial convergent sequences has a closed subspace
mapping onto $2^{\omega_1}$, then it has one mapping onto $2^{\mathfrak c}$.

## The table so far

An asterisk marks a value that uses an ordinary argument or a published result,
including those of the earlier note. Other values come from certified hypotheses
through implications proved in Lean. They are statements about what the hypotheses
imply, not Lean proofs of a sentence inside the model. A blank is unknown here.

| Model | BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa | L | N | K | T | A | B | J | V | I | Hp | F | Mp | Al | Tr |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| 1 | ✓ | ✓ | ✓ | – | – | – | – | – | ✓ | – | – | – | ✓ | – | – | – | ✓ | – | – | ✓ | – | ✓ | ✓ | ✓ | – | – | – |
| 2 | – | – | ✓ | – | – | ✓ | ✓ | – | ✓\* | – | –\* | – | –\* | – |  | – | – |  |  | ✓\* | ✓ | – |  |  | –\* | – |  |
| 3 | – | – | ✓ | – | – | ✓ | ✓ | – | ✓\* | – | –\* | – | –\* | – |  | – | – |  |  | ✓\* |  | – |  |  |  | – |  |
| 4 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  |  |  | – |  |  | – | –\* |  |  |
| 5a | ✓ | ✓ | ✓ | – | – | – | – | – | ✓ | – | – | – | ✓ | – | – | – | ✓ | – | – | ✓ | – | ✓ |  |  | – | – | – |
| 5b | – | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | – | –\* | – | –\* | – |  | – | ✓ |  |  | ✓ | – | – |  |  | –\* | – |  |
| 6 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  |  | – | – |  |  | – | –\* |  |  |
| 6b | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | –\* | – | – | – | ✓ |  | ✓ |  |  | – | – |  | – | – | –\* |  |  |
| 7a | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | –\* | – | – | – | ✓ |  | ✓ |  |  |  | – |  | – | – | –\* |  |  |
| 7b | – | ✓ | – | – | ✓ | ✓ | ✓\* | ✓ | ✓ | –\* | –\* | – | –\* | – |  |  | ✓ |  |  | ✓ | – |  |  |  | –\* |  |  |
| 8 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  |  | ✓\* | – |  |  | – | –\* |  |  |
| 8a | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ |  |  | ✓ | – |  |  | – | –\* |  | ✓ |
| 9 | – | – | ✓ | – | – | – | – | ✓ | ✓\* | – | –\* | – | ✓\* | – |  | – | – |  |  | ✓\* |  | – |  |  | –\* | – |  |
| 9a | – | ✓ | ✓ | – | – | – | – | ✓ | ✓ | – | –\* | – | ✓\* | – |  | – | ✓ |  |  | ✓ | – | – |  |  | –\* | – |  |
| 9b | – | – | ✓ | – | – | ✓ | – | ✓ | ✓\* | – | –\* | – | –\* | – |  | – | – |  |  | ✓\* |  | – |  |  |  | – |  |
| 9c | – | ✓ | ✓ | – | – | ✓ | – | ✓ | ✓ | – | –\* | – | –\* | – |  | – | ✓ |  |  | ✓ | – | – |  |  |  | – |  |
| 9d | – | – | ✓ | – | ✓ | ✓ | – | ✓ | ✓\* | –\* | –\* | – | –\* | – |  |  | – |  |  | ✓\* |  | – |  |  | –\* |  |  |
| 9e | – | ✓ | ✓ | – | ✓ | ✓ | – | ✓ | ✓ | –\* | –\* | – | –\* | – |  |  | ✓ |  |  | ✓ | – | – |  |  | –\* |  |  |
| 10 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | –\* | ✓ | ✓ | ✓ | –\* |  |  |  |  |  |  | –\* |  |  |  |
| 11 | – | – | ✓\* | – | ✓ | ✓ | – | ✓ | ✓\* | ✓ | –\* | – | –\* | – |  |  | –\* |  |  | ✓\* |  | –\* |  |  | –\* | ✓ |  |
| 11a | – | ✓ | ✓\* | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | –\* | – | –\* | – |  |  | ✓ |  |  | ✓ | – | –\* |  |  | –\* | ✓ |  |
| 12 | – | – | – | ✓ | ✓ | ✓ | ✓ | ✓ | – | – | ✓ | ✓ | – | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – |  |  | – | –\* |  | ✓ |
| 13 | – | – | ✓\* | – | – | ✓ | – | –\* | ✓\* | – | –\* | – | –\* | – |  | – | –\* |  |  | ✓\* |  | –\* |  |  | ✓ | – |  |
| 13a | – | ✓ | ✓\* | – | – | ✓ | – | –\* | ✓ | – | –\* | – | –\* | – |  | – | ✓ |  |  | ✓ | – | –\* |  |  | ✓ | – |  |
| A | – | – | ✓ | – | – | ✓ | ✓ | ✓ | ✓\* | – | –\* | – | –\* | – |  | – | – |  |  | ✓\* |  | – |  |  | –\* | – |  |
| A1 | – | ✓ | ✓ | – | – | ✓ | ✓ | ✓ | ✓ | – | –\* | – | –\* | – |  | – | ✓ |  |  | ✓ | – | – |  |  | –\* | – |  |
| B | – | – | ✓ | – | – | – | – | – | ✓\* | – | –\* | – | ✓\* | – | –\* | – | – |  |  | ✓\* |  | – |  |  | –\* | – |  |
| B1 | – | ✓ | ✓ | – | – | – | – | – | ✓ | – | –\* | – | ✓\* | – |  | – | ✓ |  |  | ✓ | – | – |  |  | –\* | – |  |

Every blank is something this note does not settle, and some may be answered in the literature.
The columns A, B, V, Hp, F, Al and Tr are nearly empty because each has been tested only at two
poles. The values of F without a star use the uncountable $Q$-set construction inside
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

1. Formalise the [eight constructions](eight-models/README.md) for
   cells 2 and 6 of the [table of 101 patterns](universe-combinations.md).
2. Find translations for T, K, N and L, where the present hypotheses on the two sides are
   closest. For T we know that $\mathfrak c<2^{\mathfrak t}$ suffices and
   $\mathfrak c<2^{\mathfrak s}$ is necessary.
3. Fill the blank columns at the existing models. Al and Tr at the Cohen, random and Sacks
   models are good places to begin, after a literature check.
4. Formalise the ordinary arguments used here. These are the converses for Z and Pa,
   the equivalence of closed partitions of $[0,1]$ and of Cantor space, and the theorem of Todorčević
   and Veličković.

`uv run tools/universe_properties.py check` compares the classification with the ledger.
With `table` and `count` it reproduces the table and the number 101, and `coverage` checks the
list of realised combinations. New ledger entries
will make `check` report what has to be added.

## Combinations of all the properties

`uv run tools/universe_rows.py` treats the 27 properties together, by the method used for the sparse
studies of spaces. The [principles](universe-principles.yaml) which decide a property in some model
are variables beside the properties, every implication is a clause, and an exact model counter
projects the clauses on the properties. The manuscripts and their tables of values are in
[universe-principles](universe-principles/README.md), and the Lean theorems behind the implications
are listed in [universe-theorems.yaml](universe-theorems.yaml).

* `count` gives the number of combinations which the implications allow, and `--level lean` uses only
  those proved in Lean.
* `targets` ranks the possible further implications by the number of combinations they would exclude,
  leaving out those which a known model refutes. `undecided` lists the assignments to the thirteen
  exact properties for which a value of another property is unknown.
* `remaining` compares the allowed combinations with those realised by one Lean theorem and with the
  questions listed as open.
* `unproved` lists the implications which have no Lean proof, and `definitions` the principles without
  a definition in Lean or a form for models of ZFC.

A combination counts as realised only if a single Lean theorem gives one model with the whole of it.
A question is listed as open only with a record of the attempts on both sides and the point at which
each stopped.

### The state of the calculation

The implications proved in Lean allow 55216 combinations of the 27 properties. They leave 101
assignments to the thirteen exact properties; 93 of these are realised by models in Lean, and the
other eight have only [constructions on paper](eight-models/README.md).

The table counts, for each of the other fourteen properties, the 101 assignments by what is proved in
Lean: both values occur; only one value is possible; one value occurs and the other is not settled;
neither is settled.

| Property | Both occur | Decided | One occurs | Neither |
|---|---:|---:|---:|---:|
| L | 3 | 64 | 4 | 30 |
| N | 37 | 26 | 27 | 11 |
| K | 1 | 82 | 12 | 6 |
| T | 2 | 86 | 7 | 6 |
| A | 7 | 23 | 55 | 16 |
| B | 0 | 0 | 49 | 52 |
| J | 15 | 66 | 16 | 4 |
| V | 15 | 34 | 15 | 37 |
| I | 0 | 68 | 6 | 27 |
| Hp | 8 | 22 | 50 | 21 |
| F | 1 | 35 | 54 | 11 |
| Mp | 10 | 26 | 57 | 8 |
| Al | 10 | 65 | 18 | 8 |
| Tr | 38 | 2 | 47 | 14 |

So 746 of the 1414 pairs of an assignment and a property are settled in Lean. Including the draft
proofs which a second reader has confirmed brings the total to 963. A combination of all 27 properties
needs all its values in one model. Only 5 of the 55216 are realised in this sense in Lean.

Four questions, listed under `open` in [universe-principles.yaml](universe-principles.yaml), have a record of longer attempts on
both sides. The [audit of signed implications](universe-implications.md) lists the 104 implications
still undecided by the Lean results, counting a contrapositive only once. Of these, 47 remain
undecided even with the drafts. These gaps include questions on which little work has been done.
The [triple audit](universe-implications.md#which-triples-are-missing) leaves 939 signed triples
for which every pair has a witness but the triple is neither excluded nor witnessed, even on paper.

Unfinished Lean work is described in [a separate note](universe-unfinished.md).

This note was written by Claude (Anthropic's AI model) and updated by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
