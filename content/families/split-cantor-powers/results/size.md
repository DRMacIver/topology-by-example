---
name: 'Size of an infinite power'
when: [infinite]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.large_card
order: 7
---
## Statement

For infinite $I$, the power $X^I$ has cardinality $2^{|I|}$.

## Proof

The [cardinality of one factor](../values/cardinality-c.md)
is $2^{\aleph_0}$. Raising it to the power $|I|$ gives the result
since $\aleph_0\cdot |I|=|I|$. $\blacksquare$
