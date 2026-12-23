---
name: Spaces of step functions with metrizable values are metacompact
kind: general
concerns:
  properties: [metacompact]
status: lean
lean: TopologyByExample.StepFunctions.metacompactSpace
---
## Statement

Let $K$ be a [metrizable](../properties/metrizable.md) space. Then the [space of step functions](../glossary/step-functions-omega-one.md) $S(K)$ is [metacompact](../properties/metacompact.md).

## Proof

For every finite set $E$ of countable ordinals let
$$D_E=\{f\in S(K):J(f)=E\},\qquad W_E=\{f\in S(K):E\subseteq J(f)\}.$$
The sets $D_E$ cover $S(K)$. The set $W_E$ is a finite intersection of open sets, so it is open, and it contains $D_E$. A function $f$ lies in $W_E$ only for the finitely many subsets $E$ of $J(f)$. Let $\rho_E\colon S(K)\to K^{E\cup\{\omega_1\}}$ be the restriction map. It is continuous, and its target is metrizable.

We check the condition of the theorem on [metacompactness from maps on point-finite strata](metacompact-point-finite-strata.md). Let $f\in D_E$, and let $U$ be a neighbourhood of $f$. It contains a set $\{g:g(x)\in A_x\text{ for all }x\in T\}$ with $T$ finite and $A_x$ an open neighbourhood of $f(x)$. For $x\in T$ let $m(x)$ be the least element of $E\cup\{\omega_1\}$ with $m(x)\ge x$. Then $g(x)=g(m(x))$ for all $g\in D_E$. So the set $B$ of all $v\in K^{E\cup\{\omega_1\}}$ with $v(m(x))\in A_x$ for all $x\in T$ is an open neighbourhood of $\rho_E(f)$, and $D_E\cap\rho_E^{-1}(B)\subseteq U$. $\blacksquare$
