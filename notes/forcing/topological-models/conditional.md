# Implications under additional hypotheses

There are genuine strengthenings. For example, assume $\mathfrak b=\aleph_1$.
If every compact Hausdorff space of size at most $\mathfrak c$ is
sequentially compact, then every separable completely normal compact
Hausdorff space is countably tight. This is $T ⇒ J$. It has a
[countermodel without the extra hypothesis](pairs.md#the-implication-table).

**CH and GCH give exactly the same answers for these pairs.** Nine properties
have fixed values. Among the remaining five, precisely $A ⇒ B$ and $F ⇒ Hp$
hold. The latter holds in ZFC. Whether $A ⇒ B$ needs an additional
hypothesis is unresolved here.

## GCH and CH

CH alone gives $T,J,I$ and rules out $L,K,V,Mp,Al,Tr$. For instance
$2^{\aleph_1}>\mathfrak c$ precludes uncountable $Q$-sets, giving $J$.
Now assume $A$ and take a sequence in a completely normal compact Hausdorff
space. The closure of its range is separable, completely normal and compact,
hence countably tight by $J$. By $A$ it is sequential, so compactness gives
a convergent subsequence. This proves $B$. The other implication,
[$F ⇒ Hp$](first-countable.md), holds in ZFC.

The five remaining statements concern compactness of perfectly normal
countably compact spaces ($N$), sequentiality of countably tight compacta
($A$), sequential compactness of completely normal compacta ($B$),
hereditary paracompactness of completely normal Corson compacta ($Hp$)
and $\aleph_1$-collectionwise Hausdorffness of normal first-countable
$T_1$ spaces ($F$). See the [definitions](../universe-properties.md#fourteen-properties-without-a-known-translation).

Assuming GCH, the rules fix ~L, ~K, T, J, ~V, I, ~Mp, ~Al, ~Tr.
A ⇒ B now follows and is undecided without the assumptions.

The rules imply 2 of the 20 implications. Countermodels refute 18, leaving 0 undecided.

Read from row to column. Y means implied, a number identifies a countermodel and ? means undecided. The diagonal is omitted.

| ⇒ | N | A | B | Hp | F |
|---|:---:|:---:|:---:|:---:|:---:|
| N | — | 5 | 5 | 2 | 2 |
| A | 6 | — | Y | 2 | 2 |
| B | 4 | 4 | — | 2 | 2 |
| Hp | 1 | 1 | 1 | — | 3 |
| F | 1 | 1 | 1 | Y | — |

Each string uses the column order above. A question mark leaves that property unspecified.

| No. | Signs | Countermodel |
|---:|---|---|
| 1 | `---++` | `TopologyByExample.Forcing.RandomTrees.IdealChains.exists_gch_ranked (realised_continuumHypothesis_souslinHypothesis)` |
| 2 | `+++--` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_ladder_points` |
| 3 | `---+-` | `TopologyByExample.Forcing.VariableLadders.exists_gch_unpredictable` |
| 4 | `--+??` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_normal_dense` |
| 5 | `+--??` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_pointFamiliesFreeIn_capturingIn` |
| 6 | `-++??` | `TopologyByExample.Forcing.UniverseProfile.exists_gch_points_noncompact` |

Both implications follow under CH. Six models of GCH supply the
eighteen counterexamples. Since they also satisfy CH, strengthening
CH to GCH adds no implication between these properties.

In fact the first two models already give opposite values of all five
properties. The [second model](../../../lean/TopologyByExample/Forcing/LadderChains/Result.lean)
combines three point principles with ladder uniformisation. The point
family principle gives $N$. The two free sequence principles give $A$,
and $J$ gives $B$ in conjunction with $A$. Uniformisation gives
$¬Hp$ and $¬F$. Thus one construction accounts for six counterexamples
in the table. The [terminal path construction](terminal-paths.md)
adds the counterexamples to $A ⇒ N$ and $B ⇒ N$. The fifth model gives
$N$ with $¬A,¬B$.

The combined construction assigns different stages of a single
countable support iteration to the three tasks. At designated limits
handle point families. At other limits start two successive stages
for a far relation. Use double successors to uniformise ladder
colourings. [Tagging the names](../../../lean/TopologyByExample/Forcing/LadderChains/Book.lean)
ensures each request occurs arbitrarily late at the right kind of stage.
For the [fusion argument](../../../lean/TopologyByExample/Forcing/LadderChains/Fusion.lean)
use heights outside the stationary set carrying the ladder system.

The distinction between CH and GCH matters in the proofs.
The [point and compactness iterations](../../../lean/TopologyByExample/Forcing/NoNewReals/GCH.lean)
preserve GCH by their size and chain condition, together with the fact that
they add no countable sets of ground elements. For ladder uniformisation
one can instead [restore GCH](../../../lean/TopologyByExample/Forcing/PowerCollapse/GCH.lean)
after the iteration. Set forcing over a model of GCH leaves GCH true above
some cardinal. Collapse a sufficiently high successor to $ℵ₂$ without
adding sequences of length $ω₁$. This keeps CH, the ladder uniformisation
and the required tree information.

### N without A or B under GCH

The [capturing construction](capturing.md) preserves a compactum while
adding free sets for point families. These free sets imply $N$. The compactum
is infinite, completely normal and hereditarily separable, with no nontrivial
convergent sequence. This refutes $B$, hence also $A$ under CH. The same
space directly refutes $A$ since it has countable tightness.

### B without A under GCH

The [fourth model](../../../lean/TopologyByExample/Forcing/Tracked/OnePoint/Result.lean)
shows that the implication from $A$ to $B$ is strict under GCH.
The extension has a countably compact dense system, which gives
$¬A$ and $¬N$. It also satisfies a free sequence principle for
splitting relations admitting a particular thinning ($ST$).

Here is why thinning is relevant. Suppose $s$ is a sequence without
a convergent subsequence in a completely normal compact Hausdorff
space. Work in the closure of its range. Call two sets of indices
*far* if their images have disjoint closures. Every infinite set of
indices contains two infinite subsets which are far.

Take a list of points in this compactum and attach a label below
$\omega_1$ to each. Let $\mathcal B$ be a family of sets of labels
such that some member catches infinitely many terms of any sequence
of labels. Starting from any infinite set $q$ of indices, one can
[thin to an infinite subset](../../../lean/TopologyByExample/Forcing/Tracked/Selections/Thinning.lean)
$r$ with one of two outcomes.

* The closure of $s[r]$ misses the closure of the list.
* For some $b\in\mathcal B$, every set of indices whose image closure
  misses the closure of the points labelled in $b$ meets $r$ only
  finitely often.

Indeed, if the two original closures have finite intersection, thin
away from each of those finitely many points. Otherwise use
[hereditary normality](../../../lean/TopologyByExample/Forcing/Tracked/Selections/Shrinking.lean)
to select a sequence of distinct points from the list with all its
cluster points in the intersection. Restrict to infinitely many
labels caught by a single $b$. To see that the new cluster set is
infinite, use the same shrinking lemma to select distinct terms of $s$
with all their cluster points in this set. If the set were finite,
thinning away from its points would contradict compactness. Apply
the selection argument again, this time choosing from $s[q]$.
The resulting indices give the second outcome.

The [iteration](../../../lean/TopologyByExample/Forcing/Tracked/Selections/Result.lean)
uses the compact clopen neighbourhoods in a one-point compactification
to supply the family of labels. In preparing a free sequence it uses
the two outcomes to keep a section from lying entirely in the
remainder. This restriction lets it preserve the dense system.
In the extension $ST$ supplies a free sequence of pairs for the
far relation of $s$. But $J$ gives countable tightness in the closure
of the range, which [rules out this free sequence](../../../lean/TopologyByExample/Forcing/Tracked/Selections/Bridge.lean).
Thus $B$ holds.

### Hp without F under GCH

The [third model](../../../lean/TopologyByExample/Forcing/VariableLadders/Result.lean)
shows that $F ⇒ Hp$ is strict even with GCH and diamond. The construction
uses a ladder system with natural numbers attached to its edges. Every
partition of the tips into two classes admits neighbourhoods separating
the classes. No choice of neighbourhoods separates all the tips from
one another. This gives a normal first-countable $T_1$ space witnessing
$¬F$.

Why does the same model satisfy $Hp$? In the forcing, each partition is
handled at its own coordinate. For each fixed relation in the
[unpredictability principle](../../../lean/TopologyByExample/Forcing/VariableLadders/Unpredictable.lean),
a fresh coordinate supplies a set that the corresponding sequence of
existential tests fails to predict. This gives $Hp$. The [proof with weighted ladders](weighted-ladders.md)
explains how these uses of the coordinates coexist with diamond, which
gives $¬N,¬A,¬B$. Thus all five signs hold in a single model.

## Conjunctions of the thirteen exact properties

Here are all the minimal additional hypotheses of this form that give
an implication while leaving both its endpoints undecided by the rules.
Each alternative in the middle column works on its own. See the
[translations](../universe-properties.md#thirteen-properties-with-exact-translations)
for the codes. A tilde denotes negation.

| Implication | Each alternative suffices | Without assumptions |
|---|---|---|
| A ⇒ B | `BN` or `C` or `Co` or `E` or `X` | undetermined |
| Hp ⇒ J | `~M` or `~O` | refuted |
| I ⇒ J | `D` or `~M` or `~Me` or `Pa` | undetermined |
| I ⇒ T | `D` or `~M` or `~Me` or `Pa` | undetermined |
| T ⇒ J | `D` or `~Hu` or `~M` or `~Me` or `Pa` | refuted |

Each of the twenty alternatives has a model of the hypothesis with
the premise true. Eighteen also have a model of it with the conclusion
false. For the other two, $C$ and $Co$ in the first line, we do not
know whether $B$ already follows from the hypothesis alone. The
[unconditional table](pairs.md#the-implication-table) supplies the
countermodels for the two strict strengthenings.

* For $T ⇒ J$, either $\mathfrak b=\aleph_1$ or $\mathfrak s=\aleph_1$
  suffices. In either case $T$ forces $2^{\aleph_1}>\mathfrak c$, which gives $J$.
* For $Hp ⇒ J$, assume there is a Souslin tree, or a nonmeagre set of
  reals of size $\aleph_1$. Under either assumption an uncountable $Q$-set
  would give a completely normal Corson compactum failing hereditary
  paracompactness. Thus $Hp$ gives $E$, hence $J$.
* Assuming $\mathfrak s=\aleph_1$, failure of CH contradicts $I$.
  Hence $I$ gives CH, and with it both $J$ and $T$.
  Each of $¬M,¬Me,Pa$ implies $\mathfrak s=\aleph_1$.
* For $A ⇒ B$ it suffices to have $J$, as above. Each of CH,
  $2^{\aleph_1}>\mathfrak c$ and the absence of uncountable $Q$-sets
  gives $J$. The other two cases use the subsequence argument below.

The scope of the calculation is the [checked rules](../universe-theorems.yaml).
Suppose a conjunction $H$ of signed exact properties leaves $P$ and $Q$
unfixed, and gives $P ⇒ Q$. A minimal exclusion contained in
$H ∧ P ∧ ¬Q$ must use both $P$ and $¬Q$. Conversely each such exclusion
gives a sufficient condition minimal under deletion. Filtering the
[225 prime implicates](basis.md) this way gives exactly the table above.
No conjunction of two or more exact literals is needed.

## Large tower number

**$C ∧ A ⇒ B$.** Assume $\mathfrak t>\aleph_1$. This gives
$\mathfrak p>\aleph_1$. In fact we can replace $A$ by sequential
compactness of all countably tight compact Hausdorff spaces.

Take a sequence $d$ in a completely normal compact Hausdorff space
and work in $K=\overline{\operatorname{ran} d}$. The countably tight
case follows by hypothesis. Otherwise, as in the
[argument about Moscow spaces](pairs.md#restrictions-on-a-counterexample-to-a--b),
there is a free sequence $(x_\xi)_{\xi<\omega_1}$ in $K$ converging
to a point $p$. For each $\xi$, choose a closed neighbourhood $N_\xi$
of $p$ missing the closure of $\{x_\eta:\eta<\xi\}$. This is possible
because $p$ belongs to the closure of every tail.

Put $F=\bigcap_\xi N_\xi$. The closure of the free sequence meets $F$
only at $p$. Indeed, any other point has a neighbourhood missing a
tail, so if in the closure it must be in the closure of an initial
segment. Thus the range of the free sequence and $F\setminus\{p\}$
are separated sets. Complete normality gives an open neighbourhood $U$
of the range with $\overline U\cap F=\{p\}$. We can remove $p$ from
$U$ since it is outside the range.

Every finite intersection of the $N_\xi$ contains a neighbourhood
of $p$. Its interior meets $U$ in a nonempty open set with $p$ in
its closure. Hence infinitely many terms of $d$ lie in that intersection
and in $U$. As $\mathfrak p>\aleph_1$, some infinite set of indices
is almost contained in each $\{n:d_n\in U\cap N_\xi\}$. The resulting
subsequence can have no cluster point outside $\overline U\cap F$.
Compactness gives convergence to $p$.

The [subsequence argument](../../../lean/TopologyByExample/Theorems/FreeSubsequence.lean)
applies even when $J$ fails, as it can under
[Martin's axiom](handoff.md#b-without-j). Thus $A ⇒ B$ also holds
under $Co$, which implies $C$.

## Separability and countable spread

**$K ∧ L ∧ X ⇒ B$.** Assume $2^{\aleph_1}>\mathfrak c$. Take a sequence
in a completely normal compact Hausdorff space. The closure of its
range is separable and completely normal, so it has countable spread
by [Jones's inequality](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/PrincipleRules.lean).
Indeed, an uncountable discrete subspace would give at least
$2^{\aleph_1}$ different open traces on a countable dense set.
By $L$ the closure is hereditarily separable, as shown below.
Then $K$ makes it perfectly normal and hence first countable.
Compactness now gives a convergent subsequence. The
[formal argument](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/CountableSpreadRules.lean)
works whenever separable completely normal compact Hausdorff spaces
have countable spread.

In fact, [$L$ is equivalent](../../../lean/TopologyByExample/Theorems/CountableSpread/Perfect.lean)
to hereditary separability of every compact Hausdorff space of
countable spread. One direction follows because a perfectly normal
compact Hausdorff space is hereditarily Lindelöf and so has countable
spread. For the converse assume $L$ and suppose such a space of
countable spread has a nonseparable subspace. In that subspace
choose $x_\alpha$ for $\alpha<\omega_1$, each outside the closure of
its predecessors. Take a continuous function $f_\alpha$ with value
one at $x_\alpha$ and zero on the predecessors.

Map the [closure of the sequence](../../../lean/TopologyByExample/Theorems/CountableSpread/Image.lean)
into $\mathbb R^{\omega_1}$ by these functions. A compact Hausdorff
space of countable spread has countable tightness. Hence every
point in the closure is already in the closure of a countable initial
segment. Its image therefore has [bounded support](../../../lean/TopologyByExample/Theorems/CountableSpread/Support.lean).
The image is nonseparable since countably many points use only a
bounded set of coordinates while each coordinate takes the value one.

The image is the union of an increasing chain of $\omega_1$ closed
metrizable subspaces, obtained by bounding the support. A right-separated
sequence of length $\omega_1$ could meet each subspace only countably
often. [Thin the sequence](../../../lean/TopologyByExample/Theorems/CountableSpread/ClosedChain.lean)
so that each new term lies outside a closed member of the chain
containing all previous terms. This gives an uncountable discrete
subspace, which lifts to one in the original space. Consequently the
image is hereditarily Lindelöf and thus perfectly normal by compactness
and the Hausdorff property. This contradicts $L$.

A [joint model](free-branches.md) satisfies $K,L,X$ simultaneously.
The [random extension](handoff.md#free-sets-with-a-small-bounding-number)
with $2^{\aleph_1}>\mathfrak c$ gives $L,X,¬B$, so the hypothesis
$K$ cannot be dropped. Whether $K$ alone implies $B$ remains open
in this calculation.

## Other examples

Here are four more strict strengthenings. In each case there are models
of the assumption with the premise true, others with the conclusion false,
and countermodels to the implication without the assumption.

* Under $\mathfrak t=\mathfrak c$ ($TC$), each of $L,K,Tr$ implies $N$.
  Each premise rules out CH. Consequently $\mathfrak t>\aleph_1$,
  which gives $N$. For $K$, the [countermodel](higher-paths.md)
  has $\mathfrak t=\aleph_1<\mathfrak c=\aleph_2$.
* Under [the small hitting subfamily principle](../../../lean/TopologyByExample/Theorems/HittingPrinciples.lean)
  ($HS$), $K ⇒ Al$. Indeed $K$ gives $\mathfrak b>\aleph_1$.
  Together with $HS$ this gives $Al$.

Under $\mathfrak t=\mathfrak c$ we also get $F ⇒ I$ because $F$
under this assumption forces CH. This implication has an unconditional countermodel,
but we lack a witness to $¬I$ under $\mathfrak t=\mathfrak c$.
The assumption might already give $I$.

## Reproduction

Run these commands at the repository root.

```sh
uv run python -m topology_by_example.universes pairs --assume GCH
uv run python -m topology_by_example.universes pairs --assume 'X, L'
uv run python -m topology_by_example.universes pairs --assume CH --csv
uv run python -m topology_by_example.universes pairs --assume '~Hu,~O'
uv run python -m topology_by_example.universes pairs --assume TC
uv run python -m topology_by_example.universes pairs --assume HS
uv run python -m topology_by_example.universes pairs --conditions --csv
```

For a countermodel one theorem must witness all of the assumptions, the
premise and the negated conclusion, directly or by the indicated rules.
For an implication the rules are applied to the assumptions and premise.
An undecided entry allows a Boolean assignment satisfying the rules but
lacks a simultaneous witness. The CSV gives the unconditional status for
comparison. The last command lists each minimal alternative separately,
with its proof references.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
