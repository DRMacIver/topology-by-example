# What the pieces prove in ZFC

The following consequences of
[the choices chapter of #3098](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/monographs/wip/non-hausdorff-domain-theory/chapters/05a_scott_choices.tex)
require no W hypothesis. We use its pieces, anchors and viability as recalled in
[AnchorProof](AnchorProof.md).

## 1. Persistent open demands

Let $p$ be a piece in a Scott space, with compact carrier $P$, window $W$, bound $b$, and preceding
window $V$. Let $D_n$ be open sets each meeting every refinement of $p$. There is a strong anchor of
$p$ in $\bigcap_n D_n$.

Here are the inputs from #3098. One can refine any piece to its anchors. And for a fixed level $n$,
any refinement of $p$ has a further refinement on which every point satisfies the level-$n$
condition in the definition of strength for $p$. This is the lemma `refine_level`, before any
countability assumption on local bases.

Given any current refinement $q$, refine it to its anchors and pick one of these in $D_n$ by
persistence. Use the anchor property to refine $q$ inside $D_n$. Refine to anchors again, which are
also anchors of $p$. Now apply the level lemma. Iterating gives decreasing nonempty relatively
closed subsets of $P$. Compactness gives a point of the intersection, which meets every condition.

Taking all $D_n=X$ gives the existence of an unrequested strong anchor. In particular every viable
piece can acquire a fresh child as in the original construction. For a compatibility request one can
use the same argument if
$$
         P\cap H_K(d)\ \subseteq\ P\cap\bigcap_n D_n
                          \ \subseteq\ P\cap H_U(d)
$$
and $H_K(d)$ persists. Only this relative $G_\delta$ between the two traces is needed. See
[Anchors](../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Anchors.lean).

## 2. A singleton refinement or a map onto Cantor space

**Dichotomy.** Suppose also that the Scott space is $T_0$. At least one of the following holds.

* There is a refinement with singleton carrier $\{a\}$. The point $a$ is a strong anchor of $p$ for
  every preceding window simultaneously, and belongs to every persistent set, without any openness
  or cardinality restriction.
* For each $V$ and countable list of persistent opens $D_n$ there is a compact antichain of minimal
  points of $P$ mapping continuously onto $2^{\mathbb N}$, all strong anchors of $p$ for $V$ and all
  in $\bigcap_n D_n$.

**Proof.** For the singleton conclusion use that same refinement to witness all the anchor
conditions. All further refinements have the same singleton carrier. In a request from level $n$,
the requested point itself is in level $n+1$ and below $a$.

If an anchor $a$ is present in every refinement, there is a singleton refinement with the original
bound. Indeed, restricting the bound to any $w\in W\cap\downarrow b$ shows that $a\le w$, as needed
for the covering condition. If $y\in P$ and $y\le a$, then $y$ also stays in every refinement by
relative closedness. Shrink inside each neighbourhood of $a$ to see $a\le y$. By $T_0$, $y=a$. Thus
$P\cap\downarrow a=\{a\}$ is relatively closed.

Consequently if there is no singleton refinement, choose an anchor $a$ and a refinement omitting
$a$. Its carrier is relatively closed in $P$, so the anchor property gives a second, disjoint
refinement. The same splitting works in every refinement, since having a singleton refinement would
pass back to the original piece.

Form a binary tree. At each node of depth $n$, use §1 to impose $D_n$, the original anchor
condition, and the level-$n$ condition for $p$, then split in two. Intersect over all depths the
finite unions of the corresponding carriers. The result $F$ is relatively closed in $P$. Every point
of $F$ reads off a unique branch. Every branch occurs by compactness. The branch map is continuous,
since the finitely many traces at each level form a closed partition and hence are clopen in $F$.
All points of $F$ meet every demand.

Let $M$ be the minimal points of $F$. Every point of $F$ lies above a member of $M$, by compactness
for chains of principal ideals and Zorn's lemma. They are minimal in $P$ by relative closedness of
$F$. An open cover of $M$ by ambient opens covers $F$ by upperness, so $M$ is compact. The branch
map has equal values on comparable points because its target is $T_1$, hence still surjects on
restriction to $M$. This proves the second alternative. $\square$

**Consequence for the game.** Let $A\subseteq P\subseteq\uparrow A$. Every minimal point of $P$ lies
in $A$. Thus $|A|<\mathfrak c$ suffices for the singleton conclusion. In this case one can also
prepare a prescribed request at a given strong anchor. Inside the prescribed neighbourhood take a
refinement on which the request persists, by strength. Relative closedness means its generators can
still be taken from $A$. Refine to a singleton there, and every further refinement admits the
required strong mark. In particular the countable case in [the reply argument](Proof.md) allows an
even simpler solution when the sets really are pieces.

See [Pieces](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Pieces.lean),
[Branches](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Branches.lean) and
[Singletons](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Singletons.lean).

## 3. An obstruction to nonsobriety

**Theorem.** Let $X$ be an irreducible locally compact Scott dcpo with no greatest point. For every
nonempty open $V$, some nonempty open $O\subseteq V$ has the following property. Each $x\in O$ is an
upper bound of a compact antichain inside $V$ mapping continuously onto Cantor space.

Thus the antichain can be required below every sufficiently late term of any sequence converging to
every point, though it can depend on the term. The conclusion is a surjection. It need not give a
subspace homeomorphic to Cantor space.

**Proof.** Write $B(V)$ for the upper set of points admitting such an antichain below them. Suppose
its complement is dense. By Zorn extend $\{\varnothing,B(V)\}$ to a maximal family $\mathcal I$ of
upper sets closed under finite unions whose members each have dense complement. For any upper
$H\notin\mathcal I$ there exist $C\in\mathcal I$ and a nonempty open $U$ such that
$$
                               U\setminus C\subseteq H .
$$
Otherwise we could adjoin $H$ and its unions with members of $\mathcal I$.

Call $x$ essential if $\uparrow x$ contains such a difference. An essential point belongs to no
member $D$ of $\mathcal I$, since then $U\subseteq C\cup D$.

Recall that a piece is viable if $\uparrow(W\cap\downarrow w)\notin\mathcal I$ for every
$w\in W\cap\downarrow b$. The viable-piece lemma of #3098 gives one inside every nonempty open set
in a locally compact Scott space. Viability passes to refinements.

For a viable piece with carrier in $V$, there is a $w\in W\cap\downarrow b$ outside $B(V)$. Indeed
$\uparrow(W\cap\downarrow b)$ contains a difference $U\setminus C$ as above, and $C\cup B(V)$ misses
some point of $U$. Take $w$ below that point. Restrict the piece to bound $w$. The second
alternative of §2 is now impossible since $w\notin B(V)$. A singleton refinement gives an essential
point, since its upper cone contains the essential set $\uparrow(W\cap\downarrow b')$ for its new
bound $b'$.

As $V$ is dense open, we can do this in the intersection of $V$ with any nonempty open. Essential
points are therefore dense. In the irreducible case they are directed. Given two such points,
intersect their two witnessing open sets and take an essential point in the intersection. It avoids
both exceptional sets $C$, so is above both points. The supremum of this dense directed set is
greatest since its principal ideal is closed. This is a contradiction. Thus $B(V)$ contains a
nonempty open, which we may intersect with $V$. $\square$

**Two uses.**

1. In any locally compact $T_0$ Scott space with $X\setminus B(X)$ dense, take $V=X$. The
   construction of dense essential points still works. For dense opens $G_n$ and nonempty open $O$,
   start at an essential point in $O\cap G_0$. At each step take an essential point in the preceding
   witnessing $U$ intersected with $G_{n+1}$. It automatically avoids $C$, giving increasing
   choices.
2. A locally compact Scott dcpo in which no principal ideal contains such a compact antichain is
   sober. Apply the theorem inside each nonempty irreducible closed subspace. These subspaces
   inherit local compactness, directed completeness and the Scott topology. Their greatest points
   are generic. In the [thin CH example](SequentialScott/Thin.md) every upper cone is countable, so
   one cannot in general demand a common lower bound as well as an upper bound for the antichain.

See [Viable](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Viable.lean) and
[Cantor](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Cantor.lean). The conclusion
strengthens the size obstruction from the project's
[compact antichain theorem](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/ScottCompactAntichains.lean).

## 4. The obstruction at a single W point

There is also a local result with no irreducibility or directed completeness assumption. Let $x$ be
a winning point in a locally compact $T_0$ Scott space.

**Theorem.** For every neighbourhood $V$ of $x$, the trace filter of $x$ on the complement of $B(V)$
is countably generated. If $x$ has uncountable character, there are a set $D$ of size $\aleph_1$ and
a neighbourhood $U$ of $x$ such that, for **every** neighbourhood $V$ of $x$ and every countable
$R\subseteq U$,
$$
                       (V\cap D\cap B(V))\setminus\uparrow R
                              \ne\varnothing .                         \tag{1}
$$

In particular one can play against the given winning strategy at $x$ and obtain a legal play $y_n\to x$ with
$$
                 x\not\le y_n,\qquad y_i\not\le y_n\quad (i<n),
$$
and with $y_n$ above an entire compact antichain mapping onto Cantor space **inside the current
move**. Just intersect the move with $U$, use (1) with $R=\{x,y_0,\ldots,y_{n-1}\}$, and reply with
the point obtained.

We prove the local result by combining two arguments in the project,
[compact blockers](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/CompactBlockers.lean)
and
[approximation by finitely many predecessors](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/ScottCompactAntichains.lean).

**Finite transversals.** Take a compact space $M$ and a family of closed sets in it. Suppose every
sequence from the family has some point in infinitely many terms. Either finitely many points meet
all the sets, or some closed subspace of $M$ maps continuously onto Cantor space.

To see this, give a closed set rank $\alpha$ if this is the first stage at which some finite set
meets all its nonempty closed subsets not already ranked. The finite set is called a blocker. If all
closed sets have ranks and there is no finite transversal, choose successive members of the given
family missing the blockers of all finite intersections of earlier choices, including the empty
intersection $M$. For a point in infinitely many chosen sets take a finite intersection containing
it of least rank. Intersecting with a later set containing the point lowers that rank, a
contradiction.

An unranked closed set has an unranked closed subset avoiding any prescribed finite set, since all
the ranks that occur have a common ordinal bound. And an unranked closed set splits into two
disjoint unranked closed subsets. Indeed if two unranked closed subsets have ranked overlap, shrink
the first to avoid the blocker of the overlap. Repeat until disjoint, since the rank of any
surviving overlap strictly decreases. Otherwise the unranked closed subsets are closed under finite
intersections, so compactness gives a common point, contradicting finite avoidance. Binary splitting
now gives the Cantor surjection as in section 2.

**Finite approximation.** Let $A\cap B(V)=\varnothing$ and let $O$ be open with $x\in O\subseteq V$.
We claim there are a neighbourhood $W$ of $x$ and a finite $F\subseteq O$ with
$$
                              W\cap A\subseteq\uparrow F.
$$
Choose compact neighbourhoods $L\subseteq\operatorname{int}K\subseteq K\subseteq O$ and open
$x\in W\ll\operatorname{int}L$. By the Scott sequence lemma, finitely many representatives
$s\in W\cap A$ suffice so each $y\in W\cap A$ shares a predecessor in $\operatorname{int}L$ with
some $s$. Otherwise successively choose a point sharing none with the previous choices and use the
lemma.

For each representative $s$, take the compact antichain $M$ of minimal points in
$K\cap\downarrow s$. Apply the finite transversal result to the sets $M\cap\downarrow y$ for
$y\in L\cap\downarrow s$. In every sequence of such $y$'s, infinitely many have a common predecessor
in $\operatorname{int}K$, and we can go further down to $M$. A closed subspace of $M$ surjecting
onto Cantor space would put $s$ in $B(V)$. Thus a finite subset of $M$ covers $L\cap\downarrow s$
from below. Combining the finitely many answers proves the claim.

**Apply the trace lemma.** This finite approximation and [section 2 of the game argument](Proof.md)
give countable generation on the complement of $B(V)$. For the second assertion use reflection to
fix $D$ of size at most $\aleph_1$ on which the trace is not countably generated. It must be
uncountable by the trace lemma. By the countable approximation criterion, some neighbourhood $U$ of
$x$ has the property that no countable subset of $U$ covers $W\cap D$ from below for **any**
neighbourhood $W$ of $x$. For given $V,R$, apply finite approximation to
$O=\operatorname{int}(V\cap U)$, $A=X\setminus B(V)$. Obtain $W,F$ as above. Pick a point of
$W\cap V\cap D$ outside $\uparrow(F\cup R)$. It belongs to $B(V)$ as required.

See [Blockers](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Blockers.lean) and
[LocalCantor](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/LocalCantor.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
