---
name: Coding regular open sets from local $\pi$-bases on a dense set
kind: implication
hypotheses: [semiregular, countable-pi-character, countable-chain-condition, density-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.SmallNetworks.semiregular
---
## Statement

Suppose a [semiregular](../properties/semiregular.md) space satisfies
the [countable chain condition](../properties/countable-chain-condition.md)
and has [countable $\pi$-character](../properties/countable-pi-character.md).
If its [density is at most the continuum](../properties/density-at-most-c.md),
its [weight is at most the continuum](../properties/weight-at-most-c.md).

## Proof

Fix a dense set $D$ of size at most $\mathfrak c$. The union $\mathcal B$
of countable local $\pi$-bases at the points of $D$ has size at most
$\mathfrak c$. Every nonempty open set contains a member of $\mathcal B$,
since it contains a point of $D$.

For each regular open set $U$ take a maximal pairwise disjoint family
of members of $\mathcal B$ contained in $U$. Its union is dense in $U$,
since otherwise another member could be added. The family is countable
by the countable chain condition. We recover $U$ as the interior of the
closure of this union. Hence there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ regular open sets, and these form
a basis by semiregularity. $\blacksquare$
