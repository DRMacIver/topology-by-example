---
name: Uniform-height cones and hereditary Lindelöfness
kind: transfer
operator: uniform-cone
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.SatW1.uniformCone_hereditarilyLindelofSpace_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if $X$ is hereditarily Lindelöf.

## Proof

*If $X$ is hereditarily Lindelöf.* First we show that $X \times (0, 1]$ is hereditarily Lindelöf. Let $\mathcal{B}$ be a countable base for $(0, 1]$, and let $\{U_i\}_{i \in I}$ be an open cover of a subset $S \subseteq X \times (0, 1]$. For each $B \in \mathcal{B}$ and $i \in I$, let $A_{B, i}$ be the union of all open sets $V \subseteq X$ with $V \times B \subseteq U_i$. Each $A_{B, i}$ is open in $X$. Because $X$ is hereditarily Lindelöf, for each $B \in \mathcal{B}$ there is a countable subset $I_B \subseteq I$ such that $\bigcup_{i \in I_B} A_{B, i} = \bigcup_{i \in I} A_{B, i}$. Then $J = \bigcup_{B \in \mathcal{B}} I_B$ is countable. Every $(x, y) \in S$ lies in some $U_i$, so there exist open $V \subseteq X$ and $B \in \mathcal{B}$ with $x \in V$, $y \in B$ and $V \times B \subseteq U_i$; hence $x \in A_{B, i}$, so $x \in A_{B, j}$ for some $j \in I_B \subseteq J$, giving $(x, y) \in U_j$. Thus $\{U_j\}_{j \in J}$ covers $S$.

Now let $S \subseteq C_u(X)$ be any subset, and let $T = S \cap (X \times (0, 1])$. Then $T$ is Lindelöf in $X \times (0, 1]$, and therefore Lindelöf in $C_u(X)$ as the image of $T$ under the continuous inclusion $X \times (0, 1] \hookrightarrow C_u(X)$. Either $S = T$ or $S = T \cup \{v\}$, so in either case $S$ is Lindelöf.

*If $C_u(X)$ is hereditarily Lindelöf.* The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$, so every subspace of $X$ is Lindelöf. $\blacksquare$
