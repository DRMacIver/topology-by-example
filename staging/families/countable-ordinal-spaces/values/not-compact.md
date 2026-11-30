---
property: compact
value: false
when: [limit]
status: lean
lean: TopologyByExample.OrdinalSpace.not_compactSpace
---
The open sets $[0, s] = \{t : t < s + 1\}$, $s < \alpha$, cover the space. A finite
subfamily is nonempty or empty; in the first case its union is $[0, m]$ for the
largest $s = m$ among its members, and since $\alpha$ is a limit ordinal, $m + 1 < \alpha$
is a point of the space outside this union. In the second case the union is empty,
while the space contains $0$, since a limit ordinal is not $0$. So no finite subfamily
covers the space. $\blacksquare$
