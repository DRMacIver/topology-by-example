---
name: Changing the height coordinate
order: 7
status: lean
lean: TopologyByExample.PinchedCylinder.reparametrize_mk
---
## Statement

Let $g$ be a homeomorphism of $\mathbb R$ fixing all nonnegative integers. There is a homeomorphism of $P(d)$ taking $[x,t]$ to $[x,g(t)]$ for every $x$ and $t$.

## Proof

The map $(x,t)\mapsto(x,g(t))$ fixes both members of each pair to be identified. Composing it with $q$ therefore gives a continuous map constant on each fibre of $q$. It descends to a continuous self-map of the quotient. Replacing $g$ by $g^{-1}$ gives the inverse. $\blacksquare$
