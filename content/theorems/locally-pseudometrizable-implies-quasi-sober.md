---
name: Locally pseudometrizable spaces are quasi-sober
kind: implication
hypotheses: [locally-pseudometrizable]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.LocallyPseudoMetrizableSpace.quasiSober
---
## Statement

Every [locally pseudometrizable](../properties/locally-pseudometrizable.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set and $U$ an open pseudometrizable
subspace meeting $F$. The set $F\cap U$ is irreducible and closed in $U$.
All its points have pseudodistance zero from each other, since otherwise
two disjoint open balls would meet $F$. Thus any $x\in F\cap U$ has closure
$F\cap U$ in $U$. Every open set meeting $F$ also meets $F\cap U$ by
irreducibility, so the closure of $\{x\}$ in the full space is $F$. $\blacksquare$
