---
name: Layered topologies that are not semiregular
kind: general
concerns:
  properties: [semiregular]
status: lean
lean: TopologyByExample.DenseLayers.not_semiregularSpace
---
## Statement

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function with [dense layers](../glossary/layered-topology.md). Suppose that $X$ is not empty. Let $p,q\in P$ with $p\not\le q$ be such that for every $r\ge q$ there is some $s\in P$ with $s\ge p$ and $s\ge r$. Then the layered topology is not [semiregular](../properties/semiregular.md).

## Proof

Closures and interiors refer to the layered topology. Let $x$ be a point with label $p$. The set $G=\{y\in X:\ell(y)\ge p\}$ is open. Suppose that the layered topology is semiregular. Then there is an open set $R$ with $x\in R\subseteq G$ that is the interior of its closure. There is an open set $V\ni x$ of $X$ such that $R$ contains all points of $V$ with labels $\ge p$.

Let $H=\{z\in V:\ell(z)\ge q\}$. We show that $H\subseteq\overline R$. Let $z\in H$, and let $W\ni z$ be open in $X$. There is some $s\in P$ with $s\ge p$ and $s\ge\ell(z)$, and $V\cap W$ contains a point $w$ with label $s$. Then $w\in R$, and $w$ belongs to the basic neighbourhood of $z$ that is given by $W$.

Since $H$ is open, it is contained in the interior of $\overline R$, that is, in $R\subseteq G$. But $V$ contains a point with label $q$. It belongs to $H$ and not to $G$, since $p\not\le q$. This is a contradiction. $\blacksquare$
