---
value: false
status: lean
lean: TopologyByExample.TaggedLevels.Blocks.not_homogeneous
---
Let $\varepsilon$ be the empty word. The point $p=(2,\varepsilon,0)$
belongs to every trace, so [every set converges to $p$](results/convergence.md).
The union of any sequence of countably infinite sets converges to $p$. Thus
both [$\alpha_1$](../../properties/alpha-1.md) and the
[full transversal dichotomy](../../properties/full-transversal-dichotomy.md)
hold at $p$.

A homeomorphism taking $0$ to $p$ would carry any family of rows
converging to $0$ to one converging to $p$. Pulling the union back
would give a set converging to $0$ and containing every row. This
contradicts the [failure of the full dichotomy at $0$](full-transversal-dichotomy.md).
$\blacksquare$

In particular the space [fails to be bihomogeneous](../../theorems/bihomogeneous-implies-homogeneous.md).
