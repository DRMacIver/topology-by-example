---
name: The space of dyadic step functions is connected iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.DyadicSteps.preconnectedSpace_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [connected](../properties/connected.md) if and only if $X$ is.

## Proof

*If $X$ is connected.* For a dyadic set $D$ and $h\in S(X)$ let $h_{D,x}$ be the function with value $x$ on $D$ that agrees with $h$ outside $D$. The map $x\mapsto h_{D,x}$ is continuous: the set of all $x$ with $h_{D,x}\in M(C,U,r)$ is $X$, $U$ or $\varnothing$, because $\lambda(C\cap h_{D,x}^{-1}(U))$ depends only on whether $x\in U$, and its value for $x\in U$ is at least its value for $x\notin U$.

Let $f,g\in S(X)$ and let $I_1,\dots,I_m$ be the dyadic intervals of a level on which both $f$ and $g$ are constant. For $0\le i\le m$ let $g_i$ be the function that agrees with $f$ on $I_1\cup\dots\cup I_i$ and with $g$ elsewhere. So $g_0=g$ and $g_m=f$. The functions $g_{i-1}$ and $g_i$ are both of the form $h_{D,x}$ with $h=g_{i-1}$ and $D=I_i$. So they lie in a common connected subset of $S(X)$, and hence $f$ and $g$ do.

*If $S(X)$ is connected.* Let $A\subseteq X$ be clopen. The measure of a dyadic set is a dyadic rational, so $\lambda(g^{-1}(A))\ne\frac13$ for all $g\in S(X)$. So the complement of the open set $M([0,1),A,\frac13)$ is the open set $M([0,1),X\setminus A,\frac23)$. Hence $M([0,1),A,\frac13)$ is $\varnothing$ or $S(X)$. The constant function with value $x$ belongs to it exactly when $x\in A$. So $A=\varnothing$ or $A=X$. $\blacksquare$
