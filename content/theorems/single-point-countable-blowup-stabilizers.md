---
name: "Point stabilizers in the countable single-point indiscrete blow-up"
kind: transfer
operator: single-point-countable-blowup
clauses:
  - [result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.IndiscreteHomeo.blowUp_stabilizers
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

If $X$ is empty there is nothing to prove. Otherwise, given a point $a$, choose two of the infinitely many points over the blown-up point that differ from $a$. Interchanging them and fixing all other points preserves every open set. It is a homeomorphism other than the identity which fixes $a$. $\blacksquare$
