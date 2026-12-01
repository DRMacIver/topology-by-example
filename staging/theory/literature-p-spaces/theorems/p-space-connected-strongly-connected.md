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

Every connected P-space is strongly connected.

## Proof

Let $f : X \to \mathbb{R}$ be continuous and let $x,y \in X$. The fibre $f^{-1}(\{f(x)\})$ is closed. It is also a countable intersection of open sets, by writing $\{f(x)\}$ as the intersection of open intervals centred at $f(x)$. Thus the fibre is open in $X$. It contains $x$, so connectedness forces it to be all of $X$. In particular $f(y)=f(x)$. $\blacksquare$
