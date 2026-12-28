---
name: Weight from countable spread and local countable networks
kind: implication
hypotheses: [countable-spread, locally-countable-network]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.LocallyCountableNetwork.weight_of_countableSpread
---
## Statement

A space of [countable spread](../properties/countable-spread.md)
that [locally has a countable network](../properties/locally-countable-network.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

For each $x$ take an open neighbourhood $U_x$ with a countable network.
Well-order the space and retain $x$ if it lies in no $U_y$ for an earlier
retained $y$. Write $D$ for the set of retained points. The $U_y$ with
$y\in D$ cover the space.

Fix $x$. To each $y\in D\cap U_x$ assign a member of the countable
network of $U_x$ containing $y$ and contained in $U_y$. These members
are distinct, since no later retained point lies in $U_y$. This gives
countability of $D\cap U_x$.

Thus $D$ is locally countable and still has countable spread, so
[its size is at most $\mathfrak c$](locally-countable-countable-spread-implies-cardinality-at-most-c.md).
Each $U_y$ has [at most $\mathfrak c$ open subsets](countable-network-implies-weight-at-most-c.md),
since each is a union of network members. Taking all such open sets
for $y\in D$ gives the required base. $\blacksquare$
