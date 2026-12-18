---
name: Sequentiality on the base of a double lower Vietoris extension
kind: transfer
operator: double-lower
clauses:
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.DoubleLower.sequential_of_extension
lean_proof: 'fun h ↦ @TopologyByExample.DoubleLower.sequential_of_extension X _ h'
---
## Statement

If the [double lower Vietoris extension](../operators/double-lower.md)
of $X$ is sequential, then so is $X$.

## Proof

The base copy of $X$ is closed, so every limit of a sequence in
that copy lies in it. Hence every sequentially closed subset of
the base is sequentially closed in the extension, and therefore
closed by sequentiality. $\blacksquare$
