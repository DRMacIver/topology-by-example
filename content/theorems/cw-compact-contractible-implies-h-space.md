---
name: Compact contractible CW-complexes admit an H-space structure
kind: implication
hypotheses:
- cw-complex
- compact
- contractible
conclusion: h-space
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_contractible_admitsHSpaceStructure
---
## Statement

Every [compact](../properties/compact.md) [contractible](../properties/contractible.md) [CW-complex](../properties/cw-complex.md) [admits an H-space structure](../properties/h-space.md).

## Proof

Pick a $0$-cell $e$ of the compact CW-complex $X$. By cell-peeling induction, using the radial retraction of $\overline{B^d} \times [0, 1]$ onto $\overline{B^d} \times \{0\} \cup \partial B^d \times [0, 1]$, the pair $(X, \{e\})$ admits a homotopy extension retraction $X \times [0, 1] \to X \times \{0\} \cup \{e\} \times [0, 1]$. Applying this retraction converts any contraction of $X$ into a pointed contraction fixing $e$, so the constant map $(x, y) \mapsto e$ satisfies both pointed homotopy unit axioms for an H-space structure. $\blacksquare$
