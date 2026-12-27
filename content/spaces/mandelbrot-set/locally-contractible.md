---
value: true
status: lean
lean: TopologyByExample.MandelbrotSet.localContractible
---
## Proof

Take the [retraction with connected fibres](results/retraction.md) $r$ and a disc $D$
about $x\in M$. Let $V$ be the component of $x$ in $D\cap r^{-1}(D)$. It is open.
Since $r$ is idempotent, $r(V)$ is connected, contains $x$ and lies in
$D\cap r^{-1}(D)$. Thus $r(V)\subseteq V$.

The complement of $D\cap r^{-1}(D)$ is connected. It is the union of the complement
of $D$ and the connected fibres over points of $M$ outside $D$, each meeting that
complement. Adding the other components preserves connectedness, since the closure
of each meets the complement. Hence $V$ has connected complement. The Riemann mapping
theorem identifies this bounded domain with an open disc. Its contraction followed by
$r$ contracts $V\cap M$ inside itself. These relatively open sets form a neighbourhood
basis at $x$. $\blacksquare$
