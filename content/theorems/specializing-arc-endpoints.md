---
name: Specializing the endpoints of an injective path
kind: general
concerns: {properties: [injectively-path-connected]}
status: lean
lean: TopologyByExample.arcJoined_of_specializing_endpoints
---
## Statement

Let $f : I \to X$ be a continuous injection into a topological space $X$, and let $x, y \in X$ be distinct points outside $f(I)$ such that $x \in \overline{\{f(0)\}}$ and $y \in \overline{\{f(1)\}}$. Then there is an injective continuous map $g : I \to X$ with $g(0) = x$ and $g(1) = y$ (an [injective path](../properties/injectively-path-connected.md) from $x$ to $y$).

## Proof

Define $g : I \to X$ by setting $g(0) = x$, $g(1) = y$, and $g(t) = f(t)$ for $t \in (0, 1)$.

To check continuity at $0$, let $U$ be an open neighbourhood of $x$ in $X$. Because $x \in \overline{\{f(0)\}}$, we have $f(0) \in U$. Continuity of $f$ at $0$ gives $\delta \in (0, 1)$ such that $f(t) \in U$ for all $t \in [0, \delta)$. Since $g(0) = x \in U$ and $g(t) = f(t) \in U$ for $t \in (0, \delta)$, we have $g([0, \delta)) \subseteq U$, so $g$ is continuous at $0$. The symmetric argument using $y \in \overline{\{f(1)\}}$ gives continuity at $1$. At every $t \in (0, 1)$, $g$ agrees with $f$ on the open neighbourhood $(0, 1)$ of $t$, so $g$ is continuous at $t$.

Since $f$ is injective, $x \ne y$, and neither $x$ nor $y$ lies in $f(I)$, the map $g$ is injective. $\blacksquare$
