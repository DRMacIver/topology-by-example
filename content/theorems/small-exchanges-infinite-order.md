---
name: Small exchanges give homeomorphisms of infinite order
kind: general
status: lean
lean: TopologyByExample.FanSwap.Swappable.exists_infiniteOrder
concerns:
  properties: [t1, torsion-homeomorphism-group]
---
## Statement

Let $X$ be a [T₁](../properties/t1.md) space with [small exchanges](small-exchanges-strongly-2-homogeneous.md). Let $p\in X$ and let $(A_n)_{n\in\mathbb N}$ be a sequence of pairwise disjoint infinite open and closed subsets of $X\setminus\{p\}$. Suppose that the sets
$$
\{p\}\cup\bigcup_{k\ge n}A_k\qquad(n\in\mathbb N)
$$
are open and closed and form a neighbourhood base at $p$. Then there is a homeomorphism $h$ of $X$ with $h(p)=p$ such that no power $h^n$ with $n\ge1$ is the identity. More precisely, for every $n\geq1$ there is an $x\ne p$ with $h^n(x)\ne x$.

## Proof

*Claim: let $W\subseteq X$ be open and let $x_0,\dots,x_n\in W$ be different points. There is a homeomorphism $g$ that fixes all points outside $W$ with $g(x_i)=x_{i+1}$ for $i<n$.* For $i<n$ let $t_i$ be an exchange of $x_i$ and $x_{i+1}$ that fixes all points outside $W$ and all $x_j$ with $j\ne i,i+1$. It exists by the definition of small exchanges, applied with both neighbourhoods equal to $W\setminus\{x_j:j\neq i,i+1\}$. This set is open because $X$ is T₁. Let $g$ be the composition in which $t_{n-1}$ is applied first, then $t_{n-2}$, and so on up to $t_0$.
The maps $t_j$ with $j>i$ fix $x_i$, then $t_i$ maps it to $x_{i+1}$, and the maps $t_j$ with $j<i$ fix $x_{i+1}$. So $g(x_i)=x_{i+1}$.

For every $n$ choose different points $x_{n,0},\dots,x_{n,n}\in A_n$, and a homeomorphism $g_n$ that fixes all points outside $A_n$ with $g_n(x_{n,i})=x_{n,i+1}$ for $i<n$. Let $h$ agree with $g_n$ on $A_n$ for all $n$, and let $h$ fix all other points. Then $h$ is a bijection. It is continuous at the points of the open sets $A_n$ and at the points
outside the closed set $\{p\}\cup\bigcup_kA_k$. It is continuous at $p$, because it maps each of the given basic neighbourhoods of $p$ onto itself. The same is true for $h^{-1}$. So $h$ is a homeomorphism. For $n\ge1$ we have $h^n(x_{n,0})=x_{n,n}\neq x_{n,0}$. $\blacksquare$
