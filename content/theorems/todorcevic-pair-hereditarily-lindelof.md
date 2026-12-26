---
name: Every finite power of either factor of Todorčević’s pair is hereditarily Lindelöf
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Side.hereditarilyLindelof
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  properties: [hereditarily-lindelof, lindelof]
---
## Statement

If $Z$ is the [left](../spaces/todorcevic-left/index.md) or [right](../spaces/todorcevic-right/index.md) factor of Todorčević’s pair and $I$ is any finite set, then $Z^I$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Suppose $A\subseteq Z^I$ has a relatively open cover with no countable subcover. Write each member as the trace of an open set in the product. For $\alpha<\omega_1$ in turn, choose a point $x_\alpha\in A$ outside all previously chosen members and choose a cover member $A\cap U_\alpha$ containing $x_\alpha$. This is possible because the previous choices form a countable family.

Then $U_\alpha$ is an open neighbourhood of $x_\alpha$ in the product and $x_\beta\notin U_\alpha$ whenever $\alpha<\beta$. This contradicts the [neighbourhood membership theorem](todorcevic-pair-neighbourhoods.md). Hence every subspace is Lindelöf. $\blacksquare$
