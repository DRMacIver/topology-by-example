---
name: Closed compact neighbourhoods in countably paracompact meta-Lindelöf Scott spaces
kind: implication
hypotheses: [scott, countably-paracompact, meta-lindelof]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ScottTopologySpace.locallyRelativelyCompact_of_countablyParacompact_meta
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with the
[Scott topology](../properties/scott.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Follow the [submetacompact case](scott-countably-paracompact-submetacompact-implies-locally-relatively-compact.md).
The [Kolmogorov quotient preserves the meta-Lindelöf property](kolmogorov-quotient-meta-lindelof.md),
so we may again assume $X$ is $T_0$. Countable paracompactness
makes each $F_y=\overline{\uparrow y}$ countably compact. Since
$F_y$ is closed it inherits the meta-Lindelöf property, and is
therefore [compact](countably-compact-meta-lindelof-implies-compact.md).

The rest of the argument uses only compactness of the $F_y$,
the Scott topology, $T_0$ and countable paracompactness. Thus
each point has a closed compact neighbourhood. $\blacksquare$

It follows that $X$ is
[strongly paracompact](scott-locally-relatively-compact-implies-strongly-paracompact.md).
