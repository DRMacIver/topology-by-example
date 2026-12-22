---
name: The space of dyadic step functions is completely regular iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.DyadicSteps.completelyRegularSpace_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [completely regular](../properties/completely-regular.md) if and only if $X$ is.

## Proof

*If $S(X)$ is completely regular.* The property passes to subspaces, by the theorem that [subspaces of completely regular spaces are completely regular](subspace-completely-regular.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is completely regular.* For a dyadic set $C$ and a continuous function $\varphi\colon X\to[0,1]$, the function $I(g)=\int_C\varphi(g(t))\,dt$ on $S(X)$ is continuous. Indeed, let $f\in S(X)$ and $\varepsilon>0$, and let $U_x=\{y:|\varphi(y)-\varphi(x)|<\varepsilon/2\}$. If $g$ is in the [neighbourhood $N(f,U,1-\varepsilon/2)$](dyadic-step-functions-neighbourhoods.md), then $|\varphi(g(t))-\varphi(f(t))|<\varepsilon/2$ outside a set of measure less than $\varepsilon/2$, and the difference is at most $1$ everywhere. So $|I(g)-I(f)|<\varepsilon$.

Let $K\subseteq S(X)$ be closed and $f\notin K$. By the theorem on [neighbourhood bases](dyadic-step-functions-neighbourhoods.md) there is $N(f,U,r)$ with $r<1$ and $x\in U_x$ for all $x$ that is disjoint from $K$. Let $I_1,\dots,I_m$ be dyadic intervals with union $[0,1)$ that are pairwise disjoint and on which $f$ is constant, with values $x_1,\dots,x_m$. Choose continuous functions $\varphi_i\colon X\to[0,1]$ with $\varphi_i(x_i)=0$ and $\varphi_i=1$ outside $U_{x_i}$. The function $F(g)=\sum_i\int_{I_i}\varphi_i(g(t))\,dt$ is continuous and $F(f)=0$. For $g\in K$ we have $\lambda\{t:g(t)\notin U_{f(t)}\}\ge1-r$, so $F(g)\ge1-r$. The function $\min(1,F/(1-r))$ is $0$ at $f$ and $1$ on $K$. $\blacksquare$
