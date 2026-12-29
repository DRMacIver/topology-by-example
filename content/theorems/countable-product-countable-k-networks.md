---
name: 'Countable $k$-networks in countable products'
kind: general
concerns: {properties: [countable-k-network]}
status: lean
lean: TopologyByExample.CountableKNetwork.pi
---
## Statement

A countable product of spaces with
[countable $k$-networks](../properties/countable-k-network.md)
has a countable $k$-network.

## Proof

Choose a countable $k$-network $\mathcal N_i$ in each factor $X_i$.
Take all cylinders
$$
  \{x:x_i\in N_i\text{ for all }i\in F\},
  \qquad N_i\in\mathcal N_i,
$$
where $F$ is a finite set of coordinates. There are countably
many choices of $F$ and countably many cylinders for each $F$.

Apply the [sequence test](k-network-sequence-tail-test.md).
Given $x_n\to x$ and a neighbourhood $U$ of $x$, take a basic
neighbourhood inside $U$ restricting finitely many coordinates
$i\in F$ to open sets $V_i$. For each $i\in F$ a tail of the
projected sequence together with its limit is a compact subset
of $V_i$. Cover it by a finite subfamily of $\mathcal N_i$
contained in $V_i$. Taking all combinations gives finitely many
cylinders inside $U$ covering a common tail of $(x_n)$.
$\blacksquare$
