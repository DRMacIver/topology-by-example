---
value: false
status: lean
lean: TopologyByExample.ScatteredDoubleInterval.not_locallyLindelof
---
Suppose each upper point $(t,1)$ has a Lindelöf neighbourhood
$L_t$. Choose an open neighbourhood $V_t$ of $t$ in the unit
interval $I$ with $V_t\times\{0\}\subseteq L_t$. By compactness
finitely many $V_t$ cover $I$. The union $L$ of the corresponding
$L_t$ is Lindelöf and contains the whole lower layer.

The upper points in $L$ form a closed discrete subspace of $L$,
so their coordinates form a countable set $A$. The uncountable
$G_\delta$ set $I\setminus A$ is Polish and therefore
[contains a Cantor set](../../theorems/uncountable-polish-contains-cantor-set.md)
$C$. Since $C$ is compact, it is closed in $I$. Its inverse image
under projection restricted to $L$ is $C\times\{0\}$. This gives
an uncountable closed discrete subspace of $L$, a contradiction. $\blacksquare$
