---
name: A marked sum with nonisolated marks fails countable fan tightness
kind: general
concerns: {properties: [countable-fan-tightness, t1]}
status: lean
lean: TopologyByExample.SectionSum.not_fan
---
## Statement

Consider the [marked sum](section-sum-density.md) of copies of a [$T_1$](../properties/t1.md) space $K$ over a free ultrafilter on $\mathbb N$. If the mark $a_i$ in each row $i$ is nonisolated, the sum fails [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

For each $n$ let $A_n$ consist of the nonmarks in rows $i\ge n$. Every nonempty open set contains marks in an ultrafilter-large set of rows. In one such row with $i\ge n$, its trace is open and contains the nonisolated mark. Thus it meets $A_n$.

Choose arbitrary finite $B_n\subseteq A_n$. The union $B$ meets row $i$ only through $B_0,\ldots,B_i$, so its trace there is finite and closed. Its complement is open in the ordinary disjoint sum and contains every mark, so is open in the marked sum. No mark lies in the closure of $B$, although all lie in the closure of every $A_n$. $\blacksquare$
