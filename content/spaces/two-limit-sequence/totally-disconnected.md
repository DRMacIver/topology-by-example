---
value: true
status: lean
lean: TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
---
We show that every connected subset $C \subseteq X$ has at most one point.

*If $C$ contains a natural number $n$.* The set $\{n\}$ is open, and closed since
the space is [T₁](t1.md). So $C \subseteq \{n\}$, by the theorem that
[a preconnected set meeting a clopen set lies in it](../../theorems/preconnected-subset-clopen.md).

*If $C$ contains no natural number.* Then $C \subseteq \{a, b\}$. If $C = \{a, b\}$,
the sets $C \cap A_0 = \{a\}$ and $C \cap B_0 = \{b\}$ are disjoint, nonempty and
open in $C$, and their union is $C$; so $C$ is not connected. Hence $C$ has at
most one point. $\blacksquare$
