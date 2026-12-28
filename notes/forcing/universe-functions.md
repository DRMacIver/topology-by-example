# Which properties of a universe might be Boolean functions of the others?

## A false prediction for $L$

The equation $L=M∧O∧Hp$ has a striking feature. For each of its eight input
tuples, a model gives the answer predicted by the equation. Yet **the
equation is false**. Two [random extensions of the same ground
model](../../lean/TopologyByExample/Forcing/GenericLSpace/RandomRows.lean)
give $M,O,Hp,¬L$, with either value of $X$. These are rows 9S and 9XS in
the [matrix](topological-models/matrix.md). For each of these exact
profiles, a [different ground model](topological-models/handoff.md#free-sets-with-a-small-bounding-number)
gives a random extension satisfying $M,O,Hp,L$. Thus both possible
outputs occur with exactly the same values of the thirteen exact
properties and of $Hp$.

In these models every crowded separable metrizable space of size at most
$\aleph_1$ is meagre in itself, Souslin's hypothesis holds and every
completely normal Corson compactum is hereditarily paracompact. There is
also a nonseparable perfectly normal compact Hausdorff space. The same
extension supplies both the compact L-space principle and the unpredictability
principle. The [first gives $¬L$](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/CompactLSpaceRule.lean)
and the [second gives $Hp$](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ConeRules.lean).
The [test](../../tests/test_universe_rows.py) checks all four signs in
each record separately.

We still have $L⇒M∧O$. The other direction worth testing is $L⇒Hp$.
A counterexample would have to give $M,O,¬Hp$ together with $L$.

## Two predictions refuted by the same CH model

Under CH a compact Hausdorff space of size at most the continuum is
sequentially compact (T), and every separable completely normal compact
Hausdorff space is countably tight (J). The
[ladder construction](../../lean/TopologyByExample/Forcing/LadderRows/CH.lean)
adds two further facts in the same model. Ladder uniformisation refutes F,
and Jensen's diamond refutes B. Consequently

$$
  J\ne B\lor F,\qquad B\ne A\lor(T\land\neg F).
$$

The first proposed equation had witnesses for its predictions at all four
inputs, including drafts. The ladder model gives the opposite output at
$¬B,¬F$. The [other complete CH witness](topological-models/handoff.md#two-complete-ch-witnesses)
has diamond for stationary systems. The two assignments agree on 25 of
the 27 properties and differ on both F and Hp.

## Three remaining candidates

In the [notation of the 27 properties](universe-properties.md), consider

$$
\begin{aligned}
 K &\stackrel{?}{=} Hu \land L \land N,\\
 K &\stackrel{?}{=} Hu \land N \land Hp,\\
 N &\stackrel{?}{=} C \lor A.
\end{aligned}
$$

Each record, including the drafts, has a completion satisfying all three.
Each prediction for $K$ on its own would leave **35,616** of the
[55,216 allowed assignments](universe-implications.md). Using both would leave
**30,520**. Adding the prediction for $N$ would leave **19,400** with either
formula for $K$ and **17,232** with both. These counts are conditional.
None of the three equations has been added to the rules.

**$K$.** The most tempting short version is $K=N ∧ Hp$. All four inputs have Lean witnesses. But it would imply $N ∧ Hp ⇒ Hu$, since $K ⇒ Hu$. Look at the
two [reviewed draft constructions in Theorem 4.2](universe-principles/perfect-normality-3.md)
named `gently-qset-narrow-notree` and `gently-qset-largesplitting-notree`.
Both give $L,N,¬Hu$, hence $M,O,¬K$. Either value of **$Hp$** there has a payoff.

| If the draft model has | This would refute |
|---|---|
| $Hp$ | $N ∧ Hp ⇒ K$, even $N ∧ Hp ⇒ Hu$ |
| $¬Hp$ | $L ⇒ Hp$ |

Adding the known necessary condition $Hu$ gives **$K=Hu ∧ N ∧ Hp$**.
Seven inputs have Lean witnesses. The only missing input is $¬Hu,N,Hp$,
where the answer $¬K$ is already forced. This version makes no prediction
about $Hp$ in the two draft models.

The two formulas for $K$ make identical predictions outside $Hu∧N$.
In that region $M$ holds, and either $L$ or $Hp$ implies $O$.
Indeed, if $Hp$ and $¬O$ hold then $E$ holds, so $Hu$ yields $WB$
(Borel guesses are missed), which together with $¬O$ contradicts $N$.
Thus the formulas agree precisely when $L$ and $Hp$ agree under
$Hu,N,O$. Both counterexamples to the earlier formula for $L$ have $¬Hu$.
A model of $Hu,L,N,¬C$ would be a useful place to determine $K$.

**$N$.** The known direction $C ⇒ N$ reduces the question, when
$\mathfrak t=\aleph_1$, to whether every perfectly normal countably compact
space is compact exactly when every countably tight compact Hausdorff space
is sequential. The [pointed family model](../../lean/TopologyByExample/Forcing/MergingFamilies/Models.lean)
with an uncountable $Q$-set and no Souslin trees gives $¬C,A,N$ together.
The [Dow compactum model](topological-models/handoff.md#a-nonsequential-compactum-with-martins-axiom)
gives $C,¬A,N$. Thus all four inputs for this equation have Lean witnesses.
For $C,A$ the [large tower model](topological-models/handoff.md#large-tower-number-without-martins-axiom)
and the [model of Martin's axiom](topological-models/handoff.md#martins-axiom-and-compact-points)
give witnesses for both values of $Co$ without large cardinal assumptions.
There are two distinct targets. Proving $A ⇒ N$ would remove 9,696 assignments.
Proving $N ∧ ¬C ⇒ A$ would remove a disjoint 15,928.

## The complete shortlist

Each row survives **individually** when we use every record, including
unreviewed drafts. Every input allowed by the rules has a joint witness
of the inputs and output. The last column counts the assignments the
equation alone would remove from 55,216. These counts overlap.

| Candidate | Inputs witnessed | Weakest evidence needed to cover them | Would remove |
|---|---:|---|---:|
| $I=BN$ | 2/2 | Lean | 19,372 |
| $K=N ∧ Hp$ | 4/4 | Lean | 22,094 |
| $K=L ∧ B$ | 4/4 | Lean | 21,924 |
| $N=C ∨ A$ | 4/4 | Lean | 25,624 |
| $K=Co ∨ (A ∧ L)$ | 6/6 | Lean | 20,944 |
| $K=Hu ∧ L ∧ N$ | 8/8 | Reviewed draft | 19,600 |
| $B=A ∨ (¬X ∧ T)$ | 6/6 | Lean | 21,236 |
| $B=N ∨ (¬X ∧ T)$ | 6/6 | Lean | 26,268 |
| $T=X ∨ (B ∧ ¬V)$ | 6/6 | Lean | 17,440 |
| $K=Hp ∧ (C ∨ A)$ | 8/8 | Unreviewed draft | 21,412 |
| $K=Hp ∧ (¬E ∨ A)$ | 8/8 | Unreviewed draft | 22,308 |
| $K=Co ∨ (A ∧ Hp)$ | 6/6 | Unreviewed draft | 21,412 |
| $N=B ∧ (¬E ∨ O)$ | 8/8 | Lean | 26,464 |
| $N=B ∧ (¬Hp ∨ O)$ | 8/8 | Lean | 26,966 |
| $N=B ∧ (¬F ∨ O)$ | 8/8 | Unreviewed draft | 26,966 |
| $K=O ∧ B ∧ Hp$ | 8/8 | Lean | 22,220 |
| $N=A ∨ (¬E ∧ T)$ | 8/8 | Lean | 26,264 |

Among just the fourteen further properties the complete list is $K=N ∧ Hp$ and
$K=L ∧ B$. The [tree quotient](topological-models/handoff.md#a-souslin-tree-after-adding-a-branch)
gives $B,Hp,¬O$, hence $¬K$, disproving $K=B ∧ Hp$. Its variant with
$O$ as a third factor survives. No four-input equation meets these
tests on the full list of 27. In particular, $T$ is not a function of $X,Hu,B,Al$.
Both `OCAZFC.exists_ctm_oca_ma_aleph1` and
`CompactPoints.exists_mathias_qSet_points` give $¬X,Hu,B,¬Al$ in one
model each. The former gives $T$ and the latter gives $¬T$.

I would discount $I=BN$. We already know $BN ⇒ I$, and every positive
example for $I$ comes with CH. This leaves the [same single gap](universe-implications.md#which-would-i-try-to-prove)
behind many apparent regularities. The three formulas for $K$ using both $A$ and $Hp$
need [`pfa-tree-then-tree-F`](universe-principles/joint-values-8.md).
This is the sole witness to $K$ at the inputs $¬C,A,Hp$, $E,A,Hp$ and
$¬Co,A,Hp$, respectively. For $K=Co ∨ (A ∧ L)$ the witness at $¬Co,A,L$
comes from the [thin set argument](topological-models/handoff.md#thin-sets-with-a-large-tower-number)
in the large tower number model with induced automorphisms.

### One more candidate

Allow a missing input when the rules already determine the output. Require
also that for each variable there are two *witnessed* inputs differing just
in that bit with different outputs. This adds just one equation.

* **$K=Hu ∧ O ∧ B$.** We know that $K ⇒ Hu ∧ O$.
  Under $Hu,O$, ask whether perfect normality of all hereditarily
  separable compact Hausdorff spaces is equivalent to sequential compactness
  of all completely normal compact Hausdorff spaces. Both answers for $B$
  have Lean witnesses there. The only missing input of eight is $¬Hu,¬O,B$.
  The equation would remove 19,684 assignments.

The [guided ladder models](topological-models/handoff.md#combining-prediction-with-ladder-uniformisation)
at $¬X$ have $J,¬BN,¬X,¬B,¬F$. They refute both $J=BN ∨ B ∨ F$ and
$J=X ∨ B ∨ F$. The [filling model](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallFilling.lean)
with large tower number has $¬I,Hp,¬F,¬Co$, refuting $Co=¬I ∧ Hp ∧ ¬F$.

One former candidate, $E=F ∨ (J ∧ ¬B)$, fails even as a functional
dependence. The [ladder models](topological-models/handoff.md#five-complete-assignments-without-souslin-trees)
give $B,J,¬F,E$. The model of `OCAZFC.exists_ctm_oca_ma_aleph1` gives
$B,J,¬F,¬E$.

The variant $K=Hu ∧ N ∧ Hp$ above fails this last test of witnessed variation
precisely because the two possible values of $Hu$ have yet to be seen at
$N,Hp$. This is the ambiguity between the short and long versions.

## Which guesses can coexist?

The [labelled crossing model](topological-models/handoff.md#b-without-j)
gives $K,L,N,T,B,¬J,¬X,¬V$. In particular $B$ holds while $J$ fails,
refuting the earlier guess $J=E ∨ B$.

Of the seventeen guesses in the table, at most **sixteen** fit together with
the Lean records. The unique group of sixteen omits $T=X ∨ (B ∧ ¬V)$.
Including the drafts gives **two** largest groups, each with twelve equations.
Both also omit $K=L ∧ B$, $N=C ∨ A$ and $N=A ∨ (¬E ∧ T)$.
One drops $K=Co ∨ (A ∧ L)$, the other $B=A ∨ (¬X ∧ T)$.
Counting equations rewards redundant guesses, so I would not select conjectures
simply by group size.

One unreviewed model deserves particular attention.
[`varying-CH-T`](universe-principles/normality-3.md) gives $Hp,¬F,¬L,¬C,E,¬N$.
It is the sole obstruction among the records to each of $Hp=L ∨ F$,
$F=E ∧ Hp$ and $F=¬C ∧ Hp$. All three have Lean witnesses at all four
inputs. The same draft also contradicts $F=¬N ∧ Hp$, as does
`pfa-tree-then-tree-F`.

## Search and reproduction

The search is part of the [universe calculations](../../src/topology_by_example/universes.py). Run it from the repository root.

```sh
uv run python -m topology_by_example.universes functions
uv run python -m topology_by_example.universes functions --level lean
uv run python -m topology_by_example.universes functions --max-arity 4
uv run python -m topology_by_example.universes functions --include-partial --csv
uv run python -m topology_by_example.universes functions --informative
uv run python -m topology_by_example.universes functions --joint lean
uv run python -m topology_by_example.universes functions --joint paper
```

The truth tables run in binary order from all false to all true with the
first argument most significant. A dash skips an impossible input. Negations
are free, since all Boolean functions are considered. Each input must change
the output somewhere when flipped on its own within the allowed domain.
This discards dummy arguments and counts functions that agree throughout
that domain only once for a fixed output and set of inputs.

For each input tuple, collect both output signs from the
[joint records](universe-theorems.yaml). Seeing both rules out the
equation. With neither, the partial search tries each output allowed by
the rules. Every record, including one with unknown inputs, must have some
completion obeying the proposed equation and the rules, keeping its known
auxiliary principles. When testing a group, require one completion per
record satisfying the whole group. Records contained in stronger records
can be dropped for this test. A possible completion never counts as a witness.
The CSV gives one witness at the earliest available level for each observed
input and counts the assignments with the opposite answer. Within each
level it prefers witnesses without a recorded large cardinal assumption.
A dagger in the text report identifies a witness with such an assumption.
The `large_cardinal` column in the CSV names it.

| Search | One input | Two | Three |
|---|---:|---:|---:|
| Lean only, all inputs witnessed | 2 | 12 | 11 |
| Through reviewed drafts, all inputs witnessed | 2 | 8 | 10 |
| All records, all inputs witnessed | 2 | 3 | 13 |
| All records, witnesses wherever both outputs are allowed (`--informative`) | 2 | 22 | 112 |
| All records, allowing guesses (`--include-partial`) | 2 | 23 | 529 |

These counts distinguish the two orientations of a unary equality. Coverage
can increase when a draft supplies a previously missing input. An equation
can also disappear when a draft supplies a counterexample.

For comparison, among the 55,216 assignments the only property determined
by all the others is $BN$. Its minimal sets of arguments, even without the
arity bound, give $BN=I ∧ D=I ∧ Pa=I ∧ ¬Me=I ∧ ¬M$ by $BN ⇒ I$ and
[`I_dichotomy`](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/SignedImplications.lean).
The [finite check](../../tests/test_universe_rows.py) finds assignments
differing in each single bit except $BN$, a pair differing exactly in
$BN,I$ and a pair differing exactly in $BN,D,Pa,Me,M$. This certifies
minimality for the recorded rules. These assignments need not be realisable.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
