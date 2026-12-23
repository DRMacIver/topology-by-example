---
name: Connectedness of the real-valued twisted cylinder functions
kind: general
concerns:
  properties: [connected, locally-connected, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.TwistedFunctions.connectedness
---
## Statement

The [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) $T(\mathbb R)$ is [connected](../properties/connected.md) and [locally connected](../properties/locally-connected.md), and it has no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

*Convex sets.* Let $G\subseteq\mathbb R^{\mathcal C}$ be a convex set, and suppose that there is a finite set $\mathcal T\subseteq\mathcal C$ such that membership in $G$ depends only on the values on $\mathcal T$. Suppose that $N=G\cap T(\mathbb R)$ is open in $T(\mathbb R)$. We show that $N$ is not the union of two disjoint nonempty open sets. We check the assumption of the theorem on [connected open sets in dense subspaces of powers](dense-subspace-power-connected-sets.md). Let $\mathcal J\subseteq\mathcal C$ be countable, and let $f,g\in N$. Let $F$ be the union of the supports of $f$ and $g$. Let $\Phi$ be the set of all $h\in G$ for which $h(s)$ depends only on $F\cap s$. This is a convex set, so it is connected, and it contains $f$ and $g$. Let $h\in\Phi$. There is $h'\in T(\mathbb R)$ that agrees with $h$ on $\mathcal J\cup\mathcal T$, by the fifth [basic property](../glossary/twisted-cylinder-functions.md). Then $h'\in G$, and so $h'\in N$.

*Connectedness.* Take $G=\mathbb R^{\mathcal C}$.

*Local connectedness.* The sets $\{g:|g(s)-f(s)|<\varepsilon\text{ for all }s\in\mathcal T\}$ form a neighbourhood base at $f$. Each of them is open and is given by a convex set $G$ as above.

*No countable dispersion set.* Let $D\subseteq T(\mathbb R)$ be countable. As the sets $E(f)$ are finite, there is $p\in\mathbb R$ with $p\notin E(f)$ for all $f\in D$. The set $N=\{f:f(\{p\})>0>f(\varnothing)\}$ is disjoint from $D$, and it is connected by the first part. It has more than one point: for $q\ne p$ the value $f(\{q\})$ of a function $f\in N$ can be prescribed. So the complement of $D$ is not totally disconnected. $\blacksquare$
