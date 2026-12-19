---
value: false
status: lean
lean: TopologyByExample.UnitPseudocircle.not_trivialFirst
---
Choose an injection $\alpha\mapsto r_\alpha$ from $\omega_1$ into
$\mathbb R$, possible since $\mathbb R$ is uncountable. Map $X$ into
the space of [cocountable copies](../../operators/cocountable-copies.md)
of $C$ by sending $C$ identically to the central copy, $e$ to its
point $a_0$ and $t_\alpha$ to $a_0$ in the copy indexed by $r_\alpha$.

This map is continuous. The inverse image of an open set has open
trace on $C$. If it contains $a_0$, it contains all of $T$. If it
meets $C\cup\{e\}$, the open set contains all but countably many
whole copies. The omitted indices form a bounded subset of
$\omega_1$, so the inverse image contains a tail of $T$.

The inclusion of $C$ in $X$ is continuous by the definition of the
topology. Its composite with the map above is the central inclusion,
which [induces an isomorphism on homology](../../theorems/cocountable-copies-homology.md).
Thus $H_1(C;\mathbb Z)$ [is infinite cyclic](../pseudocircle/results/first-homology.md)
and injects into $H_1(X;\mathbb Z)$. $\blacksquare$
