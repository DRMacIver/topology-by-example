---
value: true
status: lean
lean: instance
references:
- {source: nyikos-1999-dowker, locator: "Section 1, pp. 264–271"}
---
## Proof

Let $S \subseteq X$ be nonempty, and choose a point $x \in S$ lying in the
least ordinal block that meets $S$. If $x \in X_\omega$, then $\{x\}$ is open
in $X$, so $x$ is isolated in $S$. Otherwise $x = (\lambda + p, q)$ for some
nonzero countable limit ordinal $\lambda$ and $p, q \in \mathbb{N}$; by
construction, every set $K_{p,q,n,i}$ lies in $X_\lambda$, so the open
neighbourhood $V_0(x)$ contains only $x$ and points of earlier ordinal blocks.
Hence $V_0(x) \cap S = \{x\}$, and $x$ is isolated in $S$. Every nonempty subset
of $X$ therefore has an isolated point. $\blacksquare$
