---
name: 'An $\omega$-bounded subspace that contracts in a completely normal Hausdorff space is compact and countably tight'
kind: general
concerns:
  properties: [omega-bounded, t2, completely-normal, compact, countable-tightness, contractible]
status: lean
lean: TopologyByExample.OrdinalContraction.compact_tight
---
## Statement

Let $X$ be an [$\omega$-bounded](../properties/omega-bounded.md) space
and $Y$ a [completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space. If some embedding $X\hookrightarrow Y$
is homotopic to a constant map, then $X$ is [compact](../properties/compact.md)
and has [countable tightness](../properties/countable-tightness.md).

## Proof

Every initial segment of an $\omega_1$-sequence in $X$ is countable,
so its closure is compact. Thus the
[free sequence obstruction](free-sequence-no-nullhomotopic-embedding.md)
rules out free $\omega_1$-sequences in $X$. This
[gives compactness](omega-bounded-no-free-implies-compact.md).
Since $X$ is Hausdorff, the absence of free $\omega_1$-sequences also
[gives countable tightness](countably-compact-no-free-implies-countable-tightness.md).
$\blacksquare$
