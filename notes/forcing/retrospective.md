# What we learnt by trying to make topology as bad as possible

*A retrospective on the forcing programme, 30 December 2026*

Give $\omega_1$ the cofinite topology. Can you draw a nonconstant path in it?

We ended up recommending two universes to a topologist. In one, ten of
sixteen attractive theorems hold, as many as possible. In the other,
fifteen of them have counterexamples, also as many as possible. **In both
universes every path in this space is constant.** If you insist on a
nonconstant path, the best score drops from ten to seven.

The question that started this was where a topologist should choose
to live. Could we arrange for topology to be maximally nice? How bad
could we make it if we wanted counterexamples? Comparing a few familiar
universes looked like a good start. What surprised me was that we
could eventually put an exact price on individual wishes like this one.
It also took us a remarkably long time to notice when we had enough
mathematics to do so.

The [answer and its proof](topological-extremes.md) fit in a few pages.
This is the story of the longer route, including what I think was worth
the detour. The counts here describe the work at the time of writing.
The [property key](universe-properties.md) gives the full statements.
I'll call a list of yes and no answers to a fixed set of questions a
*profile*.

## Three ways to choose a bad universe

The first experiment used ten questions. One asked whether
every compact Hausdorff space of size at most the continuum is
sequentially compact. Compare a model of the Proper Forcing Axiom
(PFA) with the iterated Sacks model over the constructible universe
$L$. Both have
$$
2^{\aleph_0}=2^{\aleph_1}=\aleph_2.
$$
In the first the answer is yes. In the second, even the product of
$\aleph_1$ copies of the two-point discrete space supplies a
counterexample.

Here is what can change while the size of that product stays put. Take
a sequence in the cube $2^{\omega_1}$. Each coordinate gives a subset of
$\mathbb N$, the indices at which it reads one. Pick an infinite set
of indices. The corresponding subsequence converges exactly when
every coordinate eventually settles down. To prevent convergence we
need some coordinate that splits the chosen indices into two infinite
parts. To prevent *every* convergent subsequence we need our family
of coordinates to split every infinite set. The least size of such
a family is the [splitting number](../../content/spaces/cantor-cube-omega-one/sequentially-compact.md).
We are asking whether $\aleph_1$ coordinates suffice.

This was an exceptionally good pair for a lecture on independence.
[They disagree nine times out of ten](topological-extremes.md#ten-questions).
There is a short reason why ten is impossible. Among the questions
are three wishes, one of them phrased here with its sign reversed.

* Every countably compact, separable, first countable, locally compact,
  normal Hausdorff space of size at most $\aleph_1$ is compact.
* Every metrizable Rothberger space is countable.
* Some crowded separable metrizable space of size at most $\aleph_1$
  is nonmeagre in itself.

A space is crowded if it has no isolated points. A Rothberger space
allows us to choose one member of each of a sequence of open covers
so that the choices together cover it. In the Menger property we
may choose finitely many from each cover.

[At most one of these can hold](../../content/theorems/small-normal-compactness-rothberger-category.md).
Two universes between them can grant at most two wishes. They have to
agree on the failure of at least one.

Now suppose I am preparing a book of counterexamples. In the Sacks
model I still have two theorems. I can lose one by going to the
[Judah–Shelah example in the original comparison](topological-extremes.md#choosing-the-bad-world).
An uncountable $Q$-set gives me a separable first countable locally
compact normal Hausdorff space of size $\aleph_1$ with an uncountable
closed discrete subset. I have gained a counterexample and *lost a
disagreement*, because the countable extent theorem fails under PFA too.

There was a third experiment. Let the existing catalogue choose the
questions by looking at the implications for which we had proofs under
extra axioms. The [22 December snapshot](topological-extremes.md#what-the-existing-catalogue-favours)
gave 79 distinct questions. The largest recorded disagreement was now
between PFA and $L$, on 46 of them. In $L$ we could support 40 implications
and exhibit counterexamples to 37. Just two questions escaped the search.

That last figure says a lot about our stock of examples. To record a
failure we required a named space available under the same assumptions.
An implication that we could neither deduce nor refute contributed
nothing to the comparison. If I added a page to the book tomorrow,
the winning pair could change. I wanted an answer that would survive
our getting better at topology.

## When the examples became universes

In *Topology by Example* we usually pick a list of properties of spaces.
Which combinations can occur? If we believe an implication, what would
a counterexample have to look like?

We tried doing exactly that one level up. A point in the table would be
a universe of set theory. A property of the point would be a theorem of
topology. A counterexample to an implication between two such properties
would have to be a universe in which **every** space of the first kind
behaves well and **some** space of the second kind behaves badly.

Going back through the [open-problem ledger](universe-properties.md#how-the-ledger-was-sorted)
helped us avoid counting several versions of the same question. We
settled on 27 statements. Thirteen had exact translations into set
theory. Fourteen had arguments on both sides under different hypotheses,
without such a translation in hand. The division paid for itself almost
immediately.

Here is my favourite translation. A map from $[0,1]$ to a cofinite space
is continuous exactly when every fibre is closed. A nonconstant path
into cofinite $\omega_1$ partitions the interval into at least two and
at most $\aleph_1$ nonempty closed sets. [Sierpiński's theorem](../../content/theorems/sierpinski-theorem.md)
rules out countably many, so there must be exactly $\aleph_1$.
Conversely, label the pieces of any such partition by distinct points
of any uncountable cofinite space. There is your path. This explains
why it suffices to ask about $\omega_1$.

The forcing proofs use trees coding closed subsets of Cantor space.
We can pull a partition of the interval back along the binary expansion
map from Cantor space. Try going the other way. Which piece gets
$1/2$ if the two expansions are in different pieces? The
[equivalence of the two partition problems](../../lean/TopologyByExample/Theorems/UniverseProperties/CantorPartition.lean)
was one of the steps that looked routine until we had to spell it out.

The partition has an unexpected consequence. It [makes the dominating
number $\mathfrak d$ equal to $\aleph_1$](universe-properties.md#which-of-the-8192-combinations-survive).
Roughly, one can discard countably many pieces in a suitable closed
subspace and find a closed copy of Baire space in what remains. The
remaining pieces give a cover of that copy by $\aleph_1$ compact sets.
Each compact set of functions is bounded coordinate by coordinate,
since its projection to each copy of $\mathbb N$ is finite. The
resulting bounds dominate every function in $\mathbb N^{\mathbb N}$.

Now $\mathfrak d>\aleph_1$ says exactly that every Lindelöf space of size
at most $\aleph_1$ is Menger. Asking for a path in one very simple
space has committed us to a counterexample to a covering theorem
somewhere else. This is the sort of connection I would have had a hard
time seeing from the two topological statements alone.

## How much does Cichoń's diagram tell us?

One early clue came from comparing [four ways of adding reals](topological-extremes.md#choosing-the-bad-world)
over $L$, with length or multiplicity $\omega_2$. In all four
constructions both powers are $\aleph_2$, there is a Souslin tree,
and the bounding, splitting and tower numbers are $\aleph_1$. Six
of the original ten laws fail throughout. We can still choose the
answers to these two questions independently. Here and below,
*small* means of size at most $\aleph_1$.

| Construction over $L$ | Every small Lindelöf space is Rothberger | Every small crowded separable metrizable space is meagre in itself |
|---|---|---|
| Cohen | Yes | No |
| Random algebra | No | Yes |
| Finite-support iteration of random forcing | Yes | Yes |
| Iterated Sacks forcing | No | No |

The distinction between the two random constructions matters. The first question tests
whether it takes more than $\aleph_1$ meagre sets to cover the reals.
The second tests whether every set of reals of size $\aleph_1$ is meagre.
The covering number and the uniformity number of the meagre ideal can
go either way relative to one another.

So there is a limit to how independently we can prescribe the topology
and [Cichoń's diagram](../../lean/TopologyByExample/Forcing/README.md#cichońs-maximum).
Five of the thirteen answers can be read straight off the diagram.
In addition to the two just discussed, the bounding and dominating
numbers decide the Hurewicz and Menger questions for small Lindelöf
spaces. The size of the continuum decides whether every nonmetrizable
dyadic compactum contains a copy of $\beta\mathbb N$, which is equivalent
to CH.

There is a particularly nice comparison with the library's work on
Cichoń's maximum. In [one generic extension](../../lean/TopologyByExample/Forcing/Cichon/Alephs/Cube.lean)
there are intermediate models for all $2^9=512$ choices of which
successive gaps in a specified ordering of the cardinals are strict.
Inclusion of these models agrees with inclusion of the sets of strict
gaps. In **this ordering** the five cardinals we read are
$$
\mathfrak b \le \operatorname{non}(\mathcal M)
\le \operatorname{cov}(\mathcal M) \le \mathfrak d \le \mathfrak c.
$$
Testing which exceed $\aleph_1$ gives just [six possible strings of answers](../../lean/TopologyByExample/Forcing/Cichon/Alephs/Keys.lean).
Once one exceeds it, all later ones do. The random algebra example
above is a reminder that the middle inequality is a choice of ordering.

The [lookup theorem](../../lean/TopologyByExample/Forcing/Cichon/Alephs/Lookup.lean)
tells us exactly where those five answers match. There is no licence
to fill in the other eight arbitrarily. We do have a lovely example of
freedom even with the whole diagram fixed. Under CH all its entries
collapse to $\aleph_1$, yet either answer to Souslin's hypothesis is
possible. We can even [alternate the two CH profiles](../../lean/TopologyByExample/Forcing/Cichon/Return/Example.lean)
as many times as we like without adding reals. What changes
topologically is whether every linearly ordered space with the
countable chain condition is separable.

## The last eight universes

Of the $2^{13}=8192$ conceivable lists of answers, the implications
left 101. I think the most satisfying result of the larger programme
is that **every one of the 101 occurs**.

There is some order to that number. [Five profiles stand apart](universe-combinations.md#the-101-assignments).
Two have CH. Three have tower number above $\aleph_1$, distinguished
by Martin's axiom at $\aleph_1$ and Souslin's hypothesis. The other
96 fall into sixteen groups. A group fixes the answers about the six
cardinal characteristics, Borel's conjecture and the cofinite path.
Within each group there are three possibilities.

1. $2^{\aleph_1}>\mathfrak c$.
2. $2^{\aleph_1}=\mathfrak c$ and there is no uncountable $Q$-set.
3. There is an uncountable $Q$-set.

A $Q$-set is a set of reals every subset of which is relatively
$G_\delta$. Take $\aleph_1$ points of an uncountable $Q$-set. Every subset of those
points can be specified by a real coding a $G_\delta$, so the third
possibility forces equality of the two powers. In each of the three
cases we can choose either answer to Souslin's hypothesis. That
accounts for $5+16\cdot3\cdot2$.

The symmetry of the finished table conceals most of the work. On
22 December we had [33 profiles](https://github.com/DRMacIver/topology-by-example/commit/2e04cd95d57b4fae21d43784d3c9bba29fd26be5).
By the next day we were keeping separate lists of [93 formal proofs
and eight constructions on paper](https://github.com/DRMacIver/topology-by-example/commit/5cca7d4c9075907486cb46f2139e64fca80a83cd).
The [last proof](https://github.com/DRMacIver/topology-by-example/commit/069e389eeca294ab28fb2d73fc59111d3fccf4ff)
landed on 26 December.

All eight difficult cases wanted
$$
\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak b
$$
and a set $U\subseteq 2^\omega$ of size $\aleph_1$ and strong measure
zero. Six cases also required the splitting number to exceed $\aleph_1$.
Four required an uncountable $Q$-set. It would be economical to make
the same reals do both jobs. That is [provably impossible](open-cell-obstructions.md#countable-sections).
Even allowing a closed relation to assign countably many candidates
to each member of $U$ does not get round the obstacle. The union of
its countable sections over $U$ meets every $Q$-set in only countably
many points.

There was a second difficulty. Strong measure zero means that for
*every* sequence of positive numbers $\varepsilon_n$ we can cover
$U$ by sets $U_n$ of diameter at most $\varepsilon_n$. The next
forcing will introduce new sequences of bounds. What will cover $U$ then?

The [capture construction](eight-models/README.md) answers the question
repeatedly. At a stage when a particular sequence is available, arrange
a cover at that speed. Also add a dominating real. Keep enough control
over the new reals to retain a small category cover. The delicate part
is to leave $U$ in a state in which we can do this again, even after
a limit of earlier stages. A fixed family of perfect trees supplies
extra branches with which to test what the iteration does to finite
tuples of points of $U$. A [second family of points](eight-models/coding.md)
can then be used for coding the subsets of the $Q$-set.

One [attempt](open-cell-obstructions.md#a-forcing-that-captures-a-set-and-adds-a-cohen-real)
supplied the cover, a dominating real and an unsplit real. It also
added a Cohen real. Repeat that cofinally often in an iteration of
length $\omega_2$ in which the codes for any $\aleph_1$ meagre Borel
sets are present by some earlier stage. A later Cohen real
escapes them all. We would have lost the small category cover.
An obstruction to a promising method is useful mathematics. We would
have drawn quite the wrong conclusion had we counted it as evidence
against the combination itself.

The library eventually went further than 101 separate existence proofs.
Start from any [countable transitive ground model](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Rows/Basic.lean)
of ZFC with GCH and a binary Souslin tree. Each profile has a
[recipe](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Rows/Table.lean) that works
over this ground. A [single Boolean forcing](../../lean/TopologyByExample/Forcing/UniverseSpectrum/Spectrum/Lottery.lean)
can offer a choice of recipes, with exactly the 101 profiles as possible
outcomes. The freedom here is to choose the outcome by forcing. The
inclusion relations between intermediate models in the Cichoń example
were extra structure, and required their own proof.

## The price of asking one more question

After all that, it was tempting to hope that the answers to the
remaining fourteen questions might be largely determined by the
thirteen we understood. For each of the 101 profiles we asked, one
question at a time, what it decided. Here is the [accounting](topological-models/handoff.md#what-has-been-checked)
at the end of this round.

| Evidence for one further question at a fixed profile | Count |
|---|---:|
| The rules imply yes | 108 |
| The rules imply no | 491 |
| Separate models give yes and no | 401 |
| A model for one answer only | 264 |
| No model recorded with either answer established | 150 |

That is 1,000 answers to 1,414 questions. We can see where the last
seventeen came from. By the [first audit](https://github.com/DRMacIver/topology-by-example/pull/2209)
we already had all 599 implications and 384 pairs of opposite witnesses.
The [next round](https://github.com/DRMacIver/topology-by-example/pull/2483)
increased the latter figure to 401. One of those pairs uses a
supercompact cardinal for the positive side of the question about
sequentiality of countably tight compacta, with a large tower number
and a Souslin tree. The [matrix](topological-models/matrix.md) marks
where the extra assumption enters.

For me the most informative number here is 401. In each of these
cases two universes agree on **every one** of the thirteen exact
answers and disagree about the further question. Just one such pair
defeats *every* proposed formula for that property in terms of the
thirteen.

One [failed prediction](universe-functions.md#a-false-prediction-for-l)
deserves to be remembered. We were trying to predict whether every
perfectly normal compact Hausdorff space is separable. A plausible
answer was that precisely the following three things should hold.

* Every small crowded separable metrizable space is meagre in itself.
* Souslin's hypothesis holds.
* Every completely normal Corson compactum is hereditarily paracompact.

For **all eight** choices of truth values for the three inputs, there
was a model giving the predicted output. Then a random extension gave
all three inputs and a nonseparable perfectly normal compactum. A random
extension of a different ground gave all three inputs and the opposite
answer to the separability question. We could even
match all thirteen exact answers across the two extensions.

The trap is easy to fall into in a project about examples. To
check a truth table by examples is to ask whether each line can happen.
To prove that it defines a function we have to exclude a second output
at *each* input. Once we had one example per line, the best next use
of the search was to try to break the table.

## An implication that survived, and one that didn't

We expected few implications among the fourteen. Of the
[182 directed questions](topological-models/pairs.md), nineteen models
refuted 175. Two implications are proved. Five directions remain
unresolved here.

Both proofs start from the same assertion, usually called F in the
notes. In a normal first countable $T_1$ space, every closed discrete
set of size at most $\aleph_1$ can be given pairwise disjoint open
neighbourhoods. One consequence concerns countable tightness of
separable completely normal compact Hausdorff spaces. The other is
[hereditary paracompactness of completely normal Corson compacta](topological-models/first-countable.md).

The first proof leaves the fourteen questions almost at once. An
uncountable $Q$-set would give a normal first countable example with
an uncountable closed discrete set in a separable space. Disjoint
neighbourhoods would need distinct members of a countable dense set.
Thus F rules out uncountable $Q$-sets. A separable completely normal
compactum of uncountable tightness would [produce just such a
$Q$-set](topological-models/pairs.md#why-f-implies-j). We could have missed this proof
by discarding the thirteen questions once we had finished with them.

[Assume CH](topological-models/conditional.md#gch-and-ch). Nine of
the fourteen answers are fixed. Among the other five, every one of
the twenty directions has an answer. The Corson implication survives.
The other positive implication is that if every countably tight compact
Hausdorff space is sequential (A), then every completely normal compact
Hausdorff space is sequentially compact (B).

Here is where the first proof comes back. CH alone rules out uncountable
$Q$-sets by counting codes. In a completely normal compact Hausdorff
space, take the closure of the range of a sequence. This is a separable
completely normal compactum, so it has countable tightness. Apply A.
A compact Hausdorff space that is sequential is sequentially compact. This
establishes B. Whether A implies B outright is one of the five gaps.
The counterexamples to the other eighteen directions already satisfy
GCH, so passing from CH to GCH buys no further implication among the five.

There is a subtlety even in this complete answer. To refute an
implication we need a yes followed by a no. What if we want two
yeses? Under GCH we still lack an answer for [three such pairs](topological-models/conditional.md#joint-values-under-gch).
Can F coexist with A, with B, or with the assertion that every
perfectly normal countably compact space is compact?

My favourite counterexample in this part of the work separates A from
a different assertion, that every perfectly normal countably compact
space is compact. There is a good reason to expect trouble. Imagine
building a first countable, countably compact, noncompact space $X$.
Every sequence in $X$ has a convergent subsequence in $X$. Put $X$
densely inside a Hausdorff compactification. No sequence in $X$ can
converge to a point outside it. Thus $X$ is sequentially closed but
not closed. Under A the compactification must have uncountable tightness.

The [terminal path construction](topological-models/terminal-paths.md)
puts the uncountable tightness in the remainder. Each omitted point
lies in the closure of a countable subset of $X$ itself. The difficulty
comes from approaching points using subsets of the remainder. This
gives A together with a perfectly normal countably compact but
noncompact example under GCH.
In the [larger continuum version](topological-models/higher-paths.md)
adding dominating reals can ruin the compactification. One has to
complete the space afresh in each extension. In return one can keep
the example while making every hereditarily separable compact Hausdorff
space perfectly normal as well.

## What counted as a model

There is a small trap in the phrase “the model with Martin's axiom”.
The [row for Martin's axiom](topological-models/matrix.md) contains
opposite witnesses for several further properties. Even a complete
specification of the thirteen answers can leave us talking about
different universes.

For a concrete example, consider three requests.

* Every sequentially compact dyadic compactum is metrizable.
* Every compact Hausdorff space of size at most the continuum is
  sequentially compact.
* $2^{\aleph_1}=\mathfrak c$.

Any two can be granted. In the [final list](topological-extremes.md#which-choices-survive)
take the Hechler construction for the first two, the uniformising
tower for the first and third, and the open colouring model for the
last two. All three together are impossible. The last two make the
Cantor cube $2^{\omega_1}$ sequentially compact. It is dyadic and
nonmetrizable.

We had to take this seriously in the record keeping. The question
“can we get both signs?” needs *two* models. The question “can we
get all these signs?” needs *one*. A spreadsheet with a tick in
every relevant column can answer the first kind of question very
well while telling us little about the second.

This affected how we used the proof assistant. There were three
different jobs.

1. **Prove a topological theorem under explicit hypotheses.** For
   example, a lower bound on a cardinal characteristic can give a
   covering property of every space in a class.
2. **Construct one extension satisfying all the required hypotheses.**
   Often the useful result to keep was the construction over an
   arbitrary suitable ground, together with the information needed by
   the next forcing. The [Boolean completions guide](boolean/README.md)
   explains how the library carries forcing orders, embeddings and
   names through such constructions.
3. **Check what the theorems say about the question we asked.**
   The [catalogue checker](../../docs/verification.md) checks the
   recorded statements against Lean declarations. Outside Lean we
   can then search for consequences, project away auxiliary hypotheses
   and look for missing examples. An assignment satisfying those
   implications is a candidate until we have a construction.

There is a foundational distinction even after all three jobs are done.
For the sixteen questions the [certificate](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes/Hypotheses.lean)
gives a single closed sentence of set theory for each list of joint
hypotheses and a [countable transitive model of ZFC satisfying it](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes/Models.lean).
Lean also proves what that sentence means in the ambient universe of
sets and derives the proposed answers from those hypotheses there.
We have not formalised those topological deductions *inside* each model.
And the existence of countable transitive models uses the strength of
Lean's foundations. The [precise scope of the certificates](../../lean/TopologyByExample/Forcing/Certificates/Basic.lean)
matters if you want a formal proof of relative consistency over ZFC alone.

One payoff from this discipline is that it is possible to say quite
precisely what remains. At this snapshot the [rules on all 27 questions](topological-models/basis.md)
admit 47,360 assignments. For [23 of them](topological-models/matrix.md#complete-assignments)
we have all the answers from one construction apiece. Neither the
1,000 answers in the earlier table nor the remarkable scarcity of
pairwise implications bridges that gap.

## Coming back to the original question

There was always another experiment to run. We could change the
behaviour of [homeomorphisms of the Stone–Čech remainder](topological-models/handoff.md#two-choices-of-automorphisms-in-2bq)
while keeping thirteen answers fixed. We could investigate which
[triples](universe-implications.md#which-triples-are-missing) of answers
were missing even though we had seen every pair. We could try to
improve the best score for all 27 properties. Each of these made
sense on its own. In aggregate we had let the ease of identifying
the next question decide what the project was for.

What finally helped was separating two meanings of “complete”.
For the thirteen exact questions we had wanted to know *every* possible
combination. For the original question we only needed to know which
combinations we couldn't improve on.

We kept the original ten and added the six exact questions missing
from them. Seven of the ten already appeared in the thirteen.
Two others concerned sequential compactness at size continuum and
perfect normality of hereditarily separable compacta. The last was
a deliberate duplication in logical terms. We wanted to be able to
put different prices on two quite different uses of the Cantor cube.

* **W.** Every countably compact space with a base of size at most
  $\aleph_1$ is sequentially compact.
* **D.** Every sequentially compact dyadic compactum is metrizable.

[Exactly one holds](../../content/theorems/small-weight-or-dyadic-metrizability.md).
If D holds, we already have at least one theorem. If W holds, the
splitting number exceeds $\aleph_1$, so both the uniformity number of
the meagre ideal and the dominating number do too. We get the
meagreness theorem and the Menger theorem for free.

That is the entire argument for the lower bounds. We had models in which
**D alone** holds and in which **just W, meagreness and Menger** hold.
For nonnegative weights, the nastiest choice is settled by comparing
one weight with a sum of three. The construction with D alone combines
an uncountable $Q$-set, a uniformising tower, a Souslin tree, small
meagre uniformity and the failure of the closed partition principle.
This last failure is why it has no path of the kind we started with.

At the other end the [short case split](topological-extremes.md#why-the-list-is-complete)
leaves seven incomparable lists. A list is maximal if gaining one
more theorem would cost at least one of the theorems on it.

| What we insist on, or give up | Maximal lists | Number of theorems in each |
|---|---:|---:|
| Keep the compactness theorem for small normal spaces from the first experiment | 1 | 10 |
| Give up that theorem and the cofinite path | 4 | 10 |
| Keep the cofinite path | 2 | 7 |

The middle four are a little square. Choose W or D. Independently,
choose whether every small Lindelöf space is Rothberger or every
metrizable Rothberger space is countable. Keep the same eight other
theorems in all four cases. The [Mathias, Mathias with Cohen, Hechler
and Laver constructions](topological-extremes.md#how-to-build-the-examples)
do this.

Here the detour paid off directly. We wanted every hereditarily
separable compact Hausdorff space to be perfectly normal in all four
models. Knowing the bounding number was large would have left a gap.
Work on the fourteen further questions had already taught us how to
[interleave the extra stages](topological-models/handoff.md#four-principles-in-one-iteration)
giving the point, free sequence and thin set principles needed for
that conclusion. We could use the joint constructions as they stood.

To see the cost of the path, recall that it rules out the Menger
theorem. That rules out W and the Hurewicz and Rothberger theorems
for small Lindelöf spaces. Losing Rothberger costs us the small normal
space compactness theorem and hence the Corson metrizability theorem.
Losing Hurewicz costs us both Borel's conjecture and the perfect
normality theorem. Of the eight laws left, the one about finding
$\beta\mathbb N$ in dyadic compacta requires CH, while the meagreness
theorem rules out CH. Both ways of taking seven are possible. If
the other laws are worth a point apiece, giving the path **four
points** brings both choices level with the five ten-theorem lists.

For equal weights I'd still recommend the open colouring construction
with Martin's axiom at $\aleph_1$ for theorems and the uniformising
tower construction for counterexamples. They have the same two powers
as our first pair. Neither recommendation needs a large cardinal
hypothesis. On the original ten they disagree eight times. We have
come back to the distinction between making topology bad and making
it different.

## Where I would stop

The [finite argument](../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/Extremes/Patterns.lean)
has a useful feature. Take **any** family of answer sets satisfying the
proved restrictions and containing the nine examples. Every member
is contained in one of the seven upper examples and contains one of
the two lower ones. The upper examples are mutually incomparable,
and so are the lower ones. That determines both frontiers for the
whole family. Any score that can only increase on gaining theorems
has a maximiser and a minimiser among these examples, even if it
rewards combinations of theorems in some elaborate way.

I would use this observation much earlier next time. Put the wishes
in writing. Find the most attractive lists that the known implications
still allow. Then ask what would realise those lists or rule them out.
An example or an impossibility proof strictly between established
extremes can still be wonderful mathematics. It can no longer change
the recommendation.

For the [longer list](topological-extremes.md#how-much-survives-on-the-longer-list)
there is a very concrete measure of the distance left. The uniformising
tower example gives one yes and 24 noes. The remaining questions ask
whether every completely normal compact Hausdorff space is sequentially
compact and whether every separable sequentially compact Hausdorff
compactum has size at most the continuum. Two more
counterexamples *in the same universe with those other answers* would
attain the lower bound of one there too. At the other end the rules
allow 19. Our comparison gives at least 15 in the open colouring model
and at least 16 under PFA from a supercompact. We do not know the sharp upper
bound from this work.

For the sixteen questions there is no such qualification left about
the scores. We can tell the topologist who cares about paths exactly
what it will cost to have one. That seems to me an excellent place
to stop.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
