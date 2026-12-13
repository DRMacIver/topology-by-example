---
name: Monotonically normal spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [monotonically-normal]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwise_of_monotoneNormal
---
## Statement

Monotonically normal spaces are hereditarily collectionwise normal.

## Proof

First restrict the operator to any subspace $Y$. For each relatively open set $U$, choose an ambient open set $U'$ with $U'\cap Y=U$. Use $\mu(x,U')\cap Y$ at each $x\in U$. The intersection condition is preserved because the centres lie in $Y$.

Now work in $Y$. Given a discrete family of closed sets, choose at each point $x$ of their union an open neighbourhood $U_x$ meeting only the member containing $x$. Expand each member by taking the union of $\mu(x,U_x)$ over its points. If two expansions meet, a centre belonging to one member lies in the chosen neighbourhood of a centre belonging to the other. Hence the members are the same. $\blacksquare$
