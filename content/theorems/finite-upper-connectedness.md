---
name: Connectedness in the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [result.ultraconnected]
  - [result.locally-path-connected]
status: lean
lean: TopologyByExample.FiniteUpper.spec
lean_proof: '⟨inferInstance, inferInstance⟩'
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) is
ultraconnected and locally path connected.

## Proof

For any $A,B\in H(X)$, every neighbourhood of $A\cup B$ contains both
$A$ and $B$. Thus a closed set containing either point contains their
union, so any two nonempty closed sets meet.

If $A,B\in\Box U$, their union lies there too. The path equal to $A$
before time $1/2$, to $A\cup B$ at time $1/2$ and to $B$ thereafter
is continuous by the same neighbourhood observation. Hence the boxes
form a basis of path connected sets. $\blacksquare$
