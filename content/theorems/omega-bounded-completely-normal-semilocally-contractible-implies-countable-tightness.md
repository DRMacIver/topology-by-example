---
name: 'Countable tightness of semilocally contractible $\omega$-bounded completely normal Hausdorff spaces'
kind: implication
hypotheses: [t2, completely-normal, semilocally-contractible, omega-bounded]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.OrdinalContraction.local_tight
---
## Statement

Every [semilocally contractible](../properties/semilocally-contractible.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space $X$ has
[countable tightness](../properties/countable-tightness.md).

## Proof

Let $x\in\overline A$. As in the
[compact neighbourhood argument](omega-bounded-completely-normal-semilocally-contractible-implies-weakly-locally-compact.md),
choose a closed $\omega$-bounded neighbourhood $D$ of $x$ whose inclusion
in $X$ contracts to a point. Then $D$ has
[countable tightness](nullhomotopic-omega-bounded-subspaces.md).
Since $D$ is a neighbourhood, $x$ lies in the closure in $D$ of
$A\cap D$. A countable subset of $A\cap D$ witnessing this in $D$ also
witnesses $x\in\overline A$ in $X$. $\blacksquare$
