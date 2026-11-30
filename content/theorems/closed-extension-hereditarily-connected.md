---
name: A closed extension is hereditarily connected iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: hereditarily-connected
status: lean
lean: TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff
---
## Statement

$X^+$ is [hereditarily connected](../properties/hereditarily-connected.md) if and only if $X$
is hereditarily connected.

## Proof

A space is hereditarily connected exactly when [its open sets form a chain](../properties/hereditarily-connected.md): of any two open
sets, one contains the other.

*If $X$ is hereditarily connected.* The open sets of $X^+$ are $\emptyset$ and the sets
$U \cup \{p\}$ with $U$ open in $X$. The empty set lies in every set, and for open sets $U$
and $V$ of $X$ with $U \subseteq V$ we have $U \cup \{p\} \subseteq V \cup \{p\}$. Since the
open sets of $X$ form a chain, so do those of $X^+$.

*If $X^+$ is hereditarily connected.* By the theorem that
[$X$ is a closed subspace of $X^+$](closed-extension-closed-subspace.md), $X$ carries the
subspace topology. A subset $A$ of $X$ is connected in $X^+$, and connectedness of $A$ depends
only on the topology $A$ inherits, which is the same from $X$ as from $X^+$. So $A$ is
connected in $X$. $\blacksquare$
