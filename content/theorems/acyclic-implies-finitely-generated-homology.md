---
name: Acyclic spaces have finitely generated homology
kind: implication
hypotheses:
- acyclic
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology
---
## Statement

Every [acyclic](../properties/acyclic.md) space has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

Path-connectedness gives $H_0(X; \mathbb{Z}) \cong \mathbb{Z}$, and all higher integral homology groups vanish, so the total integral homology is finitely generated. $\blacksquare$
