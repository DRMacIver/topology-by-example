---
name: The space of dyadic step functions is strongly connected iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: strongly-connected
status: lean
lean: TopologyByExample.DyadicSteps.stronglyConnectedSpace_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [strongly connected](../properties/strongly-connected.md) if and only if $X$ is.

## Proof

*If $X$ is strongly connected.* Let $F$ be a continuous real function on $S(X)$. For a dyadic set $D$ and $h\in S(X)$ let $h_{D,x}$ be the function with value $x$ on $D$ that agrees with $h$ outside $D$. The map $x\mapsto h_{D,x}$ is continuous: the set of all $x$ with $h_{D,x}\in M(C,U,r)$ is $X$, $U$ or $\varnothing$, because $\lambda(C\cap h_{D,x}^{-1}(U))$ depends only on whether $x\in U$, and its value for $x\in U$ is at least its value for $x\notin U$. So $x\mapsto F(h_{D,x})$ is constant.

Let $f,g\in S(X)$ and let $I_1,\dots,I_m$ be the dyadic intervals of a level on which both $f$ and $g$ are constant. For $0\le i\le m$ let $g_i$ be the function that agrees with $f$ on $I_1\cup\dots\cup I_i$ and with $g$ elsewhere. So $g_0=g$ and $g_m=f$. The functions $g_{i-1}$ and $g_i$ are both of the form $h_{D,x}$ with $h=g_{i-1}$ and $D=I_i$. So $F(g_{i-1})=F(g_i)$ for all $i$, and $F(g)=F(f)$.

*If $S(X)$ is strongly connected.* Let $\varphi$ be a continuous real function on $X$. Suppose that $\varphi(x)\ne\varphi(y)$ for some $x,y\in X$. Composing $\varphi$ with a continuous map from $\mathbb R$ to $[0,1]$, we may assume that $\varphi$ has values in $[0,1]$, $\varphi(x)=0$ and $\varphi(y)=1$. For a dyadic set $C$ the function $I(g)=\int_C\varphi(g(t))\,dt$ on $S(X)$ is continuous. Indeed, let $f\in S(X)$ and $\varepsilon>0$, and let $U_z=\{w:|\varphi(w)-\varphi(z)|<\varepsilon/2\}$. If $g$ is in the [neighbourhood $N(f,U,1-\varepsilon/2)$](dyadic-step-functions-neighbourhoods.md), then $|\varphi(g(t))-\varphi(f(t))|<\varepsilon/2$ outside a set of measure less than $\varepsilon/2$, and the difference is at most $1$ everywhere. So $|I(g)-I(f)|<\varepsilon$. For $C=[0,1)$ the function $I$ has the value $0$ at the constant function with value $x$, and the value $1$ at the constant function with value $y$. This is a contradiction. $\blacksquare$
