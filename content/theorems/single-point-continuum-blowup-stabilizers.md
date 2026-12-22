---
name: "Point stabilizers in the continuum single-point indiscrete blow-up"
kind: transfer
operator: single-point-continuum-blowup
clauses:
  - [result.nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.IndiscreteHomeo.blowUp_stabilizers
---
## Statement

The [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md) $\operatorname{BlowUp}_1^{\mathfrak c}(X)$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

If $X$ is empty there is nothing to prove. Otherwise, given a point $a$, choose two of the infinitely many points over the blown-up point that differ from $a$. Interchanging them and fixing all other points preserves every open set. It is a homeomorphism other than the identity which fixes $a$. $\blacksquare$
