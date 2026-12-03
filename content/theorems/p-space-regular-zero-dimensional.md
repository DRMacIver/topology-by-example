---
name: Regular P-spaces are zero-dimensional
kind: implication
status: lean
lean: TopologyByExample.PSpace.zeroDimensionalSpace
references:
- source: misra-1972
  locator: Proposition 3.2 and the following corollary
hypotheses:
- p-space
- regular
conclusion: zero-dimensional
---
## Statement

Every [regular](../properties/regular.md) [P-space](../properties/p-space.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Let $X$ be a regular P-space, let $x \in X$, and let $U \subseteq X$ be an open neighbourhood of $x$. Set $V_0 = U$, and using regularity choose recursively for each $n \in \mathbb{N}$ an open neighbourhood $V_{n+1}$ of $x$ with $\overline{V_{n+1}} \subseteq V_n$.

Set $V = \bigcap_{n \in \mathbb{N}} V_n$. Because $X$ is a P-space, $V$ is open; moreover, $x \in V \subseteq V_0 = U$. Since $V_n \subseteq \overline{V_n}$ and $\overline{V_{n+1}} \subseteq V_n$ for every $n$, we have
$$V = \bigcap_{n \in \mathbb{N}} V_n \subseteq \bigcap_{n \in \mathbb{N}} \overline{V_n} \subseteq \bigcap_{n \in \mathbb{N}} \overline{V_{n+1}} \subseteq \bigcap_{n \in \mathbb{N}} V_n = V,$$
so $V = \bigcap_{n \in \mathbb{N}} \overline{V_n}$ is also closed. Thus every point has a neighbourhood base of clopen sets, and $X$ is zero-dimensional. $\blacksquare$
