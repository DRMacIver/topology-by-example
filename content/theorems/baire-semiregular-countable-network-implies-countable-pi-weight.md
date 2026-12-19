---
name: A countable network gives countable π-weight in a semiregular Baire space
kind: implication
hypotheses: [baire, semiregular, countable-network]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.OrbitInteriors.countablePiWeight
---
## Statement

Every [semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) with a
[countable network](../properties/countable-network.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Let $\mathcal N$ be a countable network. Take all nonempty sets
$\operatorname{int}\overline N$ for $N\in\mathcal N$. To see that these
form a $\pi$-base, consider a nonempty open set $U$. Semiregularity gives
a nonempty regular open set $V\subseteq U$. The network members contained
in $V$ cover $V$. By the Baire property they cannot all be nowhere dense,
so some such $N$ satisfies
$\varnothing\ne\operatorname{int}\overline N\subseteq\operatorname{int}\overline V=V$.
$\blacksquare$
