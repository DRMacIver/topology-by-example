---
name: Chains that are not separable
kind: general
concerns:
  properties: [separable]
status: lean
lean: TopologyByExample.JonesChain.not_separableSpace
---
## Statement

Let $Z$ be a space without isolated points that is not [separable](../properties/separable.md). Then no [chain](../glossary/chain-along-thick-family.md) $C_A(Z)$ is separable.

## Proof

Let $D$ be a countable dense subset of $C_A(Z)$. We show that the countable set $\kappa_0^{-1}(D)$ is dense in $Z$. Let $O\subseteq Z$ be open and nonempty, and let $N$ be the open set of all points of $Z$ outside the thick family.

The set $O\cap N$ is nonempty. For suppose that $O$ contains only points of the thick family, and let $z\in O$. The set $O\setminus\{z\}$ consists of points of the thick family, and so it is closed. Then $\{z\}=O\setminus(O\setminus\{z\})$ is open, but $Z$ has no isolated points.

The set $\kappa_0(O\cap N)$ is open in $C_A(Z)$, since the points in $\kappa_0(N)$ lie in no other copy. So it contains a point of $D$. Hence $O$ meets $\kappa_0^{-1}(D)$. $\blacksquare$
