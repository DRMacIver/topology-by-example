---
name: A horizontal line and a graph over a countably compact space cannot be separated
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.nonempty_inter_ofGraph
---
## Statement

Let $R$ be a [countably compact](../properties/countably-compact.md) space, let $S$ be a space and let $T$ be a [Hausdorff](../properties/t2.md) space. Let $\varphi\colon R\to S$ be a homeomorphism onto a closed subspace, let $j\colon R\to T$ be continuous, and let $q\in\overline{j(R)}\setminus j(R)$. Then
$$H=S\times\{q\}\qquad\text{and}\qquad K=\{(\varphi(r),j(r)):r\in R\}$$
are disjoint closed subsets of $S\times T$, and any open sets $U\supseteq H$ and $W\supseteq K$ meet.

## Proof

The sets are disjoint, since $q\notin j(R)$. The set $H$ is closed, since $T$ is Hausdorff. The set $\{(r,j(r)):r\in R\}$ is closed in $R\times T$, because $T$ is Hausdorff and $j$ is continuous. The map $(r,t)\mapsto(\varphi(r),t)$ is a homeomorphism from $R\times T$ onto the closed subspace $\varphi(R)\times T$ of $S\times T$. So $K$ is closed.

Let $U\supseteq H$ and $W\supseteq K$ be open. We choose points $u_0,u_1,\dots$ of $R$ with $(\varphi(u_a),j(u_b))\in U$ for all $a<b$. Suppose that $u_0,\dots,u_{b-1}$ are chosen. The set of all $t\in T$ with $(\varphi(u_a),t)\in U$ for all $a<b$ is an open neighbourhood of $q$, so it contains $j(u_b)$ for some $u_b\in R$.

Since $R$ is countably compact, there is a point $r\in R$ such that every neighbourhood of $r$ contains $u_n$ for infinitely many $n$. Since $(\varphi(r),j(r))\in W$, there is a neighbourhood $O$ of $r$ with $(\varphi(x),j(y))\in W$ for all $x,y\in O$. Choose $a<b$ with $u_a,u_b\in O$. Then $(\varphi(u_a),j(u_b))\in U\cap W$. $\blacksquare$

So $S\times T$ is not [normal](../properties/normal.md).
