# When a reply can be made to survive

For the comparison in PR 3098, one point of the final intersection above the target can be enough.
Here is an exact test for the tactic of keeping a reply alive. This is an unconditional consequence
of the project's
[finite blockers](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Theorems/CompactBlockers.lean).

## 1. A selector with no memory

**Theorem.** For a nonempty compact space $Y$, without any separation axiom, these are equivalent.

1. No closed subspace of $Y$ maps continuously onto $2^{\mathbb N}$.
2. There is a single function $r$ on nonempty closed sets with $r(A)\in A$ such that $r(A_n)$ is
   eventually constant on every decreasing sequence of such sets.
3. There is a rule seeing $A_0,\ldots,A_n$ which, at least once in each play, outputs a point
   belonging to the final intersection. Even outputs outside $A_n$ are allowed.

From 2 the eventual value is in every set, proving 3. Conversely, given a continuous surjection
$f:D\to 2^{\mathbb N}$ on a closed subspace, start with $A_0=D$. At each step choose the next binary
digit opposite to the digit of the image of the rule's output, choosing either digit if the output
is outside $D$. Let $A_{n+1}$ be the preimage of the cylinder prescribed so far. These sets are
closed and nonempty, and every output is discarded immediately.

**Proof of 1 implies 2.** Give a subset $S$ rank at most $\alpha$ if there is a finite $F$ such that
every nonempty closed subset of $S$ disjoint from $F$ already has rank below $\alpha$. For ranked
sets fix one such $F(S)$ at the least rank. An unranked set contains an unranked closed subset
avoiding any prescribed finite set. Otherwise the ranks of the closed subsets avoiding it are
bounded and the set itself is ranked.

Every unranked closed set splits into two disjoint unranked closed subsets. Indeed if two unranked
closed subsets have ranked nonempty intersection, shrink one inside itself to an unranked closed set
avoiding the finite set for the intersection. This decreases the rank of the intersection unless it
is now empty. Continuing, we obtain disjoint sets in finitely many steps.

If splitting were impossible, all unranked closed subsets of the given set would therefore be closed
under finite intersections. By compactness they would have a common point, contradicting finite
avoidance. Repeated splitting gives a binary tree of closed sets. On the closed intersection of its
level unions, reading the branch gives a continuous map onto Cantor space. Each digit is given by a
clopen partition, and each branch has a point by compactness. This contradicts 1, so all subsets are
ranked.

Fix a well-order on subsets of $Y$. For each nonempty closed $A$, choose a superset $S(A)$ minimizing
$$
                 (\operatorname{rank}(S),\ \text{well-order index of } S)
$$
lexicographically. Then $A\cap F(S(A))\ne\varnothing$, since otherwise $A$ itself has smaller rank.
Choose $r(A)$ by a fixed choice function on this finite intersection. As $A$ decreases, eligible
supersets only increase, so the chosen pair eventually stabilizes. Once $S$ is fixed the finite
intersections stabilize too. This proves 2.

## 2. A single reply or all comparison points

**Application.** In an ambient space one can even forget the starting compact set. Well-order all
eligible compact carriers $Y$. Given $A$, use the first one in which $A$ is relatively closed. The
chosen carrier again stabilizes along closed restrictions. Play against any given winning strategy
at $d$, requiring the next set to lie in the move and replying with $r(A_n)$. The eventual value $y$
belongs to the intersection, and convergence to $d$ forces $d\le y$.

Even without W, play $X\setminus\downarrow r(A_n)$ next if $d\not\le r(A_n)$, and $X$ otherwise. The
eventual value must pass the comparison. This guarantees **one** point, assuming legal nonempty
refinements continue. It does not guarantee their existence.

Fewer than $\mathfrak c$ generators in $Y$ suffice for 1. A closed subspace is lower, and a map into
a $T_1$ space identifies comparable points, so the generators in its domain already cover its image.
With **countably** many generators the cycling argument gives the comparison at **every**
intersection point. The equivalence here concerns the reply tactic. A particular target may admit
other tactics even when 1 fails.

See
[StableReplies](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/StableReplies.lean),
[AvoidReplies](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/AvoidReplies.lean),
[Survival](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Survival.lean) and
[Comparison](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Comparison.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
