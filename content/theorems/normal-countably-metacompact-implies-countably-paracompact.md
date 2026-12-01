---
name: Normal countably metacompact spaces are countably paracompact
kind: implication
hypotheses: [normal, countably-metacompact]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact
---
## Statement

Every [normal](../properties/normal.md),
[countably metacompact](../properties/countably-metacompact.md) space is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $F_0 \supseteq F_1 \supseteq \cdots$ be closed sets with empty intersection.
By the [closed-set criterion for countable metacompactness](countably-metacompact-decreasing-closed-sets.md),
there are open sets $H_n \supseteq F_n$ with empty intersection.
[Normality](../properties/normal.md) gives open sets $G_n$ satisfying
$F_n \subseteq G_n \subseteq \overline{G_n} \subseteq H_n$.
Consequently $\bigcap_n \overline{G_n} = \emptyset$.
The [closed-set criterion for countable paracompactness](perfectly-normal-implies-countably-paracompact.md)
now applies. $\blacksquare$
