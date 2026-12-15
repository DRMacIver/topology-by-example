---
value: false
status: lean
lean: TopologyByExample.LuzinLevels.not_countablyMetacompact
lean_proof: TopologyByExample.LuzinLevels.not_countablyMetacompact required_pos_diamond
---
The sets $F_m=\{x:h(x)\ge m\}$ are closed because the chosen sequences
never increase height. Every open $U_m\supseteq F_m$ misses only
countably many points at height zero. Otherwise the missed points have
a nonempty [open region of condensation](results/regions.md) at
height zero, by the [Luzin condition](results/labels.md) and the
construction of that region. Applying [simultaneous closure](results/simultaneous.md)
to this set twice gives a point of its closure at height $m$,
impossible since the closure misses $U_m$.

Suppose the countable cover by the complements of $F_m$ has a
point-finite open refinement. Let $U_m$ be the union of all
refining sets meeting $F_m$. Every refining set has bounded height,
so point finiteness gives $\bigcap_m U_m=\varnothing$. Yet the
intersection contains all but countably many points at height zero,
an uncountable set. $\blacksquare$
