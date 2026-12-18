---
name: 'Dispersion in a quotient fan'
kind: transfer
operator: knaster-quotient
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
status: lean
lean: TopologyByExample.KnasterQuotient.dispersion
lean_proof: "fun _ ↦ TopologyByExample.KnasterQuotient.dispersion"
---
## Statement

For nonempty totally disconnected $X$, the tip of the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) is a dispersion point.

## Proof

The copies of the [connected fan](../spaces/knaster-kuratowski-fan/connected.md)
are continuous images of it and have the tip in common. Their union is
therefore connected. Removing the tip leaves the product of $X$ with the
[totally disconnected punctured fan](../spaces/knaster-kuratowski-fan/results/dispersion-point.md).
Projection onto the two factors shows that every connected subset is a singleton
or empty. $\blacksquare$
