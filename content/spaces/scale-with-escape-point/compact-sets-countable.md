---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ScaleEscape.compactSetsCountable
  - axioms: ['~bounding-number-aleph-one']
    value: false
    status: lean
    lean: TopologyByExample.ScaleEscape.not_compactSetsCountable
---
Suppose [$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md).
Let $C$ be compact. Adjoining $p$ preserves compactness, so the scale
functions of the ordinals in $C$ have a
[common pointwise bound](results/compact-sets.md) $g$.
Choose $\beta<\mathfrak b$ such that $g$ does not eventually dominate
$f_\beta$. Every ordinal $\alpha$ in $C$ is then below $\beta$, since
$\beta\leq\alpha$ would give $f_\beta\leq^*f_\alpha\leq g$.
As $\beta$ is a countable ordinal, $C$ is countable.

If $\mathfrak b>\aleph_1$, the space is still [uncountable](countable.md)
and [K-analytic](k-analytic.md), so
[it has an uncountable compact subset](../../theorems/k-analytic-countable-compact-sets-imply-countable-above-aleph-one.md).
$\blacksquare$
