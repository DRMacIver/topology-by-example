# What survives with countable tightness?

The [sequential example](SeqPacket/Proof.md) is already bisequential. It separates two questions
that coincide under first countability in
[#3098](https://github.com/DRMacIver/topology-by-example/pull/3098). One can make a sequence
converge to every prescribed point. Requiring its terms to increase in the specialization order can
still make the selection impossible.

Here $x\le y$ means $x\in\overline{\{y\}}$. We write $\uparrow A$ for saturation and $V\ll U$ for
the open-set way-below relation. Every open cover of $U$ has a finite subfamily covering $V$.

## Five equivalent properties

In **every core-compact Scott space** the following are equivalent.

1. Countable tightness.
2. Bisequentiality.
3. The strong Fréchet–Urysohn property, allowing choices from decreasing sets.
4. The Fréchet–Urysohn property.
5. Sequentiality.

No directed completeness is required. The implication from 1 to 2 even holds at a single point. The
[Lean proof](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Bisequential.lean) uses
the common predecessor lemma of [He and Zhang, Lemma 4.1](https://arxiv.org/abs/2610.17759) twice.

Let $p$ be an ultrafilter converging to $x$. Call $z$ good if some countable family of members of
$p$ generates a filter converging to $z$. It suffices to show that every open $O$ about $x$ contains
a good point. Indeed, countable tightness gives countably many good points whose closure contains
$x$. Unite the chosen families for those points. Every neighbourhood of $x$ contains an open one
meeting this countable set, so the combined family works for $x$.

Choose open neighbourhoods $W\ll V\ll O$ of $x$. Interpolate to get
$$
U_0=O,\qquad V\subseteq U_{i+1}\ll U_i .
$$
For each $i$, on a member of $p$ the following assertion holds of $t$.
$$
a\le t,\quad a\in U_{i+1}
\quad\Longrightarrow\quad
C_i(a)=\uparrow(U_i\cap\downarrow a)\in p .
$$
Indeed, call $a\in U_{i+1}$ bad when $C_i(a)\notin p$. Choose finitely many bad representatives such
that each bad point shares a predecessor in $U_i$ with one of them. If no such finite list exists we
can recursively choose a sequence with no two sharing a predecessor in $U_i$, contradicting the
lemma. Avoid the finitely many $C_i$'s of the representatives.

Pick $t_n\in W$ satisfying these assertions through $i=n$. Some $y\in V$ lies below infinitely many
$t_n$. Inside $\downarrow y$ choose a minimal closed $M$ meeting every $U_i$. Zorn's lemma applies
because if a decreasing chain has intersection missing $U_i$, the open complements cover $U_i$, so
one of them covers $U_{i+1}$.

Now $B_i=\uparrow(U_i\cap M)$ belongs to $p$. Take $a\in M\cap U_{i+1}$ and $n\ge i$ with
$y\le t_n$. Then $C_i(a)\in p$ and $C_i(a)\subseteq B_i$ since $M$ is lower. Every open set meeting
$M$ contains some $B_i$, by minimality of $M$. Thus any point of $M\cap O$ is good. This use of a
minimal *closed set* avoids assuming sobriety.

For 2 to 3, extend the neighbourhood filter together with the decreasing sets to an ultrafilter.
Intersect the $n$-th set with the $n$-th member of a decreasing countable base for the intermediate
filter. The other implications are general. See
[the equivalences](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Equivalences.lean).

## Three ways to recover part of the order argument

* **Finite approximants.** Suppose each open $U$ about $x$ contains a finite $F$ with $\uparrow F$ a
  neighbourhood of $x$. With countable tightness and decreasing $A_n$ accumulating at $x$, one can
  choose $a_n\in A_n$ and increasing $d_n\le a_n$ with both sequences tending to $x$. The
  [proof](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Finite.lean) finds a
  directed set accumulating at $x$ whose members have successors in every row. Countable tightness
  then suffices. Scott spaces with a compact-open basis have the required approximants.
* **Well-filteredness.** In any well-filtered bisequential space every irreducible closed set $F$
  has a generic point. Extend the traces on $F$ of all the opens meeting $F$ to an ultrafilter.
  Choose a sequence in $F$ converging to two prescribed points of $F$ and to each of its own terms.
  At step $n$ use the first $n$ tests for the prescribed points and the previous terms. Every tail
  is compact, as it contains a limit. Well-filteredness gives a point of $F$ in every saturated
  tail, hence above the two points. Apply well-filteredness again to the principal upper sets of
  this directed $F$. See
  [the simultaneous selection argument](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Filtered.lean).
* **Noetherianity.** In a Noetherian Scott space, countable tightness at $x$ implies countable
  character there. For finite $T$ let $H(T)$ consist of the upper bounds of all common predecessors
  of $T$. For every countable $D$ and every $a$ there is finite $T\subseteq D\cap\uparrow a$ with
  $D\cap\uparrow a\subseteq H(T)\subseteq\uparrow a$. Indeed, intersecting the principal ideals of
  $D\cap\uparrow a$ reduces to a finite intersection. Every open $U$ is finitely generated as an
  upper set by compactness and the Scott lower-bound lemma. Hence some finite union $E$ of these
  hulls satisfies $D\cap U\subseteq E\subseteq U$. Build $D$ in countably many steps, adding a
  countable witness to $x\in\overline{X\setminus E}$ whenever a finite union formed so far fails to
  be a neighbourhood. For open $U$ containing $x$ the resulting $E$ must be a neighbourhood, since
  otherwise its witness meets $U$. These countably many tests give a base. See
  [the proof](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Noetherian.lean).

## Coherence and local compactness

**Every coherent core-compact Fréchet–Urysohn $d$-space is locally compact.** The topology need not
be Scott. Here the project’s criterion reduces the problem to an ultrafilter $p$ whose nonempty set
$D$ of limits does not belong to $p$. We need a greatest member of $D$. As $D$ is closed and the
space is a $d$-space, Zorn gives a maximal $x\in D$.

We use two observations.

1. If $S\subseteq X\setminus D$ and $v\in\overline{S\cap C}$ for every closed $C\in p$, we can
   choose a sequence in $S$ tending to $v$ with **none of its terms a cluster point**. For each
   $t\in S$ fix a closed member of $p$ missing $t$. Recursively choose rows converging to $v$,
   requiring row $n$ to lie in the closed sets for the first $n$ entries of the first $n$ rows
   already chosen. Use strong Fréchet selection on the decreasing unions of rows with index at least
   $n$. Every selected term has a neighbourhood eventually avoided. Strong selection here follows
   from the project's strong fan tightness theorem and the Fréchet assumption. See
   [Selecting](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Selecting.lean).
2. If such a sequence lies in a closed $C$ and tends to both $v$ and $w$, then $C$ contains a common
   upper bound. Intersect $C$ with the two saturations of the range together with $v$ and with $w$,
   respectively. Coherence gives a compact set containing the sequence. A cluster point there cannot
   be above any term, so it is above both limits. See
   [Upper](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Upper.lean).

Take $y\in D$, closed $C\in p$ and open $U\ni y$. Choose an open neighbourhood $V\ll U$ of $y$. Use
observation 1 at $x$ with $S=(C\cap V)\setminus D\in p$. The resulting sequence has a cluster point
in $U$. By strong selection on its tails, pass to terms with indices tending to infinity converging
also to that point. Observation 2 now puts a point of $C\cap\uparrow x$ in $U$.

If $y\not\le x$, the compact $\uparrow x\cap\uparrow y$ misses $D$ by maximality, so a closed
$C\in p$ misses that compact set. Use observation 1 again, this time at $y$ with
$$
S=(C\cap\uparrow x)\setminus\downarrow x.
$$
Maximality puts $S$ outside $D$. The preceding paragraph applied to $C$ intersected with any further
closed member of $p$, and to neighbourhoods avoiding $\downarrow x$, gives exactly the required
closure condition. The new sequence already tends to $x$ since all its terms are above $x$.
Observation 2 contradicts the choice of $C$. Thus $y\le x$, as required. See
[Local](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Local.lean).

## Strong selection still falls short of a W strategy

Let $D$ be the double arrow, with projection $\pi$ onto the unit interval and $t^-<t^+$ its jump
over each interior $t$. Give the two copies in $P=D\times D^{\mathrm{op}}$ the upper topologies.
This is the [split pair](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Pair.lean)
used in the project. It is first countable and compact, with a compact-open basis from the jumps. It
is a coherent Scott dcpo. The diagonal $K$ is compact as a continuous image of the double arrow with
its order topology.

[Adjoin a point](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Extension.lean) $z$
whose open neighbourhoods are $\{z\}\cup U$ with $U$ open in $P$ containing $K$. The old open sets
stay open. The extension is a compact coherent sober Scott dcpo with a compact-open basis. Countable
tightness follows by choosing countably many witnesses at an old point of $K$ whenever the closure
of a set of old points contains $z$. The equivalences above give strong Fréchet selection.

Choose interior $r_n$ with every tail dense. Each row
$$
A_n=\{(a,r_n^-):\pi(a)<r_n\}
$$
accumulates at $z$, as it approaches the corresponding diagonal point. For any choice
$(a_n,r_n^-)\in A_n$, each tail union of the intervals $(\pi(a_n),r_n)$ is open dense. Baire gives
an interior $t$ lying in infinitely many of them. Then
$$
\{z\}\cup\{(u,v):u>t^-\ \text{or}\ v<t^+\}
$$
is a neighbourhood missing infinitely many choices. Thus **strict** Fréchet selection, which allows
arbitrary rows, fails. A W strategy would give a transversal by asking for the $n$-th reply in
$A_n$. See
[the intervals](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Intervals.lean) and
[the games](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Games.lean).

## The Smyth powerdomain

For locally compact $X$, its Smyth powerdomain of nonempty compact saturated sets with the upper
Vietoris topology is countably tight iff it is sequential iff it is first countable. All three are
equivalent to every compact $K\subseteq X$ having a countable outer neighbourhood base. For nonempty
$K$, its saturation lies in the closure of the compact saturated neighbourhoods of $K$. Countable
tightness chooses a countable family of these refining every neighbourhood. Conversely, boxes on
outer bases give point bases.

The split pair $P$ has convergent strong Choquet play and so does its Smyth powerdomain. The
diagonal has no countable outer base by the example above, hence the latter space is not sequential.
See [Smyth](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Smyth.lean).

For the [tower lattices](Expanded.md), consider the compact set at height one with no root entry.
Every neighbourhood contains all but finitely many of the full trees labelled by a single ordinal,
yet each can be excluded separately. This gives the
[powerdomain version](../../../lean/TopologyByExample/Theorems/ScottGames/Convergence/Targets.lean)
of the universal equivalence. The assertion that all locally compact Scott W dcpos are sober is
equivalent to countable tightness of the Smyth powerdomain for all first-countable locally compact
Scott complete lattices whose patch is first countable, ccc and Corson compact.

The [trial calculation](studyConvergence/Study.md) gives the resulting counts for the Scott part of the study.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
