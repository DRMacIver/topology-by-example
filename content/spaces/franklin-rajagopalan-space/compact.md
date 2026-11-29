---
value: false
status: lean
lean: TopologyByExample.FranklinRajagopalan.not_compactSpace
---
## Proof

The set of indices is closed, since its complement $\mathbb{N}$ is open. It is
not compact. The open sets $D_\alpha$, $\alpha < \tau$, cover it, since
$\alpha \in D_\alpha$. Finitely many of them, $D_{\alpha_1}, \dots, D_{\alpha_k}$,
contain only indices $\beta \le \max_i \alpha_i$ (no indices at all if $k = 0$),
and $\tau$ has no greatest element, so they do not cover the indices. A closed
subset of a compact space is compact, so $X$ is not compact. $\blacksquare$
