---
name: Spaces with a finite homeomorphism group have a compact-open topological homeomorphism group
kind: implication
hypotheses: [finite-homeomorphism-group]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.finiteHomeomorphismGroup_compactOpenHomeoGroup
---
## Statement

Every space with a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Equip $G = \operatorname{Homeo}(X)$ with the compact-open topology. For each fixed $b \in G$, postcomposition $f \mapsto b \circ f$ and precomposition $g \mapsto g \circ a$ are continuous in the compact-open topology on $C(X, X)$, so every left and right translation of $G$ is continuous. Because $G$ is finite, each $a \in G$ has a smallest open neighbourhood $U_a$, obtained by intersecting all open sets containing $a$. Given an open neighbourhood $W$ of $a \cdot b$, continuity of right translation by $b$ gives $x \cdot b \in W$ for every $x \in U_a$, and then continuity of left translation by $x$ gives $x \cdot y \in W$ for every $y \in U_b$. Thus $U_a \times U_b$ maps into $W$, so group multiplication is jointly continuous. Finally, if $n = |G| \ge 1$, Lagrange's theorem gives $f^{-1} = f^{n - 1}$ for all $f \in G$, so inversion is a finite iterate of continuous multiplication and is therefore continuous as well. $\blacksquare$
