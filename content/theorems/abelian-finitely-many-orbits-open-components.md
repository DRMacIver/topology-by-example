---
name: Open components from finitely many orbits of commuting homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits]
conclusion: open-components
status: lean
lean: TopologyByExample.AbelianClopens.openComponents
---
## Statement

Suppose the [homeomorphism group](../properties/abelian-homeomorphism-group.md)
of $X$ is abelian and has [finitely many orbits](../properties/finitely-many-orbits.md).
Then the [components of $X$ are open](../properties/open-components.md).

## Proof

Each orbit meets [at most two quasicomponents](abelian-orbit-quasicomponents.md),
so there are only finitely many quasicomponents. These form a partition
into closed sets, hence each is also open.

An open quasicomponent is connected. Otherwise its separation into
two relatively clopen sets would also be a separation by ambient
clopen sets, since the quasicomponent itself is clopen. Thus the
quasicomponents coincide with the components. $\blacksquare$
