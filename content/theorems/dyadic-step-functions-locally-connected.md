---
name: Dyadic step functions with values in a connected space form a locally connected space
kind: transfer
operator: dyadic-step-functions
clauses:
  - [~arg1.connected, result.locally-connected]
status: lean
lean: TopologyByExample.DyadicSteps.locallyConnectedSpace
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.DyadicSteps.locallyConnectedSpace"
---
## Statement

If $X$ is [connected](../properties/connected.md), then the [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [locally connected](../properties/locally-connected.md).

## Proof

By the theorem on [neighbourhood bases](dyadic-step-functions-neighbourhoods.md) it is enough to show that the sets $N(f,U,r)$ with $r<1$ and $x\in U_x$ for all $x$ are connected. Let $g\in N(f,U,r)$ and let $B=\{t:g(t)\notin U_{f(t)}\}$. Then $\lambda(B)<1-r$.

For a dyadic set $D$ and $h\in S(X)$ let $h_{D,x}$ be the function with value $x$ on $D$ that agrees with $h$ outside $D$. The map $x\mapsto h_{D,x}$ is continuous: the set of all $x$ with $h_{D,x}\in M(C,U,r)$ is $X$, $U$ or $\varnothing$, because $\lambda(C\cap h_{D,x}^{-1}(U))$ depends only on whether $x\in U$, and its value for $x\in U$ is at least its value for $x\notin U$.

Choose a level so high that $f$ and $g$ are constant on its dyadic intervals $I_1,\dots,I_m$ and that these intervals have measure less than $1-r-\lambda(B)$. For $0\le i\le m$ let $g_i$ be the function that agrees with $f$ on $I_1\cup\dots\cup I_i$ and with $g$ elsewhere. So $g_0=g$ and $g_m=f$. Let $D=I_i$ and $h=g_{i-1}$. The set $\{h_{D,x}:x\in X\}$ is connected and contains $g_{i-1}$ and $g_i$. If $t\notin B\cup I_i$, then $h_{D,x}(t)$ is $f(t)$ or $g(t)$, and it is in $U_{f(t)}$. Since $\lambda(B\cup I_i)<1-r$, the set $\{h_{D,x}:x\in X\}$ is contained in $N(f,U,r)$. So $f$ and $g$ lie in a common connected subset of $N(f,U,r)$. $\blacksquare$
