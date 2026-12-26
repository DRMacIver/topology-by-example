---
name: Every finite power of either factor of Todorčević’s pair is hereditarily separable
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Side.hereditarilySeparable
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  properties: [hereditarily-separable, separable]
---
## Statement

If $Z$ is the [left](../spaces/todorcevic-left/index.md) or [right](../spaces/todorcevic-right/index.md) factor of Todorčević’s pair and $I$ is any finite set, then $Z^I$ is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Suppose a subspace $A\subseteq Z^I$ has no countable dense subset. Choose points $x_\alpha\in A$ for $\alpha<\omega_1$ by transfinite recursion. At each stage $\alpha$ the earlier points form a countable set, so their closure in $A$ misses some $x_\alpha$. Take an open neighbourhood $U_\alpha$ of $x_\alpha$ in the product missing all earlier points. This is possible since the complement of their closure in $A$ is relatively open.

By [neighbourhood membership in the finite power](todorcevic-pair-neighbourhoods.md) there are $\alpha<\beta$ with $x_\alpha\in U_\beta$, contradicting the choice of $U_\beta$. $\blacksquare$
