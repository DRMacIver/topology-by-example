# Arguments about the fourteen further properties of universes

Thirteen of the 27 [properties of universes](../universe-properties.md) are equivalent to statements about
cardinals, and all 101 combinations of their values are realised in Lean. This directory is about the other
fourteen: L, N, K, T, A, B, J, V, I, Hp, F, Mp, Al and Tr. It holds the arguments which decide their values in the
101 rows, together with the set-theoretic principles which are used for this. It also holds the attempts on the
questions which remain.

**These are drafts of ordinary mathematical arguments, not Lean results.** A manuscript may be older than the report
on it, and may contain later sections which have not been checked. What is proved in Lean is listed in
[`universe-theorems.yaml`](../universe-theorems.yaml) and [`universe-combinations.yaml`](../universe-combinations.yaml).
What is begun in Lean and not finished is described in [universe-unfinished.md](../universe-unfinished.md).

## How to read them

*Codes.* The letters for the properties are explained in [universe-properties.md](../universe-properties.md) and in
[`universe-properties.yaml`](../universe-properties.yaml), and the principles, such as FP or OCA, in
[`universe-principles.yaml`](../universe-principles.yaml). A sign ~ is a negation. The *cells* 1 to 12P are the
possible patterns of cardinal characteristics in [universe-combinations.md](../universe-combinations.md). A *row* is a
cell with T or S (there is a Souslin tree, or none) and with "power" ($2^{\aleph_1}>\mathfrak c$), "Q" (there is an
uncountable $Q$-set) or "plain" (neither). SH is Souslin's hypothesis. "Model 7b" and the like are the
[models of the library](../topological-extremes.md).

*Labels.*

| Label | Meaning |
|---|---|
| PROVED HERE | the proof stands in the note, and only its author has read it |
| CHECKED | a second reader has confirmed the proof |
| PUBLISHED (read) | a published theorem whose statement was read in the source |
| PUBLISHED (not read), MEMORY | a published theorem quoted from memory or from an abstract |
| LEAN, LIBRARY | a named Lean declaration whose statement was read |
| OUTLINE, SKETCH | an argument with steps left out |
| LEAD, GUESS, HEURISTIC | not a proof |

*What counts.* The [profile matrix](../topological-models/matrix.md) requires a Lean proof of each
combination. A model using a supercompact cardinal retains this hypothesis in its statement and
is marked † when it supplies a sign in the matrix. The informal tables also record constructions
from large cardinals. Their `large_cardinal` field gives the additional ground hypothesis.
An undecided combination is a candidate for the list of open problems only after several different attempts to
realise it and to refute it, with the places where they fail written down, and after a search of the literature.

*Tables.* The files `values-*.yaml` list the values which these arguments give, with their sources. The entry
`checked: true` says that a second reader has confirmed the proof. An entry stays when Lean proves the same values
later, since it leads to the argument and the manuscripts refer to it. A model which was found in Lean is listed only
in [`universe-theorems.yaml`](../universe-theorems.yaml). The tables are read by
`uv run python -m topology_by_example.universes`, whose options say which evidence is to be used.

*Unfinished Lean files.* Paths which begin with `Wip/` lead to files which are no longer in the library.
[Unfinished Lean work](../universe-unfinished.md) says what they prove, what is missing, and at which commit they are.
Other Lean paths in the manuscripts are those of the time of writing, and some files have since been renamed.

## The manuscripts

### F and Hp

- [F and Hp](normality.md); [report](normality-check-4.md)
- [F and Hp, part 2: Hp after a Souslin tree](normality-2.md); [report](normality-check-5.md)
- [F and Hp, part 3: Hp does not imply F](normality-3.md); reports [1](normality-check-6.md), [2](normality-check-8.md), [3](normality-check-9.md)
- [F and Hp, part 4: more rows with Hp and not F](normality-4.md); [report](normality-check-7.md)
- [F and Hp, part 5: finite antichains](normality-5.md)
- [Does F imply Hp?](f-implies-hp.md) The [full proof](../topological-models/first-countable.md) now gives F ⇒ Hp.

### L, N and K

- [Perfect normality in compact and countably compact spaces](perfect-normality.md); [report](perfect-normality-check-3.md)
- [Perfect normality, part 2: further models](perfect-normality-2.md); [report](perfect-normality-check-4.md)
- [Perfect normality, part 3](perfect-normality-3.md); [report](perfect-normality-check-5.md)
- [Perfect normality, part 4](perfect-normality-4.md); reports [1](perfect-normality-check-6.md), [2](perfect-normality-check-7.md)
- [Perfect normality, part 5](perfect-normality-5.md)
- [Perfect normality, part 6: L without a Souslin tree in the cells 8 (power), 10, 11, 11P](perfect-normality-6.md); [report](perfect-normality-check-8.md)
- [Perfect normality, parts 7 and 8: L in the cells 11 and 11P (d=aleph1<non(M))](perfect-normality-8.md)
- [Perfect normality, part 9: a universe with d = aleph1 < non(M), SH and not L](perfect-normality-9.md); [report](perfect-normality-check-12.md)
- [Perfect normality, part 9b: the rows of N and K without a value](perfect-normality-9b.md); [report](perfect-normality-check-9.md)
- [Perfect normality, part 10: N, large powers and Q-sets](perfect-normality-10.md); reports [1](perfect-normality-check-10.md), [2](perfect-normality-check-11.md)
- [Perfect normality, part 11: cell 6, and the rows with one value of N](perfect-normality-11.md); [report](perfect-normality-check-14.md)
- [Perfect normality, part 12: L in the six Souslin-free rows of cells 11 and 11P](perfect-normality-12.md); [report](perfect-normality-check-13.md)
- [Perfect normality, part 13: Q-sets, Souslin trees and N](perfect-normality-13.md); [report](perfect-normality-check-19.md)
- [Perfect normality, part 14: L in the other rows without a Souslin tree](perfect-normality-14.md); reports [1](perfect-normality-check-15.md), [2](perfect-normality-check-17.md), [3](perfect-normality-check-20.md), [4](perfect-normality-check-21.md), [5](perfect-normality-check-23.md)
- [Perfect normality, part 15: N with a Souslin tree and a Q-set in three rows](perfect-normality-15.md); [report](perfect-normality-check-18.md)
- [Perfect normality, part 16: L false with t > aleph1 and SH, and in cells 1 and 5 with a Q-set](perfect-normality-16.md); [report](perfect-normality-check-22.md)
- [Perfect normality, part 18: L false in cell 3, and in power rows without Souslin trees](perfect-normality-18.md); [report](perfect-normality-check-24.md)
- [Perfect normality, part 20: L true in the power rows of cells 1, 3, 5, 7 and in 3 plain](perfect-normality-20.md); [report](perfect-normality-check-25.md)
- [Perfect normality, part 21: N, Souslin trees, Q-sets and d = aleph1](perfect-normality-21.md)
- [Perfect normality, part 22: posets which keep the invariant of a compact L-space and kill Souslin trees](perfect-normality-22.md)
- [Perfect normality, part 24: N, a Souslin tree and Q-sets, with a Borel version of the guessing principle](perfect-normality-24.md); reports [1](perfect-normality-check-30.md), [2](perfect-normality-check-34.md)
- [Perfect normality, part 25: L fails in 1 and 5, power and plain, without Souslin trees](perfect-normality-25.md); [report](perfect-normality-check-33.md)
- [(PN) is kept by specialising an Aronszajn tree: a second proof](perfect-normality-pn-aronszajn.md)
- [Perfect normality, part 26: L fails in 4 Q S and 9 Q S, and in 4 plain S and 4 power S](perfect-normality-26.md); [report](perfect-normality-check-35.md)
- [What else does 2^aleph0 < 2^aleph1 exclude without a Souslin tree? (N, K, L)](weak-diamond-more.md); [report](perfect-normality-check-16.md)
- [Running an iteration of L over L[H]: what survives when 2^aleph1 becomes large](power-transfer.md)
- [Hereditary paracompactness and small nonmeagre sets](clopen-cones.md)

### T, A, J and V, with first results on B and I

- [Compactness and convergence: T, A, B, J, V, I](compact-convergence.md); reports [1](compact-convergence-check.md), [2](compact-convergence-check-2.md)
- [Compactness and convergence, part 2: V, J, T, A](compact-convergence-2.md); [report](compact-convergence-check-4.md)
- [J and T over the 101 rows](j-and-t.md); [report](j-and-t-check.md)
- [J and T, part 2](j-and-t-2.md)
- [Property A: compacta of countable tightness are sequential, in the rows with 2^aleph0 < 2^aleph1 and no Souslin tree](property-A.md); [report](property-A-check.md)
- [Property A in the power rows without a Souslin tree](property-A-power.md); [report](property-A-check-2.md)
- [Property A in the S rows with a Q-set, and what is left](property-A-Q.md); reports [1](property-A-check-3.md), [2](property-A-check-4.md)
- [Property V: every separable sequentially compact compactum has size at most c](property-V.md); [report](property-V-check.md)
- [Property V, part 2](property-V-2.md)
- [Property V, part 3: V does not refute Q-sets](property-V-3.md)
- [Property V, part 4: V in further rows with a Q-set](property-V-4.md)
- [Property V, part 5: V in cell 1 with a Q-set](property-V-5.md)

### B

- [Property B: every completely normal compact Hausdorff space is sequentially compact](property-B.md)
- [Property B, part 2](property-B-2.md); [report](property-B-check.md)
- [Property B, part 3: t > aleph1, the Laver models, and model 7b](property-B-3.md)
- [Property B, part 4: counterexamples](property-B-4.md); reports [1](property-B-check-5.md), [2](property-B-check-8.md), [3](property-B-check-11.md)
- [Property B, part 5: Dow's Efimov space over the ground model of 7b](property-B-5.md); [report](property-B-check-7.md)
- [Property B, part 6: further rows for Dow's Efimov space](property-B-6.md)
- [Property B, part 7: in which rows with s = aleph1 can fan guessing hold?](property-B-7.md); [report](property-B-check-12.md)
- [Property B, part 8: the rows with s = aleph1 which fan guessing cannot reach](property-B-8.md); [report](property-B-check-14.md)
- [Property B, part 9: Souslin-free rows with Q-sets, random reals at the end, and rows without Cohen reals](property-B-9.md); [report](property-B-check-17.md)
- [Property B, part 10: cells 5, 7 and 8 without Souslin trees, and cells 9, 6B, 11, 11P with a Q-set](property-B-10.md); [report](property-B-check-19.md)
- [Property B, part 12: cells 11, 11P, 9 and 6B with a Q-set](property-B-12.md); reports [1](property-B-check-25.md), [2](property-B-check-26.md), [3](property-B-check-30.md), [4](property-B-check-31.md), [5](property-B-check-33.md), [6](property-B-check-36.md)
- [Property B, part 13: a Souslin tree gives a countably tight compactum without G_delta points; CH and a Souslin tree refute SA](property-B-13.md); reports [1](property-B-check-29.md), [2](property-B-check-35.md)
- [A compact space from a system of nodes with refinements](efimov-space.md)
- [The space with one real at each node, for a finite-support iteration of length omega2 over CH](efimov-check-1.md)
- [Graded fullness: dense systems which stay full in the rows with a Q-set](graded-fullness.md)
- [Fan guessing gives a Souslin tree](fan-no-tree.md); reports [1](property-B-check-18.md), [2](property-B-check-21.md)
- [When B holds](property-B-proof-side.md); [report](property-B-check-2.md)
- [When B holds, part 2](property-B-proof-side-2.md); [report](property-B-check-3.md)
- [When B holds, part 3](property-B-proof-side-3.md); [report](property-B-check-4.md)
- [When B holds, part 4: rows with a Souslin tree](property-B-proof-side-4.md); [report](property-B-check-6.md)
- [When B holds, part 5: plain rows with a Souslin tree and s = aleph1 or b = aleph1](property-B-proof-side-5.md)
- [When B holds, part 6: 2^aleph0 < 2^aleph1 without Souslin trees](property-B-proof-side-6.md); reports [1](property-B-check-10.md), [2](property-B-check-16.md)
- [When B holds, part 7: J with b > aleph1 and with a Q-set](property-B-proof-side-7.md); [report](property-B-check-13.md)
- [When B holds, part 8: cells 3, 7 and 8 with a Q-set](property-B-proof-side-8.md); [report](property-B-check-15.md)
- [When B holds, part 9: E with FP in the plain rows with b > aleph1](property-B-proof-side-9.md)
- [When B holds, part 10: the S rows with a Q-set and without Cohen reals](property-B-proof-side-10.md); [report](property-B-check-20.md)
- [When B holds, part 11: cells 11P, 12P, 2B, 6B and 10 with a Q-set](property-B-proof-side-11.md); [report](property-B-check-22.md)
- [When B holds, part 12: rows with a Souslin tree](property-B-proof-side-12.md); reports [1](property-B-check-24.md), [2](property-B-check-27.md), [3](property-B-check-28.md)

### I

- [Property I with s > aleph1](property-I.md)
- [Property I, part 2: s = c](property-I-2.md); [report](property-I-check.md)
- [Property I, part 3: s = c, continued](property-I-3.md)
- [Property I, part 4: s = c = aleph2 and t > aleph1](property-I-4.md); [report](property-I-check-4.md)
- [Property I, part 5: s < c, and I without CH](property-I-5.md)
- [Property I, part 6: I without CH, and a ZFC construction from not CH](property-I-6.md)
- [Property I, part 7: power rows with s < c](property-I-7.md)
- [Property I, part 7b: refuting I from s = c = aleph2 with cov(M) = aleph1](property-I-7b.md); [report](property-I-check-7b.md)
- [Property I, part 7c: the statement (P) of property-I-7b.md, rows, and cell 4](property-I-7c.md); reports [1](property-I-check-7c.md), [2](property-I-check-7d.md)
- [Property I, part 8: a model without large cardinals](property-I-8.md); [report](property-I-check-8.md)
- [Property I, part 9: sealing with names for a Souslin tree](property-I-9.md); [report](property-I-check-9.md)
- [Property I, part 10: can I hold with s = c?](property-I-10.md); reports [1](property-I-check-11.md), [2](property-I-check-13.md), [3](property-I-check-15.md)
- [Property I, part 11: further rows with s > aleph1 in which I fails](property-I-11.md); reports [1](property-I-check-12.md), [2](property-I-check-14.md)
- [Property I, part 12: s = c > aleph1](property-I-12.md)
- [Martin's axiom at ℵ₁ and centred subsets of ccc posets](todorcevic-velickovic.md)

### Mp and Al

- [Mp, Al, the Miller principles and small hitting](menger-alpha.md)
- [Mp and Al, part 2: further rows](menger-alpha-2.md)
- [Mp and Al, part 3: MA* in further iterations](menger-alpha-3.md); [report](menger-alpha-check-4.md)
- [Mp and Al, part 4: a second value](menger-alpha-4.md)
- [Mp and Al, part 5: the remaining second values](menger-alpha-5.md)
- [Mp and Al, part 6: is u = s = aleph1 < non(M) = d = aleph2 consistent?](menger-alpha-6.md)
- [Mp and Al, part 7: Al in cell 6B with a Q-set](menger-alpha-7.md)
- [Mp and Al, part 8: Mp in the rows with one known value](menger-alpha-8.md); [report](menger-alpha-check-8.md)
- [Al in the rows of cell 6B with a Q-set](al-6B.md); [report](al-6B-check.md)

### Tr, and the principles

- [Tr, and the relations among the principles](axioms.md)
- [Tr and the open colouring principles](axioms-2.md); reports [1](axioms-check-3.md), [2](axioms-check-4.md), [3](axioms-check-6.md), [4](axioms-check-8.md), [5](axioms-check-10.md), [6](axioms-check-13.md)
- [Trivial automorphisms of P(N)/fin, part 3](axioms-3.md); [report](axioms-check-5.md)
- [Trivial automorphisms of P(N)/fin, part 4: the random model](axioms-4.md); [report](axioms-check-7.md)
- [Tr with d = aleph1, and NSV towers in the Laver models](axioms-5.md); [report](axioms-check-9.md)
- [Tr fails: four methods](axioms-6.md); reports [1](axioms-check-11.md), [2](axioms-check-12.md), [3](axioms-check-14.md), [4](axioms-check-18.md)
- [Tr fails where Hechler forcing meets the towers (cell 5)](axioms-7.md); [report](axioms-check-15.md)
- [Tr in cells 2B and 6B](axioms-8.md); [report](axioms-check-16.md)
- [Tr in cells 11 and 11P with a Q-set](axioms-9.md); reports [1](axioms-check-17.md), [2](axioms-check-19.md)
- [Cell 6 without a Q-set](axioms-10.md)
- [Tr in cell 4 and in the rows with a Q-set](axioms-11.md); [report](axioms-check-22.md)
- [Tr after many random reals (cell 6)](axioms-12.md); [report](axioms-check-23.md)
- [Tr with non(M) = aleph1](axioms-13.md)
- [Tr in cell 10, and in cell 6B with a Q-set](axioms-14.md); reports [1](axioms-check-27.md), [2](axioms-check-28.md), [3](axioms-check-29.md)

### Several properties in one model

- [Undecided implications between the 27 properties](open-implications.md)
- [Joint values of Tr, A, B, N, K, L, J, V, T: six models](joint-values-1.md); reports [1](joint-values-check-1.md), [2](joint-values-check-3.md), [3](joint-values-check-4.md), [4](joint-values-check-5.md)
- [Joint values of Mp, Al and V with the other properties](joint-values-2.md)
- [Joint values: K => B, A => B, L => ~Mp](joint-values-3.md)
- [Joint values: Tr with not J, and B with not J](joint-values-4.md)
- [Joint values: is N consistent with ~B?](joint-values-5.md)
- [Joint values: F together with Tr, N, K, A](joint-values-8.md)
- [Joint values: L with Borel's conjecture; L => ~Mp and Al => J](joint-values-9.md)
- [Witnesses for signed triples involving sequential compactness](signed-triples.md)

### Plans for Lean

- [Lean plan for A (countably tight compacta are sequential)](a-lean-plan.md)
- [Lean plan: the joint poset for all far relations of a stage](joint-far-lean-plan.md)
- [Lean plan: B with a Souslin tree and h > aleph1](property-B-lean-plan.md); [report](property-B-check-9.md)
- [Lean plan: B fails in the S rows of cells 5, 7 and 8](ml-b-lean-plan.md)
- [Lean plan: K](k-lean-plan.md); [report](axioms-check-21.md)
- [Lean plan: L fails without a Souslin tree (cells 11, 11P; power S, plain S, Q S)](l-fails-lean-plan.md)
- [Lean plan: N with a Q-set and a Souslin tree (cells 9 and 4)](n-souslin-lean-plan.md)
- [Lean plan: I false with s = b = c = aleph2 and cov(M) = aleph1](i-fails-lean-plan.md)
- [Lean plan: I false with b = aleph1, s = cov(M) = c = aleph2, a Q-set and a Souslin tree](i-goodness-lean-plan.md); [report](property-I-check-10.md)
- [Lean plan: Tr in the T rows of cell 6](tr-cell6-lean-plan.md); [report](axioms-check-25.md)
- [Lean plan: trivial automorphisms in cell 6B with an uncountable Q-set (rows T and S)](tr-cell6BQ-lean-plan.md)
- [Lean plan: trivial automorphisms in cell 10 with nearly fair measures (MS)](tr-cell10-lean-plan.md)

### Working notes for unfinished constructions

- [N with a Q-set and a Souslin tree by filter-Laver forcing](notebooks/filter-laver.md)
- [J with a Q-set by one-sided label trees](notebooks/step-rows.md)
- [B fails in cell 12: the fan criterion](notebooks/fan-criterion.md)
- [L in cell 6: free or bounded sets after random reals](notebooks/hereditary-random.md)
- [Tr in the rows with a large power](notebooks/trivial-power.md) and [in cell 9 with a Q-set](notebooks/trivial-miller-q.md)
- [The forcing axiom for the proper posets which keep a Souslin tree](notebooks/pfa-tree.md)

These notes were written by Claude (Anthropic's AI model) and updated by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
