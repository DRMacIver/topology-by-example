---
name: Real functions on images of locally connected spaces in biconnected spaces
kind: general
concerns: {properties: [biconnected, locally-connected, connected, strongly-connected]}
status: lean
lean: TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
---
## Statement

Let $D$ be [connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md), and let $X$ be
[biconnected](../properties/biconnected.md). If $g:D\to X$ and $f:X\to\mathbb R$
are continuous, then $f\circ g$ is constant.

## Proof

Suppose that $f(g(x))\ne f(g(y))$. Choose disjoint open real neighbourhoods $U,V$
of these two values. We first show that $f^{-1}(U)$ contains a connected set
with at least two points.

Otherwise every connected subset of $f^{-1}(U)$ has at most one point. The fibre
$F=(f\circ g)^{-1}(\{f(g(x))\})$ is closed. For each $t\in F$, local connectedness
provides a connected open neighbourhood $A$ of $t$ contained in
$(f\circ g)^{-1}(U)$. Its image $g(A)$ is a singleton, so $A\subseteq F$.
Thus $F$ is also open. Connectedness of $D$ forces $F=D$, contradicting the
choice of $y$.

The same argument gives a nondegenerate connected subset of $f^{-1}(V)$.
These two connected sets are disjoint, contrary to the
[disjoint-set property of biconnected spaces](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
