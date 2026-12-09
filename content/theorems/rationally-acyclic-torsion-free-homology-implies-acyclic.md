---
name: Rationally acyclic spaces with torsion-free homology are acyclic
kind: implication
hypotheses:
- rationally-acyclic
- torsion-free-homology
conclusion: acyclic
status: lean
lean: TopologyByExample.CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md) space with [torsion-free homology](../properties/torsion-free-homology.md) is [acyclic](../properties/acyclic.md).

## Proof

For any torsion-free abelian group $A$, the canonical homomorphism $A \to A \otimes_{\mathbb{Z}} \mathbb{Q}$ is injective because its kernel is the torsion subgroup of $A$. In positive degrees $n \ge 1$, vanishing of $H_n(X; \mathbb{Z}) \otimes_{\mathbb{Z}} \mathbb{Q}$ therefore forces $H_n(X; \mathbb{Z}) = 0$. In degree $0$, $H_0(X; \mathbb{Z})$ is free abelian on the set of path components of $X$, and $\dim_{\mathbb{Q}} (H_0(X; \mathbb{Z}) \otimes_{\mathbb{Z}} \mathbb{Q}) = 1$ forces $X$ to have a single path component, hence $H_0(X; \mathbb{Z}) \cong \mathbb{Z}$. $\blacksquare$
