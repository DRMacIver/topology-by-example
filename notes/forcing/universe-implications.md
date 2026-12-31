# Signed implications between properties of a universe

Which implications hold between two of the [27 properties](universe-properties.md) or their negations, and which
exclusions of three? This note counts what the recorded [theorems](universe-theorems.yaml),
[rules and values](universe-principles.yaml) decide, and discusses the questions which are left.

The [directed table](topological-models/pairs.md) treats all 182 implications
between distinct members of the fourteen further properties, with both
letters positive. It gives a countermodel or the proof for each settled case.

The [search for Boolean equations](universe-functions.md) tests whether these
properties might be functions of up to three others and identifies models
where the candidate equations make conflicting predictions.

**Among the fourteen further properties, the only one-premise implications obtained from
the rules are $F ⇒ J$, [$F ⇒ Hp$](topological-models/first-countable.md) and
$Al ⇒ ¬Mp$, and their contrapositives.** Thus $¬J ⇒ ¬F$, $¬Hp ⇒ ¬F$ and
$Mp ⇒ ¬Al$. The first goes through $E$, one of the thirteen properties with exact
translations. Looking only at rules mentioning the fourteen would miss it.

For distinct properties, $P ⇒ Q$ and $¬Q ⇒ ¬P$ ask about the same conjunction
$P ∧ ¬Q$. Count it once, allowing either sign of each letter. Each unordered pair
of letters gives four questions. Both signs of every single letter are witnessed.

| Scope | Implied | Lean countermodel | Only informal countermodels | Still undecided | Total |
|---|---:|---:|---:|---:|---:|
| Two of the thirteen exact properties | 46 | 266 | 0 | 0 | 312 |
| One of each | 36 | 669 | 3 | 20 | 728 |
| Two of the fourteen further properties | 3 | 341 | 3 | 17 | 364 |
| All pairs | 85 | 1,276 | 6 | 37 | 1,404 |

There are **43 gaps using only the Lean results**, of which 6 have proposed
countermodels. The counts concern the recorded mathematics. A gap carries no claim
about the literature, independence or whether the question has been seriously studied.

## A short list generating all 85 implications

Each conclusion in a row follows separately. Close this list under transitivity and
contraposition. This gives exactly the 85 clauses obtained by projecting all the
rules, including rules with more than one premise. A tilde denotes negation.

| Premise | Conclusions |
|---|---|
| BN | X, D, Pa, ~M, I, ~Tr |
| X | E, T, ~V |
| ~D | Me, M |
| C | ~D, Hu, R, ~E, N, ~Al |
| Hu | Me, M |
| R | Me, ~Z |
| Z | Hu |
| Co | C, L, K, Hp |
| Pa | ~Me |
| K | Hu, O |
| L | M, O |
| F | E, Hp |
| E | J |
| Mp | Me |
| Al | Hu, ~Mp |

There are 85 exclusions of three signed properties for which no pair is already
excluded. In 24 of these every pair is witnessed using Lean. The drafts add no
further such cases. Four exclusions concern only the fourteen further properties.
Two give $A ∧ J ⇒ B$ and $A ∧ F ⇒ B$. The second follows from the first.
We cannot yet say that $J$ is necessary in the first, since $A ⇒ B$ is undecided.
The other two give $T ∧ V ⇒ ¬Al$ and $T ∧ V ⇒ ¬Mp$.

Further examples are $X ∧ A ⇒ O$, $X ∧ N ⇒ O$, $T ∧ D ⇒ X$ and
$T ∧ V ⇒ Hu ∧ Me ∧ M ∧ ¬D$. For the last one, $V$ rules out $X$, and each of
$D$ and $¬Hu$ would force $X$ in the presence of $T$.

## Which triples are missing?

There are $8\binom{27}{3}=23,400$ signed triples on distinct letters. A
model of $P,Q,¬R$ refutes all three ways of writing that exclusion as an
implication, including $P ∧ Q ⇒ R$. In the other direction, three models of
the pairs need not give a model of the triple.

| First evidence | Triples |
|---|---:|
| Excluded by a pair | 3,592 |
| Excluded with every pair allowed | 85 |
| Witnessed in Lean | 17,412 |
| Ordinary model arguments | 0 |
| Drafts checked by a second reader | 101 |
| Drafts awaiting a second reading | 82 |
| Unwitnessed, with at least one unwitnessed pair | 1,315 |
| Unwitnessed, with every pair witnessed | 813 |

The last line is where to look for questions specific to triples. In 690
of these cases all three pairs have Lean witnesses. Restricting the 813
to the fourteen further properties leaves 291. Many triples are witnessed by the
[node constructions](universe-principles/clopen-cones.md) and the models for
[signed triples](universe-principles/signed-triples.md).

**Joint proofs in Lean.** Under GCH the [point iteration with free bits](topological-models/conditional.md#joint-values-under-gch)
gives $N,A,B,Hp$ together. In particular all three of $N,A,B$ are
compatible with $I$ and $Hp$ simultaneously.
The [compact neighbourhood iterations](topological-models/handoff.md#keeping-a-tower-and-changing-the-tree)
give $¬A,¬J$ at $\mathfrak t>\aleph_1$ with Martin's axiom, with a
Souslin tree, and with neither.
For $\mathfrak t=\aleph_1$, the [labelled tower](topological-models/labelled-towers.md)
with free sets gives $L,¬J$. This supplies the triple $¬C,L,¬J$.
The [permutation tower](topological-models/orbit.md#permuting-the-promises)
with free sets gives $¬C,L,¬Tr$. With a
[strict power inequality](topological-models/handoff.md#permutation-towers-without-q-sets),
other permutation towers give $X,L,¬Tr$ together with $J$, $¬K$ or $¬I$.
A [common relation](topological-models/free-branches.md)
gives $K,L,X$ in one model. The [small bounding number variants](topological-models/free-branches.md#keeping-a-small-bounding-number)
give $¬K,L,X$ with $A,B,J,N$ and either value of $D$. A
[finite support variant](topological-models/free-branches.md#small-splitting-and-large-bounding)
gives $L,¬A,¬B,¬N$ with $X,D$ and $\mathfrak b=\operatorname{cov}(\mathcal M)=\aleph_2$.
In particular it witnesses both $R,L,¬B$ and $R,L,¬N$.
The [two chain constructions](topological-models/handoff.md#point-families-under-ch)
give $N,I$ and $A,B,I$ respectively. The [terminal path model](topological-models/terminal-paths.md)
gives $A,¬N$ together with $B,I,O$ under CH. This also refutes $O ∧ B ⇒ N$.
[Completing the path space](topological-models/higher-paths.md) in a model
with a large bounding number gives $K,A,B,J,¬N$. The combined
[ladder and point model](topological-models/conditional.md) gives $N,A,B,¬Hp,¬F$
under GCH. The [thinning construction](topological-models/conditional.md#b-without-a-under-gch)
gives $B,¬A,¬N$ under GCH. The
[weighted ladders](topological-models/conditional.md#hp-without-f-under-gch)
give $Hp,¬F$ under GCH together with $¬N,¬A,¬B$. This includes the
triples $¬L,Hp,¬F$ and $E,Hp,¬F$. In the
[Miller iteration with ladder uniformisation](../../lean/TopologyByExample/Forcing/LadderPoints/Miller.lean),
the point and sequence principles give $N,A,B$ while the Miller principles give
$Mp$. Thus each of $N ⇒ ¬Mp$, $A ⇒ ¬Mp$ and $B ⇒ ¬Mp$ has a counterexample.
Interleaving Silver stages gives a second model in which just $Mp$ changes sign.

In [the two Hechler models with a $Q$-set](topological-models/handoff.md#weak-separation-in-5q),
weak separation gives $¬J$ and refined splitting gives $¬B$. Since
$F ⇒ E ⇒ J$, these are also witnesses for $¬J,¬B,¬F$.

In the
[iterations making a $Q$-set](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Columns.lean),
the same bookkeeping gives both splitting columns and inseparable steps.
Thus $V$ and $J$ hold together even with $¬E$, hence $¬F$. The version with
a Souslin tree also gives $¬Hp$. So the triples
$J,V,¬E$ and $J,V,¬F$ and $J,V,¬Hp$ occur.

Adding a Cohen real to [Model 10](#three-refutations-in-model-10) preserves
the splitting bound and the power bound. For the latter the countable
forcing has at most continuum many antichains, and a name for a subset of
$\omega_2$ uses $\aleph_2$ of them. The diagonal property survives and gives
$C$, while the Cohen real gives a Souslin tree. Hence $C,¬T$ occur together
with each of $¬Co,¬L,¬K,¬O,¬Hp$. This gives a second exact assignment with
both values of $T$ in Lean.

The [short Mathias iteration](universe-principles/signed-triples.md#5-failing-both-assertions-with-a-nontrivial-remainder-automorphism)
gives $¬T,¬V,¬Tr$ in Lean. It combines an old tree of almost decreasing
sets with a free ultrafilter generated by a tower.
The [iteration in blocks](universe-principles/signed-triples.md#4-failing-both-sequential-compactness-assertions-with-large-splitting-number)
keeps a taller tree while cofinally many Hechler reals bound the dominating
number. This gives $¬D,¬T,¬V$ together.

The [two Martin models](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallMartin.lean)
give $V$ with $¬D,C,Co,L,N,K$ and even $¬J$ in the model with an NSV tower.
The [restricted iteration](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallTree.lean)
over the intermediate ground of Model 6b gives $V$ together with $C,¬O,¬J$. For $V$ with
$\mathfrak t=\aleph_1<\mathfrak s$, force with a Souslin tree at the end
of a related iteration. The splitting tests come from the intermediate
model where pseudointersections of $\aleph_1$ sets are still available.
The [coherent tree](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/TallCoherent.lean)
gives $L,V,F$ together, using free or bounded sets for $L$ and separation for $F$.

## Hereditary paracompactness of completely normal Corson compacta

**$Hp ∧ ¬M ⇒ E$, hence $Hp ∧ ¬M ⇒ J$.** The
[simultaneous approximation argument](universe-principles/clopen-cones.md#2-simultaneous-approximation-gives-finite-selections)
proves in Lean that a nonmeagre set of size $\aleph_1$ gives Lindelöf
cones with finite selections. An uncountable $Q$-set would then refute $Hp$.
Both exclusions have Lean models of all three pairs.

**$F ⇒ Hp$.** The [finite prefix proof](topological-models/first-countable.md#large-bounding-number)
gives $F ∧ Hu ⇒ ¬UC$, and $¬UC ⇒ Hp$ applies. When $\mathfrak b=\aleph_1$,
[decomposing punctured compact neighbourhoods](topological-models/first-countable.md#splitting-a-puncture)
allows an unbounded scale to take the place of this prediction argument.
The two steps removed 5,460 and 1,792 assignments respectively, leaving
47,964. The [countable spread argument](topological-models/conditional.md#separability-and-countable-spread)
then removed 324 more, leaving 47,640. At [large tower number](topological-models/conditional.md#large-tower-number)
$A ⇒ B$ rules out another 280 assignments. This leaves **47,360**.

**The implications from $M ∧ O$, $Hu ∧ O$ and $¬D ∧ O$ to $Hp$ all
have the same Lean countermodel.** The
[iteration preserving a compact L-space](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Nodes.lean)
gives $C,O$, hence also $M,Hu,¬D,¬E$. Its compact L-space is
zero-dimensional. This is enough to supply Lindelöf cones, and $Hu$ gives
finite selections. The [deduction](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ClopenCones.lean)
from the covered nodes principle refutes even $C ∧ O ⇒ Hp$.

## How much can a triple remove?

A countermodel answers the triple question while leaving the assignment count
unchanged. Proving an exclusion removes exactly the number of assignments
in its CSV entry. The counts overlap, sometimes heavily.

| Candidate implication with all pairs witnessed | Assignments it would exclude |
|---|---:|
| $M ∧ ¬F ⇒ ¬Mp$ | 13,008 |
| $¬A ∧ Tr ⇒ F$ | 12,376 |
| $¬N ∧ B ⇒ F$ | 11,930 |
| $M ∧ B ⇒ ¬V$ | 10,726 |
| $¬C ∧ ¬E ⇒ ¬Hp$ | 10,304 |
| $B ∧ ¬I ⇒ ¬Hp$ | 10,304 |

The [capturing model](topological-models/capturing.md) refutes the earlier
candidate $¬C ∧ N ⇒ A$, which would now remove 13,516 assignments.

**Restrictions on any realisation.** Three more
[Lean implications](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/SignedImplications.lean)
constrain the cardinals of a witnessing model. Write $S2$ for
$\mathfrak s≤\aleph_2$, $P2$ for $2^{\aleph_2}=\mathfrak c$ and $C2$
for $\mathfrak c=\aleph_2$.

* $C ∧ V ⇒ P2$ follows from $2^{\mathfrak t}=\mathfrak c$ under $V$.
* $¬S2 ∧ V ⇒ P2$ uses the sequentially compact cube of weight $\aleph_2$.
* $S2 ∧ ¬BN ∧ I ⇒ C2$ uses the splitting construction at $\aleph_2$
  if the continuum is larger.

| Assumption | Allowed assignments to the 27 properties |
|---|---:|
| $S2$ | 37,442 |
| $¬P2$ | 43,820 |
| $S2 ∧ ¬P2$ | 37,202 |
| $C2$ | 23,534 |

Thus 9,918 assignments require $\mathfrak s>\aleph_2$, and 3,540 require
$P2$. Comparing the two sets of assignments gives 3,300 requiring both.
For example all 240 assignments with $C,T,V$ require both, since $S2,P2$
would contradict $T$. All 4,104 with $I,Al$ require large splitting number,
with a [much stronger bound](#which-would-i-try-to-prove) available there.
These are projections, so auxiliary principles are free to vary unless
explicitly assumed.

## The 37 gaps even allowing informal arguments

Each entry is a proposed conclusion for the premise in the first column. Read each
also in contrapositive form. For example, the entry $¬K$ in the $I$ row includes
$K ⇒ ¬I$. The last column counts how many of the proposals involve only the fourteen.

| Premise | Undecided conclusions | Among the fourteen |
|---|---|---:|
| I | BN, X, D, ~C, ~Hu, ~Me, ~R, ~M, E, ~Z, ~Co, Pa, ~L, ~K, T, J, ~V, ~Mp, ~Al, ~Tr | 8 |
| Mp | ~C, ~Hu, ~R, ~Z, ~Co, ~L, ~K, J, ~Tr | 4 |
| K | B | 1 |
| L | ~Al | 1 |
| A | B | 1 |
| Al | D | 0 |
| C | B | 0 |
| Co | B | 0 |
| T | ~V | 1 |
| V | ~Al | 1 |

## Which would I try to prove?

**My strongest candidate is $I ⇒ ¬Al$.** Here $I$ is Šapirovskiĭ's trilemma
and $Al$ is the implication from $α₂$ to $α₁$. The
[splitting bounds](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/SignedImplications.lean)
and the [countable subset argument](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/CountableSubsets.lean)
give restrictions on any counterexample. In particular,

$$
\aleph_\omega < \mathfrak s < \mathfrak b = \mathfrak d < \mathfrak c,
\qquad
\operatorname{cof}([\mathfrak s]^{\aleph_0},\subseteq) > \mathfrak s.
$$

Indeed $Al$ rules out both $\mathfrak b ≤ \mathfrak s$ and $\mathfrak b < \mathfrak d$
by the countable examples for the $α$ properties. Thus $\mathfrak s < \mathfrak c$.
The [splitting tower](../../lean/TopologyByExample/OpenProblems/Resolved/EfimovSplitting/FreeTower.lean)
would refute $I$ if there were a cofinal family of at most $\mathfrak s$ countable
subsets of $\mathfrak s$, in particular if $\mathfrak s < \aleph_\omega$.
Equality with $\aleph_\omega$ is impossible. A countable product of sequentially
compact Cantor cubes is sequentially compact, so a countable sum of cardinals
below $\mathfrak s$ stays below $\mathfrak s$.

The strict upper bound on $\mathfrak d$ comes from a stronger restriction.
For **some** $\kappa<\mathfrak b$ a family cofinal among the countable
subsets of $\kappa$ must have size **strictly above** $\mathfrak b$.
There are at most $\mathfrak c$ countable subsets, so this implies
$\mathfrak b<\mathfrak c$.

To see the restriction, first assume just $Al$, and take any set $X$
of cardinality less than $\mathfrak b$. In any list of $\mathfrak b$
countable subsets of $X$, one countable set contains $\mathfrak b$
entries. Here is the [matrix argument](../../lean/TopologyByExample/Theorems/UniverseProperties/AlphaMatrices.lean).
Suppose the conclusion fails. Discard the fewer than $\mathfrak b$ empty
entries. Represent elements of $X$ by binary sequences and write each
remaining entry as an infinite binary matrix, one row per element,
repeating rows if necessary.

Number the finite square binary matrices. To each infinite matrix assign
a graph on the naturals whose value at $n$ is an index $k≥n$ of a square
truncation. Choose these values above the corresponding terms of an
unbounded family of $\mathfrak b$ functions. Isolate all pairs $(n,k)$
and give the extra point neighbourhoods missing finitely many graphs
and finitely many points. This space fails $\alpha_1$, since a convergent
set containing almost all of each column would give a common eventual
bound for the graphs.

For $\alpha_2$, take countably many infinite sets of pairs each meeting
every graph only finitely. In each set choose a sequence of distinct pairs
whose matrices, extended by zero, converge entrywise. Only countably many
elements of $X$ occur as rows of the limits. Hence fewer than $\mathfrak b$
graphs have all their rows among these elements. For any other element
$x$ of $X$ and any row $r$, consider the pairs $n≤k$ whose matrix of index
$k$ agrees with $x$ in row $r$ as far as the matrix extends. Each sequence
contains only finitely many such pairs. A fixed bit eventually distinguishes
the rows, and only finitely many pairs with $n≤k$ have matrices too small
to see the bit. Each remaining graph lies in one of these sets of pairs.
There are fewer than $\mathfrak b$ such tests. Bound the last exceptions
for all tests and exceptional graphs by one function on the sequence
indices, up to finitely many indices for each test or graph. Removing the
indicated finite initial segments leaves a union converging to the extra point.

Consequently the [cofinality cannot equal $\mathfrak b$](../../lean/TopologyByExample/Theorems/UniverseProperties/AlphaCofinality.lean).
Given a cofinal list of that length with no smaller cofinal subfamily,
choose at each step a countable set contained in no earlier entry. Each
countable set contains fewer than $\mathfrak b$ of the choices, a contradiction.
If all these cofinalities were at most $\mathfrak b$, they would therefore
all be smaller. Starting at $\mathfrak s$, [close under these cofinalities](../../lean/TopologyByExample/Theorems/UniverseProperties/CofinalClosure.lean)
for $\omega_1$ steps. Regularity keeps the size below $\mathfrak b$, and every
countable subset of the union is covered at some stage. This gives a cardinal
$\mathfrak s≤\lambda<\mathfrak b$ with a cofinal family of its own size,
contradicting $I$ by the splitting tower.

There is a further consequence outside this Lean argument. By the covering result
discussed by [Hart, *Efimov's Problem*, §3](https://fa.ewi.tudelft.nl/~hart/37/publications/the_papers/efimov.pdf#page=4),
failure of this cofinality equality at a cardinal of uncountable cofinality entails
an inner model with a measurable cardinal. This makes an ordinary forcing search
from a small ground model a poor way of attacking this particular implication.

**I would also try $Co ⇒ B$.** $Co$ is equivalent to $\mathrm{MA}(\aleph_1)$
and implies both $K$ and $L$. The [countable spread theorem](topological-models/conditional.md#separability-and-countable-spread)
now gives $B$ from $K,L$ whenever every separable completely normal compact
Hausdorff space has countable spread. In particular, a counterexample to
$Co ⇒ B$ requires such a space with an uncountable discrete subspace.
A compact Hausdorff witness against $B$ in a universe satisfying $K$ cannot be
hereditarily separable. Otherwise $K$ makes it perfectly normal, hence each point is
a $G_δ$. In a compact Hausdorff space this gives first countability and therefore
[sequential compactness](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/SignedImplications.lean).
That removes the familiar hereditarily separable examples
in [the attempts at $K ⇒ B$](universe-principles/joint-values-3.md). I have less
confidence in $K ⇒ B$ alone. The [capturing model](topological-models/conditional.md#n-without-a-or-b-under-gch)
refutes $N ⇒ B$ even under GCH.

**A counterexample to $B ⇒ J$.** The [labelled crossing model](topological-models/handoff.md#b-without-j)
has Martin's axiom at $\aleph_1$ and an NSV tower. The axiom and
labelled crossing give $B$, while the tower gives $¬J$. The
[uniformising tower with the point construction](topological-models/handoff.md#a-without-j)
gives $A$ with $¬J$ but leaves $B$ undetermined. A counterexample to
$A ⇒ B$ would require $¬J$ and hence an uncountable $Q$-set.

**Much of the remaining uniformity is explained by the models we have.**

* All 20 proposals in the $I$ row follow from $I ⇒ BN$. Every recorded positive
  witness for $I$ has CH. Under $I$, the conditions $BN,D,Pa,¬Me,¬M$ are
  equivalent by `I_dichotomy`. If CH fails, $D$ would contradict $I$, and $¬D$
  gives $Me,M$ and rules out $Pa$. Thus five proposals ask the same question.
  I would look for $I$ with $\mathfrak s = \mathfrak c > \aleph_1$ before betting
  on $I ⇒ BN$. A solution to that one model problem would refute all five.
* Nine proposals hold whenever $\mathfrak c ≤ \aleph_2$. These are $Al ⇒ D$,
  $I ⇒ ¬Al$, and the seven implications from $Mp$ to the negations of
  $C,Hu,R,Z,Co,K,Tr$. For example, at $\mathfrak c = \aleph_2$, $Mp$ gives
  the Miller reaping principle and $Me$. Together these give an ultrafilter
  generated by a tower, which refutes $Tr$. A counterexample to $Al ⇒ D$ needs
  $\aleph_1 = \mathfrak t < \mathfrak s < \mathfrak b = \mathfrak d$.
  Even including drafts, all 50 positive records for $Mp$ and 62 of the 63
  positive records for $Al$ have $\mathfrak c=\aleph_2$. The
  [exception](topological-models/handoff.md#al-without-j) gives $Al$ with
  $\mathfrak c=\aleph_3$ and $\mathfrak s=\aleph_1$.
* The [label construction](topological-models/label-covers.md) refutes $K ⇒ L$.
  The reviewed draft `joint-laver-noTree-power` has $K ∧ Al$.
  Proving $L$ there would refute $L ⇒ ¬Al$.
  For $T ⇒ ¬V$ I would concentrate on the case $\mathfrak h = \mathfrak d$
  by the argument below.
  I would leave these and the other unranked proposals undecided.

## How large can the dominating number be under T and V?

**If $T$ and $V$ both hold then**
$$
\mathfrak t < \mathfrak h = \mathfrak s = \mathfrak b = \mathfrak d,\qquad
2^{<\mathfrak h}=\mathfrak c < 2^{\mathfrak h}.
$$
This strengthens the [reduction in §10.1](universe-principles/joint-values-1.md).
It rules out $Al$, which requires $\mathfrak s<\mathfrak b$, and $Mp$, which
requires $\mathfrak b\le\mathfrak r<\mathfrak d$. The two sets of excluded assignments are disjoint since $Al$ and $Mp$ are
incompatible. Neither exclusion settles a pair. In particular $V$ and $Al$ could still hold
together with $¬T$.

Here is the [proof of the bound on $\mathfrak d$](../../lean/TopologyByExample/Theorems/UniverseProperties/MaskedMatrix.lean).
Write $\kappa=\mathfrak h$. Below $\mathfrak s$, the Cantor cubes are separable
and sequentially compact, so $V$ bounds their sizes by $\mathfrak c$. Thus
$2^\mu\le\mathfrak c$ for $\mu<\kappa$. Use the
[refining matrix](../../lean/TopologyByExample/Theorems/UniverseProperties/TowerlessCompactum.lean)
of height $\kappa$. Each level is a maximal almost disjoint family on $\omega$,
each node is almost contained in a node of each earlier level and the union
splits every infinite set. Taking the closure of the evaluations on $\omega$
gives a compactum which fails sequential compactness. Points outside the
evaluations select at most one node per level, along an initial segment.
There are at most $\mathfrak c$ points with proper initial segment. By $T$
there must therefore be more than $\mathfrak c$ full branches. The sets on
each form a tower, since an infinite pseudointersection would be unsplit.

Fix one such tower $(H_i)_{i<\kappa}$. For $f:\omega\to\omega$, replace a
node $A$ at level $i$ by
$$
U_{i,A}=\{(r,t):r\in H_i,\ t\in A,\ r\le f(t),\ t\le f(r)\}.
$$
On this band both projections have finite fibres, so almost inclusion and
almost disjointness persist. Let $K_f$ be the closure in the Boolean cube of
the evaluations of pairs on these sets. It is separable and compact.
To see sequential compactness, consider two types of sequences.

* For distinct evaluation points, thin to miss one tower level $H_i$ in
  the first coordinate. Otherwise their first coordinates in the band give
  an infinite pseudointersection. Every later test now eventually vanishes.
  At any one earlier level the infinite sets of indices deciding every test
  modulo finite form a dense open family under almost inclusion, by almost
  disjointness. Fewer than $\mathfrak h$ such families can be met at once.
* For a sequence of other points the nesting and disjointness are literal.
  A test has a trace consisting of the indices on which it is true. All
  traces containing a given index decrease with the level. Each such trace
  is determined by that index and one index lost at the first strict decrease
  after it, using the original index twice if there is no such decrease.
  Indeed it is the smallest trace containing both indices. Thus only
  countably many traces occur and a diagonal subsequence converges.

Suppose now that $\kappa<\mathfrak d$. For each branch $(A_i)$ and each
$i,n$, choose $n<r_i(n)<t_i(n)$ with $r_i(n)\in H_i$, $t_i(n)\in A_i$.
Some $g$ exceeds each function $t_i$ infinitely often. Put
$f(r)=\max(\{r\}\cup\{g(n):n\le r\})$. Every $U_{i,A_i}$ is infinite. These sets are
almost decreasing, so a free ultrafilter containing them gives a point of
$K_f$ selecting this branch. Different branches give different points for
the same $f$ by almost disjointness. The function $f$ can depend on the
branch. There are only $\mathfrak c$ functions and $V$ gives
$|K_f|\le\mathfrak c$ for each, a contradiction.

Finally $\mathfrak h\le\mathfrak s\le\mathfrak d$ and
$\mathfrak h\le\mathfrak b\le\mathfrak d$. The strict inequality at the left
follows from $2^{\mathfrak t}=\mathfrak c$ under $V$ and
$2^{\mathfrak h}>\mathfrak c$ under $T$. The
[signed consequences](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/SignedImplications.lean)
use these inequalities.

**There is also a restriction in the remaining case $\mathfrak h=\mathfrak d$.**
Given any family of at most $\mathfrak c$ towers $H$ of length $\mathfrak h$,
there is a tower $S$ of the same length such that for every one of those $H$
and every pair of finite-to-one maps $u,v:\omega\to\omega$, some level $i$
satisfies
$$
|u[H_i]\cap v[S_i]|<\aleph_0.
$$
Indeed the argument counting branches works for all the given towers and all
functions $f$ together. Choose a branch $S$ missed by all of them. Given $u,v$,
take $f(k)$ to bound $u^{-1}\{v(k)\}\cup v^{-1}\{u(k)\}$. For every common
value on level $i$ there is a pair in $U_{i,S_i}$. At some level this set of
pairs is finite.

In particular **near coherence of filters fails**. Start with the empty family
to obtain one tower, then separate a second tower from the first. Extend each
to a free ultrafilter. A common finite-to-one image would be free and would
contain the finite intersection from the display. And no tower of this length
can meet all but finitely many blocks of a fixed partition into finite sets
at every level. The map to block indices and the identity would contradict
the same display. These restrictions leave $T ⇒ ¬V$ undecided.

## Three refutations in Model 10

The [power calculation](../../lean/TopologyByExample/Forcing/SmallSplitting/Power.lean)
for Model 10 gives $Co,C,K$ and $¬T$ in the same extension. This refutes $C ⇒ T$,
$Co ⇒ T$ and $K ⇒ T$ in Lean. It also gives the first assignment to the thirteen
exact properties in which both values of $T$ are witnessed in Lean. For the positive
value use the model of Martin's axiom at $\aleph_1$ with $\mathfrak c=\aleph_2$.

Write $\lambda=\aleph_{\omega+1}$ in the ground model. The iteration has size
at most $\lambda$ and adds $\lambda$ reals. By GCH,
$\lambda=2^{\aleph_\omega}$, so $\lambda^{\aleph_2}=\lambda$. There are at most
$\lambda$ antichains since they are countable. Every subset of $\omega_2$ in
the extension has a name given by $\omega_2$ many such antichains, one for each
membership decision. The ccc preserves $\omega_2$. This gives
$2^{\aleph_2}\le\mathfrak c$ in the extension, where the splitting family
already gives $\mathfrak s\le\aleph_2$. The Cantor cube of weight $\mathfrak s$
thus has size at most the continuum and fails sequential compactness.

[Induced automorphisms in a random extension](topological-models/handoff.md#tr-without-b)
give a joint witness to $F,Tr,¬B$. This refutes both $Tr ⇒ B$ and $F ⇒ ¬Tr$.
The [Hechler models](topological-models/handoff.md#small-hitting-and-supported-splitting)
give $Al$ with $¬B$.
The [labelled crossing model](topological-models/handoff.md#tr-without-j)
gives $B,Tr,¬J$.
The [marked tree model](topological-models/handoff.md#k-and-l-without-hp) gives
$K,L,¬Hp$. The [long Hechler iteration](topological-models/handoff.md#al-without-j)
gives $Al,¬J$.

## The 6 gaps with proposed countermodels

Of these, two first have a countermodel at the level of drafts checked by a second reader.

| Premise | Conclusions refuted in reviewed drafts |
|---|---|
| ~Me | ~L |
| Pa | ~L |

The final four depend on unreviewed drafts. The proposed witness against $Z ⇒ ¬L$
is `laver-mathias-no-compact-l-space`. The proposed witness against $N ⇒ ¬F$,
$K ⇒ ¬F$ and $A ⇒ ¬F$ is `pfa-tree-then-tree-F`, which starts with a supercompact
cardinal.

## Evidence and reproduction

Run from the repository root. The pair CSV lists both directions of contraposition
for every question, with a set of sufficient rules or one countermodel and
the first level of evidence available. The triple CSV gives the number of
full assignments, a witness and evidence for each pair. At a given level
the search prefers witnesses without a recorded large cardinal assumption.
The `large_cardinal` field gives the hypothesis for the selected construction.
Among the Lean results only $¬O,A$ and 49 triples still require
a supercompact cardinal. The [tree quotient](topological-models/handoff.md#a-souslin-tree-after-adding-a-branch)
gives $¬O,B$ without that assumption. The
[model of Martin's axiom with compact points](topological-models/handoff.md#martins-axiom-and-compact-points)
supplies $Co,A$. With the [large tower implication](topological-models/conditional.md#large-tower-number)
it also gives $Co,A,B$ and $A,B,Hp$ without a large cardinal assumption.
Some of the drafts assume a Mahlo or an inaccessible cardinal. The triple CSV gives the
same information for the pairs in `ab_large_cardinal`, `ac_large_cardinal`
and `bc_large_cardinal`. Use
`--triple-gaps` for just the allowed, unwitnessed triples. Add `--further`
to restrict the letters while still counting completions on all 27.
To reproduce the 813 cases, keep the gap entries in which none of
`ab`, `ac` and `bc` says `undetermined`.

```sh
uv run python -m topology_by_example.universes implications --level lean
uv run python -m topology_by_example.universes implications --further
uv run python -m topology_by_example.universes implications --csv > work/universe-implications.csv
uv run python -m topology_by_example.universes implications --triples
uv run python -m topology_by_example.universes implications --triple-table > work/universe-triples.csv
uv run python -m topology_by_example.universes implications --triple-gaps > work/universe-triples-gaps.csv
uv run python -m topology_by_example.universes count --level lean --assume 'S2, ~P2'
```

The Lean level uses 101 exact profiles and 1,097 [joint records](universe-theorems.yaml).
These 1,198 records overlap. The [catalogue checker](../../docs/verification.md)
checks the statements of the profile theorems, interpretations, rules and joint
model witnesses against the compiled declarations. Propositional deduction on
these inputs is external. A counterexample needs all the requested signs from
a single model. Consistency conclusions retain the hypotheses of the construction,
including large cardinals where used.

The ordinary level adds the ordinary arguments and supplementary values recorded
for named models, bringing the total to 1,235 records. The two draft levels
bring it to 1,924 and 2,008 respectively. All are kept separate from
the single-theorem results.

Some of the witnesses are joint theorems about several principles. The
[filling axiom model](../../lean/TopologyByExample/Forcing/FillingAxiom/Model.lean)
refutes $K ⇒ Co$. The [Martin](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/FillingMartin.lean)
and [filling](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/FillingTower.lean)
models with nontrivial automorphisms refute the implications from $C,Co,L,N,K$
to $Tr$. The [open colouring model](../../lean/TopologyByExample/Forcing/OpenColouringRow/OpenColouringRow.lean)
supplies another positive witness for $J$. Finally, the proofs that an escaping
guess or missed Borel guesses with a Souslin tree refute $A$ turn the
`exists_tree_automorphismsInduced` model into a counterexample to $Tr ⇒ A$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
