# Which properties of a universe might be Boolean functions of the others?

I would investigate these three conjectures together, in the
[notation of the 27 properties](universe-properties.md).

$$
\begin{aligned}
 L &\stackrel{?}{=} M \land O \land Hp,\\
 K &\stackrel{?}{=} Hu \land L \land N,\\
 N &\stackrel{?}{=} C \lor A.
\end{aligned}
$$

Every permitted input to each equation has been seen together with its predicted
output. All three can hold simultaneously as far as the recorded models and rules
can tell. The first two would take the [55,216 allowed assignments](universe-implications.md)
down to **22,232**, and all three to **12,512**. These are conditional counts.
None of the conjectures has been added to the rules.

## Why these three?

**$L$.** We already have $L ⇒ M ∧ O$. Thus, assuming every small crowded
separable metrizable space is meagre in itself and Souslin's hypothesis,
the question is whether these are equivalent.

* Every perfectly normal compact Hausdorff space is separable.
* Every completely normal Corson compactum is hereditarily paracompact.

All eight input tuples have Lean witnesses. Only the last two rows, with $M,O$
both true, ask anything beyond the current rules. Each direction of the proposed
equivalence there would remove 11,592 assignments. The three records with
$M,O,¬Hp$ all come from the [covered nodes construction](universe-implications.md#hereditary-paracompactness-of-completely-normal-corson-compacta).
All 26 records giving $M,O,Hp,L$ also give $Hu$. So I would especially want
to test the prediction with $¬Hu$.

**$K$.** The most tempting short version is $K=N ∧ Hp$. All four inputs
have Lean witnesses, with at least 15 records apiece, including both mixed
cases. But it would imply $N ∧ Hp ⇒ Hu$, since $K ⇒ Hu$. Look at the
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

**Assuming the proposed formula for $L$, this last formula for $K$ is equivalent
to $K=Hu ∧ L ∧ N$.** Indeed $Hu ∧ N ∧ Hp ⇒ O$ follows from the
[Lean rules](universe-theorems.yaml). Otherwise $Hp$ and $¬O$ give $E$,
then $E$ and $Hu$ give $WB$ (Borel guesses are missed), and $WB$ with $¬O$
contradicts $N$. Since $Hu ⇒ M$, the proposed formula gives $L$. Conversely
$L$ would imply $Hp$. This also explains why the version with $L$ deserves
a separate test. All eight inputs are witnessed including reviewed drafts,
and the formula is compatible individually with every other equation in the
table below. The positive examples all have $C$. A model of $Hu,L,N,¬C$
would be a particularly useful place to determine $K$.

**$N$.** The known direction $C ⇒ N$ reduces the question, when
$\mathfrak t=\aleph_1$, to whether every perfectly normal countably compact
space is compact exactly when every countably tight compact Hausdorff space
is sequential. I put this third because the crucial $¬C,A,N$ witnesses
are informal. They include the [Miller and Laver arguments](universe-principles/joint-values-2.md).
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
| $K=B ∧ Hp$ | 4/4 | Lean | 23,362 |
| $K=L ∧ B$ | 4/4 | Reviewed draft | 21,924 |
| $N=C ∨ A$ | 4/4 | Reviewed draft | 25,624 |
| $J=E ∨ B$ | 4/4 | Reviewed draft | 11,232 |
| $J=B ∨ F$ | 4/4 | Reviewed draft | 16,234 |
| $L=M ∧ O ∧ Hp$ | 8/8 | Lean | 23,184 |
| $K=Hu ∧ L ∧ N$ | 8/8 | Reviewed draft | 19,600 |
| $B=A ∨ (¬X ∧ T)$ | 6/6 | Reviewed draft | 21,236 |
| $T=X ∨ (B ∧ ¬V)$ | 6/6 | Reviewed draft | 17,440 |
| $K=Hp ∧ (C ∨ A)$ | 8/8 | Unreviewed draft | 21,412 |
| $K=Co ∨ (A ∧ Hp)$ | 6/6 | Unreviewed draft | 21,412 |
| $N=B ∧ (¬E ∨ O)$ | 8/8 | Unreviewed draft | 26,464 |

Among just the fourteen further properties the complete list is $K=N ∧ Hp$,
$K=B ∧ Hp$, $K=L ∧ B$ and $J=B ∨ F$. There are no four-input candidates
with this coverage on the full list of 27.

I would discount $I=BN$. We already know $BN ⇒ I$, and every positive
example for $I$ comes with CH. This leaves the [same single gap](universe-implications.md#which-would-i-try-to-prove)
behind many apparent regularities. The two formulas for $K$ using $A$ also
share a vulnerability. The sole record for their positive case with $¬C,A,Hp$
is [`pfa-tree-then-tree-F`](universe-principles/joint-values-8.md).

### Three more worth distinguishing

Allow a missing input when the rules already determine the output. Require
also that for each variable there are two *witnessed* inputs differing just
in that bit with different outputs. This adds exactly three equations.

* **$K=Hu ∧ O ∧ B$.** This is the most interesting of the three. $K ⇒ Hu ∧ O$
  is known. Under $Hu,O$, ask whether perfect normality of all hereditarily
  separable compact Hausdorff spaces is equivalent to sequential compactness
  of all completely normal compact Hausdorff spaces. Both answers for $B$
  have Lean witnesses there. The only missing input of eight is $¬Hu,¬O,B$.
  The equation would remove 19,684 assignments.
* $B=A ∨ (T ∧ ¬F)$ would remove 21,236. Both missing inputs have $A,F$,
  which already imply $B$ via $J$.
* $Co=¬I ∧ Hp ∧ ¬F$ would remove 11,802. I would give this little weight.
  The distinction involving $I$ depends on an unreviewed CH construction.

The variant $K=Hu ∧ N ∧ Hp$ above fails this last test of witnessed variation
precisely because the two possible values of $Hu$ have yet to be seen at
$N,Hp$. This is the ambiguity between the short and long versions.

## Which guesses can coexist?

**Model 6 separates two families.** It has $K,L,N,T,¬J,¬X,¬V$ by the
[model analysis](universe-implications.md#which-would-i-try-to-prove). If $B$
holds, both proposed formulas for $J$ fail. If $¬B$ holds, five equations
in the complete shortlist fail, namely both formulas for $K$ using $B$,
the formula for $N$ using $B$, and the displayed formulas for $B$ and $T$.
I would try to decide $B$ here before pursuing the two $J$ formulas.
The stronger one, $J=B ∨ F$, implies $J=E ∨ B$ since $F ⇒ E ⇒ J$.

Keeping the same fourteen guesses, at most **eleven** fit together even with
just the Lean records. The unique group of eleven omits both $J$ equations
and the $T$ equation. Including all the drafts, the maximum falls to **eight**.
All three groups of eight share $I=BN$, $N=C ∨ A$, $K=N ∧ Hp$, and the
three ternary formulas for $K$. The remaining two places are taken by both
$J$ formulas, both binary $K$ formulas using $B$, or the $B$ and $T$ formulas.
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
input and counts the assignments with the opposite answer.

| Search | One input | Two | Three |
|---|---:|---:|---:|
| Lean only, all inputs witnessed | 10 | 26 | 6 |
| Through reviewed drafts, all inputs witnessed | 2 | 10 | 4 |
| All records, all inputs witnessed | 2 | 6 | 7 |
| All records, witnesses wherever both outputs are allowed (`--informative`) | 2 | 25 | 115 |
| All records, allowing guesses (`--include-partial`) | 2 | 27 | 960 |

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
