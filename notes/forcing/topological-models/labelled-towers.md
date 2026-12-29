# Labelling the gaps of a tower

There are [two models](../../../lean/TopologyByExample/Forcing/OrbitUT/Model.lean)
with an uncountable $Q$-set and
$$
\mathfrak t=\aleph_1<\mathfrak s=\mathfrak b=
\operatorname{cov}(\mathcal M)=\mathfrak c=2^{\aleph_1}=\aleph_2
$$
in which a separable completely normal compact Hausdorff space has
uncountable tightness. One model has a Souslin tree. In the other there
are no Souslin trees and every perfectly normal compact Hausdorff space
is separable. This gives $¬C,L,¬J$ together. The [inseparable steps
models](../../../lean/TopologyByExample/Forcing/TightnessKept/TowerRows.lean)
give $J$ for both choices of the Souslin hypothesis with the same
cardinal values.

## What the labels do

Let $A_\xi$ for $\xi<\omega_1$ be infinite subsets of the integers,
strictly increasing modulo finite sets. Call $A_b\setminus A_a$ the
trace of $(a,b]$. Label the indices by distinct reals $x_\xi$ in
Cantor space forming a $Q$-set. The
[labelled tower principle](../../../lean/TopologyByExample/Theorems/LabelledTowers/Basic.lean)
asks that for every club we can thin it to a club $D$, adjoining zero,
and find two sequences of subsets of the integers. For each consecutive
pair $\gamma,\delta$ in $D$ they must do the following.

* On the trace of $(\gamma,\delta]$, membership in $H_n$ eventually
  agrees with bit $n$ of $x_\gamma$, for every $n$.
* For every $\gamma\le a<b\le\delta$, some $W_k$ almost contains the
  trace of $(a,b]$ and meets the traces on either side of it in the
  gap only finitely.

These same sequences work over all the gaps. Suppose $\mathfrak b>\aleph_1$.
The [reading lemma](../../../lean/TopologyByExample/Theorems/LabelledTowers/Read.lean)
allows us to replace the bit in the first test by any yes or no question
on the gaps. Indeed the sequence $y_m=(1_{H_n}(m))_n$ tends to
$x_\gamma$ along the trace of that gap. The $Q$-set and the bound on
its size give continuous functions to a discrete space eventually
taking the desired value at each label. For each gap and each sufficiently
late function this gives the correct value on $y_m$ for all sufficiently
large $m$ in the trace. A single eventual bound on the $\aleph_1$ rates
lets us increase the function index slowly enough to work on every trace.

Now consider two families of intervals avoiding the original club,
each interval disjoint from all intervals of the opposite family.
At each right endpoint retain the interval with least left endpoint.
It contains all the others there, so its trace almost contains theirs.
Each retained interval lies in a single gap.
For each $k$ and each side ask, separately
on each gap, whether $W_k$ selects a requested interval of that side.
Intersect the answer set with $W_k$. On the trace of a request some
test on its own side eventually succeeds, and each fixed test for
the other side eventually fails. Taking the [first successful
test](../../../lean/TopologyByExample/Theorems/LabelledTowers/Slots.lean),
breaking ties consistently, separates the two families of traces
modulo finite sets. This is precisely the
[interval separation](../../../lean/TopologyByExample/Forcing/Orthogonal/Normal.lean)
sufficient for complete normality of the tower compactification
$\gamma\mathbb N$. Its ordinal remainder witnesses uncountable tightness.

## Preparing all the branches

Use the [moving branch construction](orbit.md), but before forcing
with the first tree assign an infinite set $B_t$ to each node $t$
at a successor level. These sets [increase strictly along each
path](../../../lean/TopologyByExample/Forcing/OrbitStacks/Result.lean)
modulo finite sets. Traces on disjoint height intervals have finite
intersection, even on different branches. The same holds when the
two intervals have the same lower height but different lower nodes.

For this construction number the nodes by countable ordinals respecting
the ancestor order. At each step we have only countably many requirements.
Almost include the ancestor sets. For a new path above an ancestor $a$
and a disjoint old path, almost miss the old trace minus $B_a$.
Each ancestor set has finite intersection with each forbidden set.
For an ancestor below $a$ this follows from almost inclusion, and
above $a$ it follows by shortening the new path to end at that ancestor.
Taking the first applicable requirement at each integer
[interpolates](../../../lean/TopologyByExample/Forcing/OrbitStacks/Interpolate.lean)
between the families. Use an auxiliary increasing tower $U$ to bound
the old sets modulo finite sets at step $i$ by $U_i$. Restrict the
interpolant to $U_i$ and add $U_{i+1}\setminus U_i$ for a fresh infinite part.

Add one Cohen real $c$ and on the eventual generic branch take
$A_\xi=B_{t_\xi}\cap c$, where $t_\xi$ has height $\xi+1$.
The differences remain infinite. Use the moving $Q$-set as the labels.
Every final club includes a club from before the Cohen real by the
countable chain condition. Fix such a ground club and adjoin zero.
The [two types of tests](../../../lean/TopologyByExample/Forcing/OrbitGap/Jobs.lean)
can be specified using only ground objects.

* For each bit separate the whole gap traces whose lower nodes have
  that bit set from those with the bit clear. Opposite demands on
  the same gap come from distinct lower nodes.
* Within each gap number its subintervals injectively by integers.
  For each number separate the corresponding traces from the traces
  to their left and right, over all gaps and possible branches.

In each problem the two ground families are orthogonal. It suffices
to separate them after restricting to $c$. This avoids having to
predict either the final branch or the final club.

## Keeping the separation orders ccc

For [two orthogonal families](../../../lean/TopologyByExample/Forcing/OrbitSplit/Result.lean)
pass to orthogonal ideals containing them. By CH we can number pairs
of ideal members by countable ordinals in the ground model. A pair
$(X,Y)$ commits the separator to include $X\cap c$ and avoid $Y\cap c$.
Ignore a pair with a conflict on $c$. Extension enlarges both commitments.
Any prescribed member can be added on its side after deleting finitely
many points, by orthogonality. A generic filter therefore supplies
the desired separator.

Allow finitely many coordinates of such ground labels. The
[compatibility condition](../../../lean/TopologyByExample/Forcing/OrbitShield/Guard.lean)
requires that two conditions be compatible whenever at each coordinate
their cross intersections on $c$ are covered by the two self intersections.
Cross intersections before restriction are finite. This criterion
[keeps the product ccc](../../../lean/TopologyByExample/Forcing/OrbitShield/Swap.lean)
with any ground ccc order. From an uncountable family of pairs in
the Cohen extension take an uncountable ground subfamily. Below
a condition forcing its inclusion, thin so the positive labels
agree on all decided bits. Choose two members compatible in the
ground factor. Put zeros on the remaining cross intersections.
This forces compatibility in both factors.

The ground model records which triples of two conditions and an
integer pass the compatibility test at that integer for each possible
system of labels. This gives a [set of orders](../../../lean/TopologyByExample/Forcing/OrbitPool/Pool.lean)
in the Cohen extension, closed under products recoded on $\omega_1$.
Schedule every such order cofinally often in the finite support iteration
of length $\omega_2$. To keep the symmetries take copies pulled back
along the map sending a finite support array to the supremum of its
entries. Permuting the coordinates leaves this value fixed.

Keep the [product of each prefix](../../../lean/TopologyByExample/Forcing/OrbitReserve/Step.lean)
with each reserved order ccc. When a Souslin tree is wanted, include a
second tree as an extra factor throughout, starting with
[two trees with ccc product](../../../lean/TopologyByExample/Forcing/OrbitPair/Result.lean).
The ordinary stages preserve the products because their chain condition
survives the corresponding extensions. A reserved stage works by
closure under products. Omit the free set stages in the tree case.

In the other case use a proposed free set order only if its product
with every reserved order is ccc in the current extension. The
[required free set stages](../../../lean/TopologyByExample/Forcing/OrbitReserve/Free.lean)
pass this test. The requested relation and its translates at such a
stage stay thin in every full generic extension. Consequently the
proposed order remains ccc there. If its product with a reserved order
had an uncountable antichain, go to a later occurrence of that order.
One can [choose a generic filter](../../../lean/TopologyByExample/Forcing/OrbitVisit/Result.lean)
meeting the second coordinates of uncountably many members. Their
first coordinates are pairwise incompatible, contradicting the chain
condition in the full extension. Thus the free or bounded principle
still holds. It gives $L$ and rules out Souslin trees.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
