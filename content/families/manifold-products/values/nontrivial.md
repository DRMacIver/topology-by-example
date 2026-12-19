---
property: trivial-first-homology
value: false
when: [nontrivial]
status: lean
lean: TopologyByExample.ManifoldProducts.first
lean_proof: "fun h ↦ h_nontrivial ((TopologyByExample.ManifoldProducts.first m odd).mp h)"
---
The circle summand of $|C|$ is a retract, by collapsing the
two-sphere. It is also a retract of $|C\times I|$ by first
projecting off $|I|$. Both complexes are themselves retracts of
their respective manifolds by the [section at an unused vertex](connected.md).
Each product in these cases has one of those manifolds as a factor,
and projection to it has a section since the other factors are
nonempty. Thus a circle is a retract of $S^d\times Y$, so
$H_1(S^1)\cong\mathbb Z$ embeds in its first integral homology.
$\blacksquare$
