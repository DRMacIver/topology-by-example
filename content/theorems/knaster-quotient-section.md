---
name: 'The closed sections of a quotient fan'
kind: transfer
operator: knaster-quotient
clauses:
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.first-countable, arg1.first-countable]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.sequential, arg1.sequential]
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.KnasterQuotient.inherited
lean_proof: "TopologyByExample.KnasterQuotient.inherited"
---
## Statement

Complete normality, first countability, the Fréchet–Urysohn property,
sequentiality and countable tightness each pass from the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) to $X$.

## Proof

The sections away from the tip are closed copies of $X$.
All these properties are hereditary except possibly sequentiality.
A sequentially closed subset of a closed section is sequentially closed
in the whole space, so sequentiality passes to these sections as well. $\blacksquare$
