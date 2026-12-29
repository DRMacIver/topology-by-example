---
name: Hausdorff images of weakly locally compact almost Lindelöf spaces
kind: general
concerns: {properties: [almost-lindelof, weakly-locally-compact, t2, sigma-compact]}
status: lean
lean: TopologyByExample.AlmostLindelofSpace.sigmaCompact_of_surjective
---
## Statement

Every [Hausdorff](../properties/t2.md) continuous image of a
[weakly locally compact](../properties/weakly-locally-compact.md)
[almost Lindelöf](../properties/almost-lindelof.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

Let $f:X\to Y$ be a continuous surjection onto a Hausdorff space.
Choose a compact neighbourhood $K_x$ of each $x\in X$. The interiors
of these neighbourhoods cover $X$, so for some countable $D\subseteq X$
the sets $\overline{\operatorname{int}K_x}$ with $x\in D$ cover $X$.
For every $x$ the compact set $f(K_x)$ is closed in $Y$. Thus
$$
f(\overline{\operatorname{int}K_x})\subseteq
\overline{f(\operatorname{int}K_x)}\subseteq f(K_x).
$$
It follows that $Y=\bigcup_{x\in D}f(K_x)$. $\blacksquare$
