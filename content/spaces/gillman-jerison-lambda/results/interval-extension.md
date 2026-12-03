---
name: Interval-valued extension from the naturals
status: lean
lean: TopologyByExample.GillmanJerisonLambda.exists_natural_interval_extension
---
## Statement

Every function $f : \mathbb{N} \to I$ extends to a continuous function $\Lambda \to I$.

## Proof

Since $\mathbb{N}$ is closed in the normal space $\mathbb{R}$, the Tietze extension theorem extends $f$ to a continuous function $\mathbb{R} \to I$. Because $I$ is compact and Hausdorff, this map extends continuously to $\beta\mathbb{R}$, and restricting the extension to $\Lambda$ gives the desired continuous function $\Lambda \to I$. $\blacksquare$
