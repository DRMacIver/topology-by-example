---
name: 'Sequences approaching points in a quotient fan'
kind: transfer
operator: knaster-quotient
conditions: [arg1.nonempty]
clauses:
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.KnasterQuotient.sequence
---
## Statement

The [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) over a nonempty space has a convergent sequence
that is not eventually constant.

## Proof

Hold the label fixed and choose a sequence of distinct rational
heights converging to zero along one of the segments above an endpoint
of a complementary interval of the Cantor set. The images converge
to the corresponding foot and remain distinct. $\blacksquare$
