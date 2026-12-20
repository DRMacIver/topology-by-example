---
name: Induction on closed sets in a countably metacompact Lindelöf space
kind: general
concerns:
  properties: [countably-metacompact, lindelof]
status: lean
lean: TopologyByExample.closed_piece_induction
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md)
and [Lindelöf](../properties/lindelof.md). Throughout the induction, closed
means closed in $X$. Let $Q$ be a property
of closed sets satisfied by the empty set and by every closed set
covered by countably many closed sets satisfying $Q$.

Suppose that for every nonempty closed $A$ there is an open $W$
meeting $A$ with the following property. For any closed $F$ with
$F\cap A\subseteq W$, if every closed set contained in $F\setminus A$
has $Q$, then $F$ has $Q$.

Then $X$ has $Q$.

## Proof

Call an open set good if all closed subsets of $X$ contained in it
have $Q$. A chain of good sets has good union. Indeed, let $F$ be a
nonempty closed subset of $X$ contained in this union. By Lindelöfness
countably many
chain members $U_n$ cover $F$, with repetitions if necessary. The
closed sets $F\setminus\bigcup_{i\le n}U_i$ decrease to the empty
set. Take [open supersets](countably-metacompact-decreasing-closed-sets.md)
$G_n$ of them with empty intersection. Then the closed sets
$F\setminus G_n$ cover $F$, and each lies in the largest of
$U_0,\ldots,U_n$. Thus each has $Q$, giving $Q(F)$.

By Zorn's lemma take a maximal good open set $U$. If $A=X\setminus U$
is nonempty, choose $W$ as in the hypothesis. Each closed
$F\subseteq U\cup W$ satisfies $F\cap A\subseteq W$, and every
closed subset of $F\setminus A$ lies in $U$, so has $Q$. Thus $F$
has $Q$, making $U\cup W$ a strictly larger good set. This
contradiction proves $U=X$, and hence $Q(X)$. $\blacksquare$
