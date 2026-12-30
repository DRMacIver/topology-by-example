---
name: Dense cozero subsets of open sets under the countable chain condition
kind: general
concerns:
  properties: [quasi-regular, completely-regular, countable-chain-condition, cozero-complemented]
status: lean
lean: TopologyByExample.LocalCozero.dense_cozero
---
## Statement

Suppose a [quasi-regular](../properties/quasi-regular.md) space satisfies
the [countable chain condition](../properties/countable-chain-condition.md)
and every point has a [completely regular](../properties/completely-regular.md)
neighbourhood. Then every open set $U$ contains a
[cozero set](../glossary/zero-and-cozero-sets.md) dense in $U$.

## Proof

Take a maximal pairwise disjoint family of nonempty cozero sets contained
in $U$. Such a family exists by Zorn’s lemma, since the union of a chain
of families is an upper bound. The family is countable, as cozero sets
are open.

Its union $V$ is a cozero set. Indeed, enumerate the defining functions
as $f_n$, padding with zeros if necessary. The continuous function
$$
\sum_{n=1}^\infty 2^{-n}\min(1,|f_n|)
$$
has cozero set $V$, by uniform convergence and nonnegativity.

If $U\setminus\overline V$ were nonempty, it would contain a
[nonempty cozero set](quasi-regular-local-cozero-sets.md), contradicting
maximality. $\blacksquare$
