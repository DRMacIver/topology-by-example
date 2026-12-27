---
name: 'Removing a point over a nonisolated label'
kind: general
concerns: {properties: [has-cut-point, connected, t1]}
status: lean
lean: TopologyByExample.IsMappingCylinder.isPreconnected_compl_positive
---
## Statement

Suppose a $T_1$ [mapping cylinder](cylinder-deformation.md) has
connected base $A$. If $s$ is a nonisolated label, deleting
$q(t,s)$ for $t>0$ leaves a connected space.

## Proof

Keep $A$ and all the intervals for the labels other than $s$.
Their union is connected since each interval meets $A$.
For every $u>0$, the point $q(u,s)$ belongs to the closure of
$\{q(u,r):r\ne s\}$ since $s$ is nonisolated and $q$ is continuous.
The connected union is therefore dense in the complement. $\blacksquare$
