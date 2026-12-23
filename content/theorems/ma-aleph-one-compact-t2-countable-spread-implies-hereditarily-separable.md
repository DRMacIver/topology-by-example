---
name: Under $\mathsf{MA}(\aleph_1)$, compact Hausdorff spaces of countable tightness and countable spread are hereditarily separable
kind: implication
hypotheses:
- compact
- t2
- countable-tightness
- countable-spread
conclusion: hereditarily-separable
status: lean
axioms:
- martins-axiom-aleph-one
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_countableSpread_hereditarilySeparable
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md). Then every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space with [countable tightness](../properties/countable-tightness.md) and [countable spread](../properties/countable-spread.md) is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Let $X$ be such a space and $A \subseteq X$. The closure $\overline{A}$ is compact Hausdorff, and it inherits countable tightness and countable spread from $X$. A space of countable spread [satisfies the countable chain condition](countable-spread-implies-countable-chain-condition.md). By [the corresponding theorem on compact spaces with the countable chain condition](ma-aleph-one-compact-t2-ccc-countably-tight-implies-separable.md), $\overline{A}$ has a countable dense subset $D$.

By countable tightness every $d \in D$ lies in the closure of a countable set $C_d \subseteq A$. The countable set $C = \bigcup_{d \in D} C_d$ is contained in $A$, and its closure contains $D$, and so contains $\overline{A}$. Thus $C$ is dense in $A$. $\blacksquare$
