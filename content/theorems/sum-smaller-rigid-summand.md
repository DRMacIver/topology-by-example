---
name: A smaller rigid summand leaves the homeomorphism group unchanged
kind: general
concerns:
  properties: [connected, rigid, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.sum_actions_of_smaller
---
## Statement

Let $X$ be [connected](../properties/connected.md) and $Y$
[rigid](../properties/rigid.md) with $|Y|<|X|$. Extending
each homeomorphism of $X$ by the identity on $Y$ gives a group
isomorphism from the homeomorphism group of $X$ onto that of the
[sum](../operators/sum.md) $X\sqcup Y$.

## Proof

A homeomorphism of the sum takes $X$ into one summand, by
connectedness. This summand cannot be $Y$, since no injection
$X\to Y$ exists. Applying the same argument to the inverse shows
that $X$ maps onto itself. Hence $Y$ also maps onto itself, and
rigidity forces the restriction to $Y$ to be the identity.
Restriction to $X$ is therefore inverse to extension by the identity.
Extension respects composition, giving the isomorphism.
