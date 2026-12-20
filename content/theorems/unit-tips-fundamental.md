---
name: Fundamental groups after adjoining isolated points and a unit
kind: general
concerns: {properties: [abelian-fundamental-group, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.UnitTips.fundamental
---
## Statement

For any space $C$ and any $p,x\in C$, inclusion into
[$X(C,p)$](unit-tips-h-space.md) induces an injection
$\pi_1(C,x)\to\pi_1(X(C,p),x)$.

## Proof

Choose distinct real numbers $r_\alpha$ for $\alpha<\omega_1$,
possible by uncountability of the reals. Map $X(C,p)$ to the
[space of cocountable copies](../operators/cocountable-copies.md)
of $C$ by sending $C$ identically to the central copy, $e$ to the
central point $p$ and $t_\alpha$ to the copy of $p$ indexed by $r_\alpha$.

The inverse image of an open set has open trace on $C$. If it contains
$p$, it contains every $t_\alpha$. If it meets $C\cup\{e\}$, the open
set contains all but countably many outer copies in their entirety.
The exceptional ordinals are bounded in $\omega_1$, so the inverse
image contains a tail of $T$. This proves continuity.

The composite with the inclusion of $C$ is the central inclusion,
which [induces an isomorphism on fundamental groups](cocountable-copies-fundamental-groups.md).
The first map therefore induces an injection. $\blacksquare$
