---
name: Every second countable convergently strongly Choquet T₀ space is quasi-Polish
kind: implication
hypotheses: [second-countable, t0, convergently-strongly-choquet]
conclusion: quasi-polish
status: lean
lean: TopologyByExample.quasiPolish_of_convergent
references:
  - {source: de-brecht-quasi-polish, locator: "Theorem 51", note: "for nonempty spaces"}
---
## Statement

Every [second countable](../properties/second-countable.md) [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) [T₀](../properties/t0.md) space is [quasi-Polish](../properties/quasi-polish.md).

## Proof

Take a countable base $(B_n)$ and a convergent strategy. Build a tree whose root carries the empty history and the open region $X$. At depth $n$ with current region $W$, consider both choices $U=W$ and $U=W\cap B_n$. For each choice collect all $B_k$ contained in a reply to some legal mark in $U$. These cover $U$ because each reply is a neighbourhood of its mark. For each such $k$ retain one witnessing mark and form a child by appending this move to the history and taking $B_k$ as its region.

There are only countably many nodes and hence only countably many such covers. Apply the [cover criterion](quasi-metric-cover-criterion.md). Given a sequence satisfying its conditions, stay in regions eventually containing the sequence. Choose $U=W\cap B_n$ if the sequence is eventually in $B_n$, and $U=W$ otherwise. The cover condition gives a child whose region eventually contains the sequence.

This branch gives a legal play. Its limit belongs to every $B_n$ eventually containing the sequence by the choice at stage $n$. Conversely, each basic neighbourhood of the limit contains a move, which eventually contains the sequence. $\blacksquare$
