---
value: false
status: lean
lean: TopologyByExample.SwingleScottGlobal.not_functionallyHausdorffSpace
---
## Proof

In the original fibre, [Scott's modified Arens square](../scott-arens-square/functionally-hausdorff.md) has two points that no continuous real function separates. Every continuous real function $f$ on the refinement is originally continuous. Indeed, for an open interval $I$ about $f(x)$ choose a closed interval $J\subseteq I$ containing $f(x)$ in its interior. Inside $f^{-1}(J)$ choose a refined basic neighbourhood of $x$. Its closure still lies in $f^{-1}(J)$ and contains its original open support by the [closure argument](biconnected.md). This gives an original neighbourhood of $x$ mapping into $I$. Restriction to the original fibre now gives the obstruction. $\blacksquare$
