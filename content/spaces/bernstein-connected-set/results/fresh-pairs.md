---
name: Fresh pairs at every stage
status: lean
lean: TopologyByExample.BernsteinPlane.pairs_source_spec
---
## Statement

For each $\alpha < \mathfrak{c}$, the two chosen points $a_\alpha, b_\alpha$ are distinct members of $C_\alpha$, and neither equals $a_\beta$ or $b_\beta$ for any $\beta < \alpha$.

## Proof

Fix an ordinal $\alpha$ less than the initial ordinal of cardinality $\mathfrak{c}$. The set $E_\alpha = \{a_\beta, b_\beta : \beta < \alpha\}$ of previously chosen points has cardinality at most $2 \cdot |\alpha| < \mathfrak{c}$. Since [the intersection $C_\alpha \cap D$ has cardinality $\mathfrak{c}$](../../../theorems/meagre-plane-continuum-intersections.md), the difference $(C_\alpha \cap D) \setminus E_\alpha$ also has cardinality $\mathfrak{c}$ and in particular contains at least two distinct points. Choosing $a_\alpha$ from $(C_\alpha \cap D) \setminus E_\alpha$ and then $b_\alpha$ from $(C_\alpha \cap D) \setminus (E_\alpha \cup \{a_\alpha\})$ yields distinct points of $C_\alpha$ satisfying all the stated exclusions. $\blacksquare$
