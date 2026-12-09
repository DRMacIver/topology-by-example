---
name: Compact CW-complexes have finitely generated homology
kind: implication
hypotheses:
- cw-complex
- compact
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedHomology
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

A compact CW-complex has finitely many cells and can be built from the empty space by attaching one top-dimensional cell at a time. At each step attaching a $d$-cell $e^d$ to a finite closed subcomplex $A$ to form $Y$, the open cover consisting of $U = Y \setminus \{c\}$ (where $c$ is the centre of $e^d$, so $U$ strongly deformation retracts onto $A$) and the contractible open cell $V = e^d$ has intersection $U \cap V$ homotopy equivalent to $S^{d-1}$ (or empty for $d = 0$). By induction on $d$, the Mayer–Vietoris sequence shows that $H_n(S^{d-1}; \mathbb{Z})$ is finitely generated for all $n$ and vanishes for $n \ge d$. Applying Mayer–Vietoris to $(U, V)$ and using that $\mathbb{Z}$ is Noetherian preserves both finite generation in every degree and vanishing above a finite degree. $\blacksquare$
