---
name: Countably many homeomorphisms of a hyperconnected strongly locally homogeneous space with a countable π-base
kind: implication
hypotheses: [hyperconnected, t1, countable-pi-weight, strongly-locally-homogeneous, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_preirreducible_piWeight_slh_countable
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) [T₁](../properties/t1.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [countable π-base](../properties/countable-pi-weight.md) and a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Suppose the space is infinite and enumerate its homeomorphisms as
$k_0,k_1,\ldots$. Use the
[construction by protecting values on closed sets](hyperconnected-countable-pi-weight-slh-torsion-implies-finite.md)
with one change. At stage $n$ start from $k_n^{-1}\circ h$ and use
$k_n^{-1}[K_n]$ in place of $K_n$. After completing the step, postcompose
with $k_n$ and add $K_n$ to the protected set. This preserves all earlier
values and protects $K_n$ and its preimage for the resulting map.

The limiting homeomorphism $f$ satisfies
$(k_n^{-1}\circ f)^{n+1}\ne\operatorname{id}$ for every $n$.
In particular $f$ is missing from the enumeration. $\blacksquare$
