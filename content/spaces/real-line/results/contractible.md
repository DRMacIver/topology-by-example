---
name: The real line is contractible
status: lean
lean: TopologyByExample.RealLine.contractibleSpace
order: 3
references:
  - {source: willard, locator: "32.1, 32.6, 32.8", note: "homotopy, contractible spaces, homotopy equivalence"}
---
## Statement

Two continuous maps $f, g : X \to Y$ are *homotopic* if there is a continuous map
$H : X \times [0, 1] \to Y$ with $H(x, 0) = f(x)$ and $H(x, 1) = g(x)$ for all
$x \in X$. The real line is *contractible*: there are continuous maps
$f : \mathbb{R} \to P$ and $g : P \to \mathbb{R}$, where $P$ is a one-point
space, such that $f \circ g$ is homotopic to the identity of $P$ and $g \circ f$
is homotopic to the identity of $\mathbb{R}$.

## Proof

Let $P = \{p\}$, let $f$ be the constant map to $p$ and let $g(p) = 0$. Both are
continuous. The composite $f \circ g$ is the identity of $P$, which is homotopic
to itself through $H(p, t) = p$. The composite $g \circ f$ is the constant map
$0$, and $H(x, t) = (1 - t)x$ is continuous on $\mathbb{R} \times [0, 1]$, with
$H(x, 0) = x$ and $H(x, 1) = 0$. So $g \circ f$ is homotopic to the identity of
$\mathbb{R}$, since homotopy is a symmetric relation (replace $H(x, t)$ by
$H(x, 1 - t)$). $\blacksquare$
