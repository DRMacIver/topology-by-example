---
property: omega-resolvable
value: true
when: [infinite]
status: lean
lean: TopologyByExample.MartinPower.split_resolvable
lean_proof: 'TopologyByExample.MartinPower.split_resolvable A I'
---
Write $X^I$ as $(X^I)^{\mathbb N}$ using a bijection between
$I$ and $\mathbb N\times I$. In $X^I$ choose distinct points
$p_n$ by starting with a constant tuple and changing its value
at a different coordinate each time.

For each $n$ take the sequences eventually equal to $p_n$.
This set is dense because every nonempty basic open box leaves
all but finitely many entries unrestricted. The sets for distinct
$n$ are disjoint. $\blacksquare$
