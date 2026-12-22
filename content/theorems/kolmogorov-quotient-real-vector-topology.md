---
name: Kolmogorov quotients of real topological vector spaces
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.real-tvs-topology, result.real-tvs-topology]
status: lean
lean: TopologyByExample.VectorRecognition.quotient_vector
lean_proof: "fun _ ↦ TopologyByExample.VectorRecognition.quotient_vector"
---
## Statement

If $X$ [has a real TVS topology](../properties/real-tvs-topology.md), so does its [Kolmogorov
quotient](../operators/kolmogorov-quotient.md).

## Proof

Fix a real vector space structure on $X$ with continuous operations. If $x$ and $x'$ lie in the same
open sets, and so do $y$ and $y'$, then $(x,y)$ and $(x',y')$ lie in the same open subsets of
$X\times X$. Continuity of addition shows that $x+y$ and $x'+y'$ lie in the same open sets. Likewise
$tx$ and $tx'$ lie in the same open sets for every real $t$. The operations therefore induce a real
vector space structure on the quotient, for which the quotient map $q$ is linear.

The map $q$ is open, continuous and surjective, so $q\times q$ and $\mathrm{id}_{\mathbb R}\times q$
are open and continuous surjections, and hence quotient maps. The operations on the quotient are
continuous because their compositions with these maps are $q(x+y)$ and $q(tx)$. $\blacksquare$
