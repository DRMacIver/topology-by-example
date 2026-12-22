---
name: Every hereditarily connected space is Lindelöf or countably compact
kind: implication
hypotheses: [hereditarily-connected, ~lindelof]
conclusion: countably-compact
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.countablyCompact_of_not_lindelof
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space
that fails to be [Lindelöf](../properties/lindelof.md) is
[countably compact](../properties/countably-compact.md).

## Proof

Suppose that $X$ fails to be countably compact. Take a countable open cover
$(U_n)$ with no finite subcover. Each $U_n$ is proper, so choose
$x_n\in X\setminus U_n$.

Given an arbitrary open cover of $X$, choose a member $V_n$ containing
$x_n$ for each $n$. The open sets form a chain under inclusion, so
$U_n\subseteq V_n$. The sets $V_n$ therefore form a countable subcover,
showing that $X$ is Lindelöf. $\blacksquare$
