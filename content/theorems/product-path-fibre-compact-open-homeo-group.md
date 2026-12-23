---
name: Compact-open homeomorphism groups of products with path-connected fibres
kind: transfer
operator: product
clauses:
  - [~arg1.totally-path-disconnected, ~arg1.compact, ~arg1.t2, ~arg2.path-connected, ~arg2.locally-compact, ~arg2.locally-connected, ~arg2.t2, result.compact-open-homeo-group]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.ConnectedFibre.compactOpen_of_path
lean_proof: "fun _ _ _ _ _ _ _ ↦ TopologyByExample.HomeoGroups.ConnectedFibre.compactOpen_of_path (X := X) (Y := Y)"
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space that is [totally path disconnected](../properties/totally-path-disconnected.md). Let $Y$ be a [locally compact](../properties/locally-compact.md), [locally connected](../properties/locally-connected.md) Hausdorff space that is [path-connected](../properties/path-connected.md). Then the homeomorphism group of $X\times Y$ [is a topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

The same holds with the two factors exchanged.

## Proof

If $X$ or $Y$ is empty, the homeomorphism group is trivial. Otherwise, by [the description of the homeomorphisms](product-path-fibre-action.md), every homeomorphism of $X\times Y$ maps each fibre $\{x\}\times Y$ onto a fibre. Composition is continuous because $X\times Y$ is locally compact. It remains to show that inversion is continuous, for which it is enough that $(g,z)\mapsto g^{-1}(z)$ is continuous.

Let $f$ be a homeomorphism with $f(a,b)=(x,y)$ and let $U$ be an open neighbourhood of $(a,b)$. Choose compact neighbourhoods $A_0$ of $a$ and $L$ of $b$ with $A_0\times L\subseteq U$, and let $\operatorname{int}L$ be the interior of $L$. The compact set $D=A_0\times(L\setminus\operatorname{int}L)$ does not contain $(a,b)$. So $(x,y)$ has a compact neighbourhood $J$ disjoint from $f(D)$. Choose open neighbourhoods $B$ of $x$ and $V$ of $y$ such that $V$ is connected and $B\times V\subseteq J$.

Next choose a compact neighbourhood $A\subseteq A_0$ of $a$ such that the second coordinate of $f(u,b)$ is in $V$ for all $u\in A$. If $u\ne a$ then $f(u,b)$ and $f(a,b)$ are in different fibres. Hence the first coordinates of the points $f(u,b)$ with $u\notin\operatorname{int}A$ form a compact set that does not contain $x$. Let $E$ be a compact neighbourhood of $x$ disjoint from it.

Consider the homeomorphisms $g$ of $X\times Y$ such that

* $g(D)$ is disjoint from $J$,
* $g(A\times\{b\})\subseteq X\times V$,
* $g((X\setminus\operatorname{int}A)\times\{b\})$ is disjoint from $E\times Y$.

They form an open neighbourhood of $f$ in the compact-open topology. Let $g$ be one of them, $x'\in B\cap\operatorname{int}E$ and $y'\in V$. We show that $g^{-1}(x',y')\in U$. Let $\{q\}\times Y$ be the fibre that $g$ maps onto $\{x'\}\times Y$. As $x'\in E$, the third condition gives $q\in\operatorname{int}A$. For $v\in V$ let $\varphi(v)$ be the second coordinate of $g^{-1}(x',v)$. By the first condition $\varphi(v)\notin L\setminus\operatorname{int}L$, since $(x',v)\in J$ and $q\in A_0$. So $V$ is the union of the disjoint open sets $\varphi^{-1}(\operatorname{int}L)\cap V$ and $\varphi^{-1}(Y\setminus L)\cap V$. By the second condition $g(q,b)=(x',v_0)$ for some $v_0\in V$, and $\varphi(v_0)=b\in\operatorname{int}L$. As $V$ is connected, $\varphi(y')\in L$. Hence $g^{-1}(x',y')\in A_0\times L\subseteq U$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the other order. $\blacksquare$
