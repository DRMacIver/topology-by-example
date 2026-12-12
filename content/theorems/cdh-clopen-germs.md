---
name: Continuum many germs inside a clopen neighbourhood of a non-isolated point
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, open-orbits]
status: lean
lean: TopologyByExample.HomeoGroups.mk_germsFixing_clopen
---
## Statement

Let $X$ be [second-countable](../properties/second-countable.md) and [countable dense homogeneous](../properties/countable-dense-homogeneous.md). Suppose $C$ is a clopen neighbourhood of a non-isolated point $x$ and $K\subseteq X$ meets $C$ in only finitely many points. The homeomorphisms fixing $x$, $K$ and $X\setminus C$ pointwise realise exactly $2^{\aleph_0}$ distinct [germs at $x$](cdh-finite-stabiliser-germs.md).

## Proof

The [orbits are open](second-countable-cdh-implies-open-orbits.md). Apply [clopen localisation](open-orbits-clopen-localisation.md) with $F=\{x\}\cup(K\cap C)$ to obtain a finite set $E$. Even after fixing $E$ and $x$ pointwise, [continuum many germs remain](cdh-finite-stabiliser-germs.md). Localisation realises each of these by a homeomorphism fixing $F$ and the complement of $C$ pointwise, hence fixing $K$ pointwise too. The [whole group has size continuum](cdh-second-countable-finite-stabiliser.md). $\blacksquare$
