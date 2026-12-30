---
name: Anticompact Lindelöf Σ-spaces are countable
kind: implication
hypotheses: [lindelof-sigma, anticompact]
conclusion: countable
status: lean
lean: TopologyByExample.LindelofSigma.countable_of_anticompact
references:
- {source: li-lin-lin-2015-charming, locator: "Remark (1) after Example 3.9", note: "attributes the result for Tychonoff spaces to V. V. Tkachuk"}
---
## Statement

Every [anticompact](../properties/anticompact.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) is
[countable](../properties/countable.md). This includes every anticompact
[K-analytic space](k-analytic-implies-lindelof-sigma.md).

## Proof

Let $\mathcal K$ be the compact cover and $\mathcal N$ its countable
network. Fix $K\in\mathcal K$. List all members of $\mathcal N$
containing $K$ as $N_1,N_2,\ldots$, allowing repetitions.
There is at least one, since the whole space is a neighbourhood of $K$.

Suppose every initial intersection $N_1\cap\cdots\cap N_n$ is infinite.
Choose a set $F_n$ of $n$ points from that intersection. Then
$$
K\cup\bigcup_{n\ge 1}F_n
$$
is compact. Indeed, from any open cover choose finitely many sets
covering $K$. Their union contains some $N_i$, so it covers $F_n$
for all $n\ge i$. Only finitely many points remain to be covered.

This compact set contains arbitrarily large finite sets, contradicting
anticompactness. Thus $K$ lies in a finite intersection of members of
$\mathcal N$ that is itself finite. There are only countably many such
intersections, and together they cover the space. $\blacksquare$
