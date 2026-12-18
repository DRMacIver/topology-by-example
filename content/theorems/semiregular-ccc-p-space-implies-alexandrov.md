---
name: Semiregular ccc P-spaces are Alexandrov
kind: implication
hypotheses: [semiregular, countable-chain-condition, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrov_of_semiregular_ccc_pSpace
---
## Statement

Every [semiregular](../properties/semiregular.md)
[P-space](../properties/p-space.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [Alexandrov](../properties/alexandrov.md).

## Proof

In any ccc P-space fix $x$ and let $\mathcal V$ consist of all open
sets whose closure misses $x$. There is a countable subfamily
$\mathcal C$ whose union is dense in $\bigcup\mathcal V$. Indeed,
take a maximal disjoint family of nonempty open sets each contained
in some member of $\mathcal V$. This family is countable by ccc.
Choose one containing member of $\mathcal V$ for each of its sets.
Maximality gives the required density.

The set $W=X\setminus\bigcup_{V\in\mathcal C}\overline V$ is an open
neighbourhood of $x$ by the P-space property. By density it misses
every member of $\mathcal V$. For each open neighbourhood $U$ of $x$,
the complement of $\overline U$ belongs to $\mathcal V$. Hence
$W\subseteq\operatorname{int}\overline U$.

In particular $W$ lies in every regular open neighbourhood of $x$.
Semiregularity now makes $W$ a least open neighbourhood. Since every
point has one, arbitrary intersections of open sets are open.
$\blacksquare$
