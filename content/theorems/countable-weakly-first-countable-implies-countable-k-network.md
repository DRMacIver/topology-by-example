---
name: A countable $k$-network from weak bases on a countable space
kind: implication
hypotheses: [countable, weakly-first-countable]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.RadialMore.Weak.countableKNetwork
lean_proof: "@TopologyByExample.RadialMore.Weak.countableKNetwork X t h1 h2"
---
## Statement

Every [countable](../properties/countable.md)
[weakly first countable](../properties/weakly-first-countable.md)
space has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

Choose a decreasing weak base $B_n(x)$ at each point. Take the
saturations of all these sets, where the saturation of $B$ is the
intersection of all open sets containing $B$. This family is countable.

Given a nonempty compact set $K$ in an open set $U$, choose
$B(x)=B_{n(x)}(x)\subseteq U$ for each $x\in U$. Its saturation
$W(x)$ still lies in $U$. Enumerate $U$ as $(x_i)$, allowing repetitions.
Suppose we can choose $y_j\in K$ outside $\bigcup_{i\le j} W(x_i)$
for every $j$. Then $B(x_i)$ misses $\overline{\{y_j\}}$ for all
$j\ge i$, since an open set containing $B(x_i)$ omits $y_j$.

The sets
$$G_n=U\setminus\bigcup_{j\ge n}\overline{\{y_j\}}$$
are open. Indeed, at $x_i\in G_n$ the weak basic set $B(x_i)$
already avoids the closures for $j\ge i$. Pass to a later basic set
to avoid the finitely many remaining closures, using the open complement
of their union. Thus the weak base test applies.

Now $x_i\in G_i$, so these increasing open sets cover $K$. But
$y_n\notin G_n$, contradicting compactness. Hence finitely many
$W(x_i)$ cover $K$, as required. The empty set needs no members. $\blacksquare$
