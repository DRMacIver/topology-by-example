---
name: Hereditarily connected spaces are ultraconnected
kind: implication
hypotheses: [hereditarily-connected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace
cross_ids:
  pi-base: [T000546, T000091, T000547, T000036]
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md) space is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Let $X$ be hereditarily connected and $x, y \in X$. Of any two points of a
hereditarily connected space, one lies in the closure of the other. If
$y \in \overline{\{x\}}$, then $y \in \overline{\{x\}} \cap \overline{\{y\}}$;
otherwise $x \in \overline{\{y\}}$ and $x \in \overline{\{x\}} \cap \overline{\{y\}}$.
Either way the closures of $x$ and $y$ meet. $\blacksquare$
