---
value: true
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.omegaBounded
---
## Proof

Let $A \subseteq \Omega$ be countable. The set of all coordinates of points of $A$ that are
strictly less than $\omega_1$ is a countable subset of $[0, \omega_1)$, so it is bounded above by
some countable ordinal $\alpha < \omega_1$, since
[countable sets of countable ordinals are bounded](../omega-one/results/countable-sets-bounded.md).
Every point of $A$ has at least one coordinate below $\omega_1$, so $A$ lies in
$$K_\alpha = ([0, \alpha] \times W) \cup (W \times [0, \alpha]).$$

Because $[0, \alpha]$ is closed in the compact space $W$, both rectangles $[0, \alpha] \times W$
and $W \times [0, \alpha]$ are compact, so $K_\alpha$ is compact. Since $K_\alpha$ misses
$(\omega_1, \omega_1)$ and $\Omega$ is [Hausdorff](t2.md), $K_\alpha$ is closed in $\Omega$. Thus
the closure of $A$ in $\Omega$ is a closed subset of the compact set $K_\alpha$, hence compact.
$\blacksquare$
