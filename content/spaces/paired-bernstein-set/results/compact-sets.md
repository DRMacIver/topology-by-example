---
name: Compact sets of pairs of a Bernstein set are countable
status: lean
lean: TopologyByExample.PairedBernstein.countable_of_isCompact
order: 3
---
## Statement

Every compact subset of the [space of pairs of a Bernstein set](../index.md) is countable.

## Proof

Let $K\subseteq X$ be compact, and let $E\subseteq Z$ be the union of the points in $K$. We show that $E$ is closed in $\mathbb R$. Let $w\in\mathbb R\setminus E$. For each point $q=\{z,\sigma(z)\}$ of $K$ we have $w\ne z$ and $w\ne\sigma(z)$. So there is an open set $O_q\subseteq Z$ that contains $z$ and $\sigma(z)$ and whose closure in $\mathbb R$ does not contain $w$. Finitely many of the sets $O_q^*$ cover $K$, and then the corresponding sets $O_q$ cover $E$. Hence $w$ is not in the closure of $E$.

So $E$ is a closed subset of $\mathbb R$ that is contained in $Z$. Since $\mathbb R\setminus Z$ meets every uncountable closed set, $E$ is countable, and so is $K$. $\blacksquare$
