---
name: Retained stages are dense in a split inverse limit
kind: general
status: lean
lean: TopologyByExample.SequentialInverseLimit.dense_retainedStage_union
---
## Statement

Let $(X_n,f_n)$ be an inverse sequence of nonempty topological spaces,
with continuous maps $s_n:X_n\to X_{n+1}$ satisfying $f_n\circ s_n=\mathrm{id}$.
The retained copy $\iota_n(X_n)$ is obtained by applying successive $s_j$
above coordinate $n$ and successive $f_j$ below it. Then
$$\bigcup_{n\ge0}\iota_n(X_n)$$
is dense in the inverse limit.

## Proof

For $x=(x_i)$ in the inverse limit, consider $\iota_n(x_n)$.
For every fixed $i$, its $i$th coordinate equals $x_i$ whenever $n\ge i$,
by the bonding equations. Hence $\iota_n(x_n)\to x$ in the product
topology. Every term belongs to the displayed union, so that union is
dense. $\blacksquare$
