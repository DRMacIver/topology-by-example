---
name: Connected members of the filter of small differences
kind: general
status: lean
lean: TopologyByExample.TwistedFunctions.exists_isPreconnected
---
## Statement

Let $T(\mathbb R)$ be the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) with real values. Every member of the [filter of small differences](twisted-functions-small-differences.md) contains a connected member.

## Proof

It suffices to show that the sets $N(P,\varepsilon)$ are connected.

*Convex sets.* Let $G\subseteq\mathbb R^{\mathcal C}$ be a convex set, and suppose that there is a finite set $\mathcal T\subseteq\mathcal C$ such that membership in $G$ depends only on the values on $\mathcal T$. Suppose that $N=G\cap T(\mathbb R)$ is open in $T(\mathbb R)$. We show that $N$ is not the union of two disjoint nonempty open sets. We check the assumption of the theorem on [connected open sets in dense subspaces of powers](dense-subspace-power-connected-sets.md). Let $\mathcal J\subseteq\mathcal C$ be countable, and let $f,g\in N$. Let $F$ be the union of the supports of $f$ and $g$. Let $\Phi$ be the set of all $h\in G$ for which $h(s)$ depends only on $F\cap s$. This is a convex set, so it is connected, and it contains $f$ and $g$. Let $h\in\Phi$. There is $h'\in T(\mathbb R)$ that agrees with $h$ on $\mathcal J\cup\mathcal T$, by the fifth [basic property](../glossary/twisted-cylinder-functions.md). Then $h'\in G$, and so $h'\in N$.

The set $N(P,\varepsilon)$ is open. It is given by the convex set of all $g\in\mathbb R^{\mathcal C}$ with $|g(\{p\})-g(\varnothing)|<\varepsilon$ for all $p\in P$, and membership in this set depends only on the values at $\varnothing$ and at the sets $\{p\}$ with $p\in P$. $\blacksquare$
