---
name: 'Extending the group without mixing the two sets'
order: 18
status: lean
lean: TopologyByExample.VerticalBernstein.adjoin
---
## Statement

Let $G$ be a countable admissible group and $P,Q$ disjoint countable
sets with $Q$ invariant under $G$. In the
[countable requirements lemma](requirements.md), assume that both
ends of every legal pair belong to $P$. The resulting motion $f$
can be required to make $\langle G,f\rangle$ admissible with no
element sending a point of $P$ into $Q$.

## Proof

For every $p\in P$, $q\in Q$ and [word](words.md), require that the
word sends $p$ to a point different from $q$. This is open by
continuity of composition, inversion and evaluation. The initial
old motion takes $p$ outside $Q$ and the remaining trajectory
[can be kept outside](avoidance.md). Thus the condition can be met
densely with the table fixed. The temporary extra pairs used in
finding a motion can be discarded, since the test is open.

For every reduced word with variable steps require variation of the
first coordinate on $B$, except in the restricted case with vertical
initial motion. This is open, as witnessed by two points of $B$,
and [attainable densely](variation.md). In the excepted case drop
the initial motion and first signed occurrence of $f$. They are
vertical and map $B$ onto itself. By induction the remaining word
is vertical or has the required variation. Either conclusion passes
to the whole word. The base case, an old motion, uses admissibility
of $G$. All these tests together are countable. $\blacksquare$
