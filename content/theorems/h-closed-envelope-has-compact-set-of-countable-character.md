---
name: 'A compact open level of the refined Stone–Čech product'
kind: transfer
operator: h-closed-envelope
clauses:
  - [result.has-compact-set-of-countable-character]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.HClosedEnvelope.hasCompactSetOfCountableCharacter
---
## Statement

For nonempty $X$, the [refined Stone–Čech product](../operators/h-closed-envelope.md)
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

The level $\beta X\times\{0\}$ is open and nonempty. It lies entirely
in the set declared open, so retains its compact topology. The level
itself is an outer base with one member. $\blacksquare$
