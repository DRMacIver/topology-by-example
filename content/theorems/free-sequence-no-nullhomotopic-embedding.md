---
name: 'Free sequences with compact initial closures obstruct contraction'
kind: general
concerns:
  properties: [compact, t2, completely-normal, contractible]
status: lean
lean: TopologyByExample.OrdinalContraction.no_free
---
## Statement

Suppose $X$ admits an embedding into a
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space which is homotopic to a constant map.
Then $X$ has no
[free $\omega_1$-sequence](countably-compact-no-free-implies-countable-tightness.md)
whose initial segments have [compact](../properties/compact.md) closures.

## Proof

Suppose $(x_\alpha)_{\alpha<\omega_1}$ were such a sequence. For each
$\alpha$ put
$$
K_\alpha=\overline{\{x_\beta:\beta<\alpha\}},\qquad
R_\alpha=\overline{\{x_\beta:\alpha\le\beta<\omega_1\}}.
$$
Freeness says that $K_\alpha$ misses $R_\alpha$. Their union contains
the closure of the entire sequence. Thus $K_\alpha$ is open in
$F=\bigcup_\beta K_\beta$, with complement $F\cap R_\alpha$. Also
$x_\alpha\in K_{\alpha+1}\setminus K_\alpha$, so $K_\alpha$ is a
proper subset of $F$. The increasing compact sets $K_\alpha$ give the
[obstruction to contracting the embedding](compact-sections-prevent-nullhomotopic-embedding.md).
$\blacksquare$
