---
name: The space of dyadic step functions is functionally Hausdorff iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: functionally-hausdorff
status: lean
lean: TopologyByExample.DyadicSteps.functionallyHausdorffSpace_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is.

## Proof

*If $S(X)$ is functionally Hausdorff.* If $x\ne y$ in $X$, then a continuous function on $S(X)$ separates the constant functions with values $x$ and $y$. Since the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$, its restriction to the constant functions gives a continuous function on $X$ that separates $x$ and $y$.

*If $X$ is functionally Hausdorff.* For a dyadic set $C$ and a continuous function $\varphi\colon X\to[0,1]$, the function $I(g)=\int_C\varphi(g(t))\,dt$ on $S(X)$ is continuous. Indeed, let $f\in S(X)$ and $\varepsilon>0$, and let $U_x=\{y:|\varphi(y)-\varphi(x)|<\varepsilon/2\}$. If $g$ is in the [neighbourhood $N(f,U,1-\varepsilon/2)$](dyadic-step-functions-neighbourhoods.md), then $|\varphi(g(t))-\varphi(f(t))|<\varepsilon/2$ outside a set of measure less than $\varepsilon/2$, and the difference is at most $1$ everywhere. So $|I(g)-I(f)|<\varepsilon$.

Let $f\ne g$ in $S(X)$. There is a dyadic interval $C$ on which $f$ and $g$ are constant with values $x\ne y$. Let $m=\lambda(C)$. Choose $\varphi$ with $\varphi(x)=0$ and $\varphi(y)=1$. Then $I$ is continuous, $I(f)=0$ and $I(g)=m\ne0$. $\blacksquare$
