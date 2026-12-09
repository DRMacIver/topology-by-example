---
name: Compact CW-complexes have finitely generated fundamental group
kind: implication
hypotheses:
- cw-complex
- compact
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedFundamentalGroup
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) has a [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

Proceed by induction on the number of cells of a finite closed subcomplex $Y$, showing that $Y$ has finitely many path components and that $\pi_1(Y, y)$ is finitely generated at every basepoint $y \in Y$. Attaching a $0$-cell adds a clopen singleton component. Attaching a $d$-cell $e^d$ to $A$ yields the open cover $Y = U \cup V$ with $U = Y \setminus \{c\} \simeq A$ and $V = e^d$ contractible. By a Lebesgue-number subdivision of any loop in $Y$, when $d \ge 2$ the intersection $U \cap V \simeq S^{d-1}$ is path-connected and $V$ is simply connected, so $\pi_1(U, y) \to \pi_1(Y, y)$ is surjective. When $d = 1$, $U \cap V$ has two contractible path components $C_-, C_+$ joined by a crossing path $\tau$ in $V$: every loop in $Y$ factors into loops in $U$ together with either one new generator closing $\tau$ (if $C_-, C_+$ lie in the same path component of $U$) or $\tau$-conjugates of loops in the second component (if they lie in distinct components), preserving finite generation in both cases. $\blacksquare$
