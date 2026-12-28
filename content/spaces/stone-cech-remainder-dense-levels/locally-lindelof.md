---
value: false
status: lean
lean: TopologyByExample.RemainderLevels.not_locallyLindelof
---
In the original topology every nonempty open set $U$ is uncountable.
Otherwise deleting all but one point from $U$ would leave a singleton
$G_\delta$, which has nonempty interior by the
[almost P property](../stone-cech-remainder/almost-p-space.md),
contrary to the [absence of isolated points](../stone-cech-remainder/has-isolated-point.md).
Consequently, after removing any countable set from $U$ the remaining
$G_\delta$ is nonempty and, by the same property, contains a nonempty
[original clopen set](../stone-cech-remainder/index.md).

Suppose $W$ is a Lindelöf neighbourhood of $x\in D_0$ in the
refinement. It contains $U\cap T_0$ for some original open
neighbourhood $U$ of $x$. The set $W\cap D_0$ is closed and discrete
in $W$, hence countable. Choose a nonempty original clopen set
$V\subseteq U$ missing $W\cap D_0$. Then
$$
V\cap D_1=W\cap V\cap (Y\setminus T_1)
$$
is closed and discrete in $W$, so is also countable. But now
$V$ contains a nonempty original clopen set missing $D_1$,
contrary to density of that level in the original topology. $\blacksquare$
