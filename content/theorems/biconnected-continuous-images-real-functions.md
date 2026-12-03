---
name: Real functions on images of locally connected spaces in biconnected spaces
kind: general
concerns: {properties: [biconnected, locally-connected, connected, strongly-connected]}
status: lean
lean: TopologyByExample.BiconnectedSpace.eq_comp_of_continuous
---
## Statement

Let $D$ be [connected](../properties/connected.md) and [locally connected](../properties/locally-connected.md), and let $X$ be [biconnected](../properties/biconnected.md). If $g : D \to X$ and $f : X \to \mathbb{R}$ are continuous, then $f \circ g$ is constant.

## Proof

Suppose for contradiction that there exist $x, y \in D$ with $f(g(x)) \ne f(g(y))$. Choose disjoint open neighbourhoods $U$ and $V$ in $\mathbb{R}$ of $f(g(x))$ and $f(g(y))$, respectively. We claim that $f^{-1}(U)$ contains a connected subset with at least two points.

Suppose instead that every connected subset of $f^{-1}(U)$ has at most one point, and set $F = (f \circ g)^{-1}(\{f(g(x))\})$. Since $\{f(g(x))\}$ is closed in $\mathbb{R}$ and $f \circ g$ is continuous, $F$ is closed in $D$. For any $t \in F$, we have $f(g(t)) = f(g(x)) \in U$, so $(f \circ g)^{-1}(U)$ is an open neighbourhood of $t$ in $D$. By local connectedness of $D$, there is a connected open neighbourhood $A$ of $t$ with $A \subseteq (f \circ g)^{-1}(U)$. Then $g(A)$ is a connected subset of $f^{-1}(U)$ containing $g(t)$, so by assumption $g(A) = \{g(t)\}$. Consequently $f(g(z)) = f(g(t)) = f(g(x))$ for every $z \in A$, giving $A \subseteq F$. Thus $F$ is also open in $D$. Because $x \in F$ and $D$ is connected, it follows that $F = D$, contradicting $f(g(y)) \ne f(g(x))$.

Exchanging the roles of $(x, U)$ and $(y, V)$ yields a connected subset of $f^{-1}(V)$ with at least two points as well. These two connected subsets lie in the disjoint sets $f^{-1}(U)$ and $f^{-1}(V)$, contradicting the fact that [disjoint connected subsets of a biconnected space cannot both have at least two points](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
