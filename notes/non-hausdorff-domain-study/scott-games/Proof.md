# The W-space question for Scott dcpos

**The answer depends on set theory.** Assume $\mathrm{MA}(\aleph_1)$. At each point of a
core-compact Scott space where the neighbourhood player wins, the point has countable character.
This applies before assuming directed completeness or even $T_0$. Consequently the whole argument of
[PR 3098](https://github.com/DRMacIver/topology-by-example/pull/3098) applies to locally compact
Scott W-spaces. In the opposite direction, the existence of a Luzin set gives a locally compact
Scott W dcpo with a sequence converging to every point and a decreasing sequence of dense open sets
of empty intersection. Its whole space is irreducible and has no generic point.

Thus, relative to the consistency of ZFC, each of the following assertions for locally compact Scott
W dcpos is independent of ZFC.

* Every such space is sober.
* Every such space is Baire.
* Given dense opens $G_n$ and a nonempty open $O$, there are $x_n\in G_n$ with $x_0\in O$ and
  $x_n\le x_{n+1}$.
* Every such space is first countable.

**All four universal statements are equivalent over ZFC.** They are even equivalent to countable
character at any single winning point of any core-compact Scott space. The
[converse proof](Equivalence.md) converts one failure of countable character into new spaces
defeating sobriety, the five selection and passage steps of the PR, and first countability even in a
compact coherent sober Baire locally compact Scott complete lattice. This is a construction of other
spaces, so no pointwise converse is asserted.

The positive and negative hypotheses can both be used with $\mathfrak c=2^{\aleph_1}=\aleph_2$. CH
also suffices for all the negative answers.

[Construction.md](Construction.md) gives the example from a Luzin set.
[Thin.md](SequentialScott/Thin.md) gives a shorter alternative under CH, using the project's space
of He. [AnchorProof.md](AnchorProof.md) deals with the actual pieces and trees, including the case
in which the neighbourhood player sees the whole preceding sequence of refinements.
[Cantor.md](Cantor.md) gives unconditional consequences of the piece argument.
[Survivors.md](Survivors.md) characterizes when the replies can be made to stabilize.
[HeCardinal.md](HeCardinal.md) weakens the negative hypothesis. [Patch.md](Patch.md) treats compact
targets and Hausdorff reformulations.

**After PR 3112.** Its assertion that every first-countable locally compact Scott dcpo admits a
convergent strong Choquet strategy is [equivalent over ZFC](Expanded.md) to all four statements
above. Adding W to its 27-property study gives
[2,200 unconditional profiles and 32 independent profiles](study3112/Study.md). Each of the latter
is individually equivalent to the existence of a nonsober locally compact Scott W dcpo.

## 1. What a point strategy buys

Use $x\le y$ if $x\in\overline{\{y\}}$. Every open set is upper. At a fixed target $x$, the
neighbourhood player specifies $u(h)\in\mathcal N(x)$ for each finite sequence of replies $h$. A
play $z$ is legal if $z_n\in u(z\upharpoonright n)$. The player wins when every legal play converges
to $x$. This is
[the project's game](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/PointGames.lean).
The target stays fixed throughout a play.

**Trace lemma.** A win at $x$ gives a table $u$ of neighbourhoods such that
$$
 \forall D\subseteq X\ \forall V\in\mathcal N(x)\ \exists h\in D^{<\omega},
 \qquad u(h)\cap D\subseteq V.                                      \tag{1}
$$
Otherwise play from $D$ outside $V$ at every turn. Even a strategy forcing the play to visit each
neighbourhood once suffices for (1). The histories in (1) need not be legal.

**Countable replies.** Conversely (1) permits the opponent to play an arbitrary countable set at
each turn. We can force the whole reply eventually into each neighbourhood. Fix enumerations of the
reply sets, adding $x$ as a harmless default for empty sets. At turn $n$, intersect the moves $u(h)$
over all histories of length at most $n$ drawn, in any order and with repetitions, from the first
$n$ points in each of the $n$ earlier lists. There are finitely many such histories. For a completed
play let $D$ be all the listed points. Given $V$, take $h$ from (1). Every sufficiently late move
includes the restriction $u(h)$, and each point listed for that turn belongs to that move and to
$D$. This proves the claim. Restriction to singletons recovers the point game.

In fact a reply $K$ may be arbitrarily large if there is a countable $D_K\subseteq K$ with
$K\subseteq\uparrow D_K$. Use the list for $D_K$. For an open $V$, having the generators inside $V$
puts all of $K$ inside $V$.

**The next cardinal.** Allow up to $\aleph_1$ points in a reply. A win is now equivalent to
countable character at $x$, in *every* space. It suffices that for each neighbourhood some entire
reply be contained in it. In fact, for any $D$ of size at most $\aleph_1$, reply at every turn with
all the points of the current move that are in $D$, adding $x$ if necessary. The traces of the moves
then give a countable basis on $D$. The following reflection argument finishes the proof, since the
strategy also works against singletons.

**Reflection.** Under (1), failure of countable character at $x$ is witnessed on a set of size at
most $\aleph_1$. At each $\alpha<\omega_1$ the points chosen so far form a countable set $D_\alpha$.
Some neighbourhood $V_\alpha$ contains no whole move $u(h)$ with $h$ from $D_\alpha$, since there
are only countably many such moves. For each such history add one point from
$u(h)\setminus V_\alpha$. Let $D$ be the eventual union. If there were a countable basis on $D$,
refine each member to $u(h)\cap D$ by (1). The resulting countably many histories all use points
from one $D_\alpha$. Their moves fail to refine $V_\alpha$ even on $D$, by the very witnesses added
at that stage.

Here and below a basis on $D$ means a basis of the trace filter $\mathcal N(x)|_D$, allowing
$x\notin D$. For the converse implication in the game, use a decreasing countable basis
independently of play. The same equivalence with countable character holds for arbitrary compact
replies in a locally compact space. Just reply with a compact neighbourhood of $x$ inside each move.

See [Traces](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Traces.lean),
[Reflection](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Reflection.lean),
[Batches](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Batches.lean) and
[Threshold](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Threshold.lean).

## 2. How to build a base using only countably many replies

Fix $D\subseteq X$. Suppose that for every neighbourhood $M$ of $x$ there is a neighbourhood $K$ of
$x$ and a countable set $R_M\subseteq M$ such that
$$
                         D\cap K\subseteq\uparrow R_M.              \tag{2}
$$
Together with (1) this gives a countable basis on $D$.

For each finite history $h$ choose $K_h,R_h$ as in (2) for $M=u(h)$. Start with the empty set,
include $R_h$ for all histories on the current set, and repeat countably often. The resulting
countable set $R$ contains $R_h$ for every history on $R$, including the empty one. To refine an
open neighbourhood $V$, use (1) on $R$ to find $h$ with $u(h)\cap R\subseteq V$. Then
$R_h\subseteq V$ and hence $K_h\cap D\subseteq V$, by upperness. The countably many $K_h\cap D$
work. The auxiliary replies may be outside $D$.

**ZFC consequence.** A W point is first countable if there are local approximations from below by
countably many points as in (2) with $D=X$. This includes C-spaces and Scott spaces with a
compact-open basis. In the latter case a compact open $K$ is generated by finitely many points. Each
point of $K$ lies above a minimal point of $K$, by compactness applied to decreasing chains of
principal ideals and Zorn's lemma. Select one representative per minimal equivalence class. If
infinitely many remain, take a sequence without repetition. The Scott sequence lemma below applied
to $K\ll K$ contradicts minimality. This proof also works for the specialization preorder before
taking the $T_0$ quotient.

The same argument diagnoses a failure in any locally compact space. At a W point of uncountable
character there are a compact neighbourhood $K$, an open $U\supseteq K$ and at most $\aleph_1$
points in $K$ that no countably many points of $U$ cover from below. Otherwise use reflection and
(2). See
[CompactOpen](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/CompactOpen.lean) and
[Positive](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Positive.lean).

## 3. Where Martin's axiom enters

For $U$ open write $K\ll U$ when $K\subseteq U$ and every open cover of $U$ has a finite subfamily
covering $K$. The input from Scott topology is the
[lower-bound lemma](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/CoherentLocalScottBounds.lean)
of He and Zhang, Lemma 4.1 in [arXiv:2610.17759](https://arxiv.org/abs/2610.17759), in the form used
by the project.

> If $K\ll U$ in a Scott space, every sequence in $K$ has an infinite subsequence with a common
predecessor in $U$.

Core-compactness provides, inside each open neighbourhood, a smaller open neighbourhood way below
it. It also gives interpolation. Here $\mathrm{MA}(\aleph_1)$ says that in a ccc forcing a filter
can meet any given family of at most $\aleph_1$ dense sets.

**Covering lemma.** In a core-compact Scott space assume $K\ll U$. Given $f:I\to K$, with
$|I|\le\aleph_1$, under $\mathrm{MA}(\aleph_1)$ there are countably many points in $U$ whose upper
cones cover $f[I]$.

The empty family is trivial. Otherwise interpolate to get opens
$$
             K\ll V_0\ll V_1\ll\cdots\ll L\ll U,
$$
with each $V_i\ll L$. Put $W=\bigcup_n V_n$. Thus $V_n\ll W$ and $W\ll U$. We reserve these two uses
of the way-below relation for different parts of the argument.

A condition is a finite subset of $\mathbb N\times I$. The points assigned to each colour must have
a common predecessor in $W$. Stronger conditions add pairs. A point may receive several colours.
Requiring a particular $i$ to have some colour is dense, since a fresh colour always works.

**The chain condition.** Group conditions by two natural numbers $m,k$. All colours used are less
than $m$, and witnesses for each of the first $m$ colours can be taken in $V_k$. For an infinite
list of distinct conditions in one such part, pick witnesses. Thin to an infinite sublist on which
the witnesses for colour zero have a common predecessor in $W$, using $V_k\ll W$. Repeat for each of
the finitely many colours. The union of any two surviving conditions is then a condition. So each
part has only finite antichains and the forcing is ccc.

**Reading the filter.** Apply $\mathrm{MA}(\aleph_1)$ to the dense requirements indexed by $I$. At
each colour, the closed principal ideals of the corresponding values of $f$ have the finite
intersection property inside $W$, by directedness of the filter. They meet jointly inside $U$.
Otherwise their open complements cover $U$, and $W\ll U$ would give a finite contradiction. One such
predecessor per colour proves the lemma.

Only the indicated instance of Martin's axiom, for this countable union of parts having no infinite
antichain, has been used. See
[Colours](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Colours.lean) and
[Covers](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Covers.lean).

**Conclusion.** For a set $D$ of size at most $\aleph_1$ and a move $M$, take $K$ a neighbourhood of
$x$ way below $\operatorname{int}M$, by core-compactness. Apply the lemma to $D\cap K$. We have (2)
on every such $D$. Reflection gives countable character. In a W-space we can now take ordinary
decreasing bases at all points, so
[the original theorem](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/FirstCountableScottSobriety.lean)
gives increasing choices under local compactness. Directed completeness gives the Baire property
also in every closed subspace, and sobriety.

## 4. Why an adaptive move does not give the order

At [strong selection](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/monographs/wip/non-hausdorff-domain-theory/chapters/05a_scott_choices.tex#L262)
and again at
[the next dense open](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/monographs/wip/non-hausdorff-domain-theory/chapters/05a_scott_choices.tex#L398),
a lower point $d$ has to stay below an intersection point of successive pieces. With decreasing
neighbourhood bases the pieces can be made small in every neighbourhood of $d$. For a winning
strategy, the sequence of replies converges to $d$, even automatically if the marks are above $d$.

Let $K_0$ be compact, $K_{n+1}$ relatively closed in $K_n$, and all $K_n$ nonempty. Write
$F=\bigcap_n K_n$. The exact comparison used by the basis argument is
$$
   F\subseteq\uparrow d
   \quad\Longleftrightarrow\quad
   \forall U\in\mathcal N(d),\ K_n\subseteq U\ \text{eventually}.
$$
For an open $U$, failure on the right leaves a nested sequence of nonempty $K_n\setminus U$,
relatively closed in $K_0$. By compactness their intersection is nonempty. The reverse direction
follows from the definition of specialization. A sequence of marks in the sets gives no such upper
convergence.

**A direct substitution that works.** Suppose $K_0$ is covered from below by
$a_0,a_1,\ldots\in K_0$. Use the *given* winning strategy at $d$. At turn $n$ require the next set
to lie inside the move, and reply with the scheduled generator if it still belongs to the set,
otherwise any member. Schedule each generator infinitely often. For $y\in F$ choose $a_j\le y$.
Relative closedness keeps $a_j$ in every set, so the play returns to $a_j$ infinitely often.
Convergence forces $d\le a_j\le y$. This uses the ability to choose the replies, which the
prescribed marks need not have. See
[Replies](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Replies.lean).

**A small obstruction under CH.** In the [thin example](SequentialScott/Thin.md) start with any $b$,
take $m_0=b>m_1>\cdots$ at heights bounded below by a rational $t$ strictly below them, and take a
label $d$ at height $t$ below all the marks. Such labels exist by the parameter limit for the
increasing upper sets $\uparrow m_n$. Fix all this before seeing a strategy. The upper cone of $d$
is countable. The moves on all histories from this cone and any prescribed countable auxiliary pool
are countably many. A later label $y$ with the same strict upper set as $d$ passes all those tests
but is incomparable with $d$. Indeed choose its rank above all the finitely excluded points in the
countably many basic tests, and above $d$'s rank.

Put $K_n=\{y\}\cup\{m_j:j\ge n\}$. Each is compact with least point $y$, and
$K_n=K_0\cap\downarrow m_n$. Even $K_0$ fits every indicated move, but $F=\{y\}$. In this example
replying with $y$ would expose the problem immediately. The
[Lean proof](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Intersection.lean) uses
general compact sets. The [actual tree example](AnchorProof.md) goes further. It defeats every reply
selector, even one seeing the entire current refinement, and even permits moves chosen using the
full past sequence of compact sets. There no point of the nonempty intersection lies above $d$.

## 5. Set theory and verification

The existence of a Luzin set follows from CH by enumerating a cofinal family of meagre sets and
choosing the next real outside the earlier sets and reals. For a comparison at the same cardinal
arithmetic use
[the project's two consistency witnesses](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Axioms/Independence/TopologicalAlternatives.lean).
The positive one gives $\mathrm{MA}(\aleph_1)$. The Sacks witness gives a Luzin set. Both have
$\mathfrak c=2^{\aleph_1}=\aleph_2$. Use the explicit one-cardinal axiom on the positive side. The
usual formulation of MA for fewer than continuum many dense sets is compatible with CH.

The files [Split](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Split.lean),
[Outcomes](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Outcomes.lean),
[Whole](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Whole.lean) and
[Sums](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Sums.lean) connect the Lean
implications to those witnesses. The consistency argument uses the interpretation of the
mathematical implications in models of set theory. The project certificates concern the hypotheses.
The construction does not mechanically translate the new topological sentences and Lean proofs into
first-order proofs in ZFC.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
