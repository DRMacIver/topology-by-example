---
name: Metacompact δ-spaces are Rothberger
kind: implication
hypotheses: [delta-space, metacompact]
conclusion: rothberger
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.rothberger
lean_proof: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.rothberger h1 h2
---
## Statement

Every [metacompact](../properties/metacompact.md) space with the
[Gerlits–Nagy δ property](../properties/delta-space.md) is
[Rothberger](../properties/rothberger.md).

## Proof

The empty space is immediate. Otherwise take a sequence of open covers,
refine each to a point-finite open cover and index the rounds by pairs
$(n,i)\in\mathbb N^2$. For $n$ fixed, use the block of rounds $(n,i)$ with
$i<n$. Let $P_n(S)$ mean that $S$ can be covered by choosing one member of
each refinement in this block.

We show by induction on the number of rounds that coverability by such
a selection is determined by testing finite subsets. For a block of zero
rounds only the empty set is covered. For the induction step, suppose a
nonempty set $S$ cannot be covered, and fix $x\in S$. There are only finitely
many pairs consisting of a round and a member $U$ of its refinement containing
$x$. For each pair, the remaining rounds cannot cover $S\setminus U$,
so by induction some finite subset of $S\setminus U$ cannot be covered by
those rounds. Unite these finitely many obstructions and add $x$.
A selection covering this finite subset of $S$ would use one of the pairs
to cover $x$, leaving its obstruction to be covered by the remaining
rounds, a contradiction.

Each $P_n$ holds for the empty set. Every finite set of size $n$ lies in
an open set satisfying $P_n$, by assigning its points to different rounds
of the block and taking the union of the chosen neighbourhoods. The
[finite-test covering lemma](delta-cover-by-finite-tests.md)
gives $X=\bigcup_n A_n$ with $P_n(A_n)$ for all $n$. Use the corresponding
selections, choose arbitrarily in unused rounds and enlarge each chosen set
to a member of the original cover. $\blacksquare$
