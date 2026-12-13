---
value: independent
cases:
- axioms: [power-continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_power
- axioms: [~power-continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.CorkscrewMillerMainClosures.irregularLatticeRudinTree_not_power
---
Because $|H_{\mathcal{U}}^{\circ}| \le \aleph_1 \le |R|$ where $R$ is [Rudin's Dowker space](../rudin-dowker-space/index.md), the tree has the same cardinality $|X| = |R|$ as $R$. Thus $|X| \le 2^{\mathfrak{c}}$ if and only if $\aleph_\omega \le 2^{\mathfrak{c}}$, which is precisely the [cardinal comparison](../../axioms/power-continuum-at-least-aleph-omega.md) and its negation. $\blacksquare$
