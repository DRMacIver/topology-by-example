---
property: has-isolated-point
value: false
when: [infinite]
status: lean
lean: TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
---
Let $x \in X$. If $\{x\}$ were open, its complement $X \setminus \{x\}$ would be
finite, and then $X = \{x\} \cup (X \setminus \{x\})$ would be finite. Since $X$
is infinite, no singleton is open. $\blacksquare$

Since $X$ is nonempty, the space is not scattered, by the theorem that
[a scattered space with no isolated point is empty](../../../theorems/scattered-no-isolated-point-implies-subsingleton.md).
When $X$ is also countable, the space is [countable](countable.md) and [T₁](t1.md),
so it is not of second category, by the theorem that
[a countable T₁ space of second category has an isolated point](../../../theorems/countable-t1-second-category-implies-isolated-point.md).
