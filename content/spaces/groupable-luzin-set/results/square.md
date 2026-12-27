---
name: The square fails the Menger property
status: lean
lean: TopologyByExample.GroupableLuzinSpace.square_not_menger
order: 3
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), $Y\times Y$ is
not [Menger](../../../properties/menger.md).

## Proof

For each $n$ use the open cover with members
$$
W_{n,k}=\{(x,y)\in Y^2:x(n)+y(n)<k\},\qquad k\in\mathbb Z.
$$
If finitely many members are selected at each round, let $b(n)$ be an
integer upper bound on the indices $k$ chosen in round $n$.
Write $b=x+y$ by the [full sumset property](full-sumset.md).
Then $(x,y)$ lies in none of the selected sets. $\blacksquare$
