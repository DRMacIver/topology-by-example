---
name: Open components from open orbits of commuting homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, open-orbits]
conclusion: open-components
status: lean
lean: TopologyByExample.AbelianClopens.openComponents_of_openOrbits
---
## Statement

Suppose the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
of $X$ is abelian and all its [orbits are open](../properties/open-orbits.md).
Then the [components of $X$ are open](../properties/open-components.md).

## Proof

Each orbit meets [at most two quasicomponents](abelian-orbit-quasicomponents.md).
For any point $x$, remove from its orbit the other quasicomponent if
there is one. Quasicomponents are closed, so what remains is an open
neighbourhood of $x$ in its quasicomponent. Thus all quasicomponents
are open.

An open quasicomponent is connected. Otherwise its separation into
two relatively clopen sets would also be a separation by ambient
clopen sets, since the quasicomponent itself is clopen. Thus the
quasicomponents coincide with the components. $\blacksquare$
