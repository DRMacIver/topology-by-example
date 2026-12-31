---
name: 'Testing relative closedness in a compactly coherent KC space'
kind: general
concerns: {properties: [k1-space, kc-space]}
status: lean
lean: TopologyByExample.CompactTests.onOpens_of_compactlyCoherent
---
## Statement

Let $U$ be open in a [compactly coherent](../properties/k1-space.md)
[KC](../properties/kc-space.md) space $X$. Suppose $A\subseteq X$
and $A\cap L$ is closed in $L$ for each compact $L\subseteq U$.
Then $(X\setminus U)\cup A$ is closed in $X$. Equivalently,
$A\cap U$ is closed in $U$.

## Proof

Put $E=(X\setminus U)\cup A$. For each compact $K\subseteq X$,
take a cover of $K\cap E$ by open sets in $X$. Finitely many
of them cover the compact set $K\setminus U$. Remove their union
from $K$ to leave a compact subset $L$ of $U$. Now $L\cap E=L\cap A$
is closed in $L$ and therefore compact. Finitely many more members
of the cover suffice.

Thus $K\cap E$ is compact. The KC condition makes it closed in
$X$, hence in $K$. Compact coherence gives closedness of $E$.
$\blacksquare$
