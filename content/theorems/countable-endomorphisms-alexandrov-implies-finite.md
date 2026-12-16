---
name: 'Alexandrov spaces with countably many self-maps'
kind: implication
hypotheses: [countable-endomorphisms, alexandrov]
conclusion: finite
status: lean
lean: TopologyByExample.CountableEndomorphisms.alexandrov
cross_ids:
  pi-base: [T000301]
---
## Statement

Every Alexandrov space with only countably many continuous self-maps is finite.

## Proof

Suppose the space is infinite. Indistinguishable points would give
uncountably many continuous maps into a pair, so specialization gives
a partial order. In an Alexandrov space the continuous self-maps are
exactly the monotone maps for this order.

By the infinite Ramsey theorem, a sequence of distinct points has an
increasing subsequence, a decreasing subsequence or an infinite antichain.
In the antichain case every subset of the antichain gives a distinct
upper set by upward closure. Map the upper set to the larger of two
comparable points and its complement to the smaller. If no distinct
points are comparable, all maps are monotone.

For the chain cases reverse the order if necessary to obtain a strictly
increasing sequence $a_n$. For each $x$ let $k$ be the least index with
$a_k\nleq x$, if one exists. Send $x$ to $a_{2k}$ or $a_{2k+1}$,
choosing independently for each $k$. Keep all upper bounds of the
sequence fixed. These maps are monotone,
and every positive $k$ occurs at $a_{k-1}$, giving uncountably many
choices.
$\blacksquare$
