---
name: 'Continuity of a unique choice in proper fibres'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.exists_continuous_choice_of_proper
---
## Statement

Let $f:X\to Y$ be proper, in the sense of a continuous universally
closed map. Suppose $g:Z\to Y$ is continuous and $D\subseteq Z\times X$
is closed. If each $z$ admits a unique $x$ with $f(x)=g(z)$ and
$(z,x)\in D$, then this choice $s:Z\to X$ is continuous.

## Proof

Given closed $F\subseteq X$, the map $\operatorname{id}_Z\times f$
sends $D\cap (Z\times F)$ to a closed subset of $Z\times Y$. Its
preimage under $z\mapsto(z,g(z))$ is precisely $s^{-1}(F)$, by
uniqueness. $\blacksquare$
