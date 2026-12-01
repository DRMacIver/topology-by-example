---
name: Cohen's modified ordinal plank
cross_ids:
  pi-base: S000207
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CohenModifiedPlank
  module: TopologyByExample.Spaces.CohenModifiedPlank
references:
  - {source: pi-base, locator: S000207}
forms:
  subject: Cohen's modified ordinal plank
---
## Definition

Let $X=\omega_1\times(\omega_1+1)$. Every point $(\alpha,\delta)$ with
$\delta<\omega_1$ is isolated. At $(\alpha,\omega_1)$ with $\alpha>0$, a
neighbourhood base consists of
$$(\beta,\alpha]\times(\gamma,\omega_1],\qquad \beta<\alpha,\quad\gamma<\omega_1.$$
At $(0,\omega_1)$, use $\{0\}\times(\gamma,\omega_1]$ instead.
These sets form a [clopen neighbourhood base](results/neighbourhoods.md).

## Description

The space is [completely normal](completely-normal.md),
[zero-dimensional](zero-dimensional.md), and [Hausdorff](t2.md).
It is [countably paracompact](countably-paracompact.md), but
[not metacompact](metacompact.md). The top edge is a
[closed copy of $\omega_1$](results/top-edge.md).
No point on that edge has a [compact neighbourhood](weakly-locally-compact.md)
or a [countable neighbourhood base](first-countable.md).
The carrier has [cardinality $\aleph_1$](results/cardinality.md).
