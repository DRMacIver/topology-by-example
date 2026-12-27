---
name: 'A limit of pairs with prescribed labels'
order: 13
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.paired
---
## Statement

Suppose $H\subseteq X^2$ contains the pairs
$((a_0,y_0),(a_1,y_1))$ for $(a_0,a_1)$ in an uncountable set
$S\subseteq C^2$ with countable horizontal and vertical sections.
Suppose also that all such pairs over $\overline S$ are off the
diagonal. Then $H$ has an accumulation point in $X^2$.

## Proof

Take a countable dense sequence in $S$, lift it with the two
fixed labels and use this sequence in every row. The
[splitting lemma](fusion.md) gives injections witnessing eligibility,
since each pair over the closure has distinct entries. Richness
selects pairs from $H$ converging in both coordinates. Every chosen
pair differs from the limit by code avoidance. $\blacksquare$
