---
name: 'The compact-open topology on the homeomorphisms of an almost discrete space'
kind: general
concerns: {properties: [almost-discrete, compact-open-homeo-group]}
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.compactOpenHomeoGroup_of_finite
---
## Statement

Let $X$ be an [almost discrete](../properties/almost-discrete.md) space. Suppose that whenever $K \subseteq X$ is compact, $U \subseteq X$ is open and $g$ is a homeomorphism of $X$ with $g(K) \subseteq U$, there is a finite set $F \subseteq X$ such that every homeomorphism
$f$ of $X$ that agrees with $g$ on $F$ satisfies $f(K) \subseteq U$. Then $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Let $p$ be the only point of $X$ that is not isolated. Every homeomorphism of $X$ fixes $p$.

*Convergence.* A net $(f_i)$ of homeomorphisms converges to $g$ in the compact-open topology if and only if for every $x \in X$ we have $f_i(x) = g(x)$ for all large $i$. The condition is sufficient by assumption. To see that it is necessary, let
$x \neq p$. Then $\{x\}$ is compact and $\{g(x)\}$ is open, so $f_i(x) = g(x)$ for all large $i$. For $x = p$ this always holds.

*Composition is continuous.* If $f_i \to f$ and $g_i \to g$, then for all large $i$ we have $f_i(x) = f(x)$ and $g_i(f(x)) = g(f(x))$, and so $g_i(f_i(x)) = g(f(x))$.

*Inversion is continuous.* If $f_i \to f$ and $y = f^{-1}(x)$, then $f_i(y) = x$ for all large $i$, and so $f_i^{-1}(x) = f^{-1}(x)$. $\blacksquare$
