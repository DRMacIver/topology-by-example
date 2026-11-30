---
value: false
status: lean
lean: TopologyByExample.Rationals.not_hasIsolatedPoint
---
Let $q \in \mathbb{Q}$. Every ball $B(q, r)$ with $r > 0$ contains the rational
$q + r/2 \ne q$, so no ball around $q$ lies in $\{q\}$, and $\{q\}$ is not open.
$\blacksquare$

Since $\mathbb{Q}$ is nonempty, it is therefore not scattered, by the theorem that
[a scattered space with no isolated point is empty](../../theorems/scattered-no-isolated-point-implies-subsingleton.md).
Since it is [countable](countable.md) and [T₁](../../properties/t1.md), it is not
of second category, by the theorem that
[a countable T₁ space of second category has an isolated point](../../theorems/countable-t1-second-category-implies-isolated-point.md).
