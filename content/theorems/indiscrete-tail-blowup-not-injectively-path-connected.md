---
name: Indiscrete tail blow-ups are not injectively path connected
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~result.injectively-path-connected]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.not_injectivelyPathConnectedSpace
lean_proof: "fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.not_injectivelyPathConnectedSpace h"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md),
the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) of $X$ is
not [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Consider the continuous height map $\varphi : \operatorname{Tail}(X) \to [0, 1]$
taking the value $t$ on the attached interval $[0, 1]$ and $1$ on $X$. Any
injective path $\gamma$ between the two copies of $0$ satisfies
$\varphi(\gamma(0)) = \varphi(\gamma(1)) = 0$ and $\varphi(\gamma(1/2)) > 0$.
By the intermediate value theorem, $\varphi \circ \gamma$ assumes the value
$\varphi(\gamma(1/2))/2 \in (0, 1)$ both in $(0, 1/2)$ and in $(1/2, 1)$. Since
each value in $(0, 1)$ has a unique preimage under $\varphi$, $\gamma$ cannot be
injective.
