---
name: Involutions and extremal disconnectedness
kind: general
status: lean
lean: TopologyByExample.not_extremallyDisconnected_of_involution
concerns:
  properties: [extremally-disconnected]
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space and $\sigma\colon X\to X$ a continuous map with $\sigma\circ\sigma=\mathrm{id}$ that has exactly one fixed point $p$. Suppose that $p$ is not isolated. Then no dense subspace of $X$ containing $p$ is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

Consider the open sets $U\subseteq X$ with $U\cap\sigma(U)=\emptyset$. The union of a chain of such sets is again such a set, so by Zorn's lemma there is a maximal one, $U$. Since $\sigma$ is a homeomorphism, $V=\sigma(U)$ is open.

*The point $p$ lies in $\overline U\cap\overline V$.* Since $\sigma(p)=p$ and $\sigma(\overline U)=\overline V$, the point $p$ lies in both closures or in neither. Suppose that it lies in neither. Then $W=X\setminus(\overline U\cup\overline V)$ is an open neighbourhood of $p$, and $\sigma(W)=W$. As $p$ is not isolated, there is $y\in W$ with $y\neq p$, so $\sigma(y)\neq y$. Choose disjoint open sets $A\ni y$ and $B\ni\sigma(y)$ and put $O=A\cap\sigma^{-1}(B)\cap W$. Then $O$ is an open neighbourhood of $y$, and $\sigma(O)\subseteq B\cap W$ is disjoint from $O$, $U$ and $V$. So $U\cup O$ is disjoint from its image, and maximality gives $y\in U$, contrary to $y\in W$.

*Dense subspaces.* Let $D$ be a dense subspace with $p\in D$. For an open set $G$ of $X$ the closure of $G\cap D$ in $X$ is $\overline G$. So $U\cap D$ and $V\cap D$ are disjoint open subsets of $D$ whose closures in $D$ both contain $p$. In an [extremally disconnected](../properties/extremally-disconnected.md) space disjoint open sets have disjoint closures. Hence $D$ is not extremally disconnected. $\blacksquare$

**Remark.** In particular, a Hausdorff topological group without elements of order $2$ is extremally disconnected only if it is discrete. Indeed, take $\sigma(g)=g^{-1}$. Its only fixed point is the identity when there are no elements of order $2$. If the group is not discrete, the identity is not isolated.
