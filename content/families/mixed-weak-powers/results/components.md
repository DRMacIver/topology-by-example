---
name: 'Connected components'
order: 1
status: lean
lean: TopologyByExample.WeakProduct.Switch.component_iff
---
## Statement

Two points of $M(G,I,L)$ lie in the same connected component if
and only if they have the same set of active coordinates.

## Proof

*Equal active sets give a common component.* For points $x,y$
with the same active set, put $F=S(x)\cup S(y)$. In $G^F$ read
the entries at active coordinates of $F$, putting $\star$ in
the inactive ones. Outside $F$ use the centre. This defines a
continuous map into $M(G,I,L)$ whose image contains $x$ and $y$.
The image is connected since $G$ is connected.

*A component has a fixed active set.* At each coordinate,
membership in $G$ is a continuous test with values in a discrete
pair. Every such test is constant on connected sets. $\blacksquare$
