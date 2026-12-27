---
name: 'A countable power is Čech complete iff its base is'
kind: transfer
operator: countable-power
rule: iff-all
property: cech-complete
status: lean
lean: TopologyByExample.CechCompleteSpace.power_iff
---
## Statement

The countable power $X^{\mathbb N}$ is
[Čech complete](../properties/cech-complete.md) if and only if $X$ is.

## Proof

*From the base to the power.* Use the
[countable product theorem](cech-complete-countable-products.md).

*From the power to the base.* If the power is Čech complete it is
Hausdorff, so its diagonal copy of $X$ is closed. Indeed this copy is the
equaliser of the identity and the continuous map replacing a sequence
by the constant sequence with its first term. In a Hausdorff compactification
where the power is $G_\delta$, the diagonal is the intersection of the power
with its closure. It is therefore $G_\delta$ in its own closure, which is a
Hausdorff compactification of $X$. $\blacksquare$
