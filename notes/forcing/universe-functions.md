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

## A test of the predictions for K

The [marked tree model](topological-models/handoff.md#k-and-l-without-hp)
has $Hu,C,L,N,K$ but fails both $Co$ and $Hp$. Thus it refutes all five
former candidates
$$
K=N\land Hp,\quad K=Hp\land(C\lor A),\quad K=Hp\land(\neg E\lor A),
\quad K=Co\lor(A\land Hp),\quad K=O\land B\land Hp.
$$
The extra factor $Hu$ in $K=Hu\land N\land Hp$ does not help.
In particular the model answers the question whether $L$ and $Hp$ have
to agree when $Hu,N,O$ hold.

In the [notation of the 27 properties](universe-properties.md), consider

$$
 K \stackrel{?}{=} Hu \land L \land N,\qquad
 N \stackrel{?}{=} C \lor A.
$$

Each record, including the drafts, has a completion satisfying both.
The first equation would leave **35,616** of the
[55,216 allowed assignments](universe-implications.md). Adding the
second would leave **19,400**. The counts are conditional.
Neither equation has been added to the rules.

**$K$.** The implication $K ⇒ Hu$ is known. Two of the remaining
questions are exactly $K ⇒ L$ and $K ⇒ N$. For the converse, seek a
model with $Hu,L,N$ in which some hereditarily separable compact
Hausdorff space fails to be perfectly normal.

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
| $K=L ∧ B$ | 4/4 | Lean | 21,924 |
| $N=C ∨ A$ | 4/4 | Lean | 25,624 |
| $K=Co ∨ (A ∧ L)$ | 6/6 | Lean | 20,944 |
| $K=Hu ∧ L ∧ N$ | 8/8 | Reviewed draft | 19,600 |
| $B=A ∨ (¬X ∧ T)$ | 6/6 | Lean | 21,236 |
| $B=N ∨ (¬X ∧ T)$ | 6/6 | Lean | 26,268 |
| $T=X ∨ (B ∧ ¬V)$ | 6/6 | Lean | 17,440 |
| $N=B ∧ (¬E ∨ O)$ | 8/8 | Lean | 26,464 |
| $N=B ∧ (¬Hp ∨ O)$ | 8/8 | Lean | 26,966 |
| $N=B ∧ (¬F ∨ O)$ | 8/8 | Unreviewed draft | 26,966 |
| $N=A ∨ (¬E ∧ T)$ | 8/8 | Lean | 26,264 |

Among the fourteen further properties only $K=L ∧ B$ remains on this list.
The [tree quotient](topological-models/handoff.md#a-souslin-tree-after-adding-a-branch)
gives $B,Hp,¬O$, hence $¬K$, disproving $K=B ∧ Hp$. No four-input equation meets these
tests on the full list of 27. In particular, $T$ is not a function of $X,Hu,B,Al$.
Both `OCAZFC.exists_ctm_oca_ma_aleph1` and
`CompactPoints.exists_mathias_qSet_points` give $¬X,Hu,B,¬Al$ in one
model each. The former gives $T$ and the latter gives $¬T$.

I would discount $I=BN$. We already know $BN ⇒ I$, and every positive
example for $I$ comes with CH. This leaves the [same single gap](universe-implications.md#which-would-i-try-to-prove)
behind many apparent regularities.
For $K=Co ∨ (A ∧ L)$ the witness at $¬Co,A,L$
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

## Which guesses can coexist?

The [labelled crossing model](topological-models/handoff.md#b-without-j)
gives $K,L,N,T,B,¬J,¬X,¬V$. In particular $B$ holds while $J$ fails,
refuting the earlier guess $J=E ∨ B$.

Of the twelve guesses in the table, at most **eleven** fit together with
the Lean records. The unique group of eleven omits $T=X ∨ (B ∧ ¬V)$.
Including the drafts gives **two** largest groups, each with seven equations.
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
| Lean only, all inputs witnessed | 2 | 11 | 10 |
| Through reviewed drafts, all inputs witnessed | 2 | 7 | 9 |
| All records, all inputs witnessed | 2 | 2 | 9 |
| All records, witnesses wherever both outputs are allowed (`--informative`) | 2 | 21 | 102 |
| All records, allowing guesses (`--include-partial`) | 2 | 22 | 490 |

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
