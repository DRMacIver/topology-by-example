---
property: countable-fan-tightness
value: false
when: [first-countable, crowded, hausdorff, baire, nonempty]
status: lean
lean: TopologyByExample.ThinDeletion.no_fan
---
Fix $p$ and a decreasing original open neighbourhood base
$(U_n)$ at $p$. In $X_\kappa$ the point $p$ belongs to the
[closure](../results/closure.md) of each $U_n\setminus\{p\}$,
since each original neighbourhood of $p$ meets that set in a
set with nonempty interior. For any finite choices
$B_n\subseteq U_n\setminus\{p\}$, the
[union of the choices](../results/choices.md) is an allowed
deletion missing $p$. Its complement is therefore a refined
neighbourhood of $p$ missing every choice. $\blacksquare$
