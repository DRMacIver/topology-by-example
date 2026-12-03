---
name: Connected P-spaces are strongly connected
kind: implication
hypotheses:
- p-space
- connected
conclusion: strongly-connected
status: lean
lean: TopologyByExample.PSpace.stronglyConnectedSpace
references:
- source: misra-1972
  locator: Proposition 5.1
---
## Statement

Every [connected](../properties/connected.md) [P-space](../properties/p-space.md) is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $X$ be a connected P-space, let $f : X \to \mathbb{R}$ be continuous, and let $x, y \in X$. The fibre $f^{-1}(\{f(x)\})$ is closed in $X$ because $\{f(x)\}$ is closed in $\mathbb{R}$. It is also a countable intersection of open sets, since
$$f^{-1}(\{f(x)\}) = \bigcap_{n \in \mathbb{N}} f^{-1}\bigl((f(x) - 1/(n+1),\, f(x) + 1/(n+1))\bigr),$$
and is therefore open in the P-space $X$. Because $f^{-1}(\{f(x)\})$ is clopen and contains $x$, connectedness of $X$ implies $f^{-1}(\{f(x)\}) = X$. In particular, $f(y) = f(x)$, so $f$ is constant. $\blacksquare$
