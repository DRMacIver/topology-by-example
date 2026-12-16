---
name: P-spaces have property $\alpha_1$
kind: implication
hypotheses: [p-space]
conclusion: alpha-1
status: lean
lean: TopologyByExample.PSpace.alphaOne
cross_ids:
  pi-base: [T000896]
---
## Statement

Every [P-space](../properties/p-space.md) has
[property $\alpha_1$](../properties/alpha-1.md).

## Proof

Let $(S_n)$ be a sequence of countably infinite sets converging to $x$.
In the countable subspace $Y=\{x\}\cup\bigcup_n S_n$, the point $x$
has a least neighbourhood. Indeed, for each point of $Y$ omitted by some
open neighbourhood of $x$, choose one such neighbourhood. Their intersection
is open by the P-space property and its trace on $Y$ is contained in
every neighbourhood of $x$ in $Y$.

Intersect this least neighbourhood with $\bigcup_n S_n$. The resulting
countable set contains almost all of every $S_n$, so it is infinite,
and it lies in every neighbourhood of $x$, so it converges to $x$.
$\blacksquare$
