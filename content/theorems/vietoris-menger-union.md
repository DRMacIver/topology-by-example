---
name: The union of a Menger family of compact sets
kind: general
concerns: {properties: [menger, compact]}
status: lean
lean: TopologyByExample.Projectively.menger_union
---
## Statement

Let $\mathcal A$ be a [Menger](../properties/menger.md) family of
compact sets in the [Vietoris topology](vietoris-continuous-sections.md)
on $\mathcal K(Z)$. If $\bigcup\mathcal A=Z$, then $Z$ is Menger.

## Proof

Let $(\mathcal U_n)$ be a sequence of open covers of $Z$. For each $n$
take the open cover of $\mathcal A$ by the sets
$$
  V_n(\mathcal F)=
  \{K\in\mathcal A:K\subseteq\bigcup\mathcal F\}
$$
for finite $\mathcal F\subseteq\mathcal U_n$. These sets cover by
compactness of each $K$. Choose finitely many from each cover so as
to cover $\mathcal A$. For round $n$ combine the corresponding
families $\mathcal F$. Whenever $K$ lies in a selected set,
the resulting selection covers all of $K$. This covers $Z$. $\blacksquare$
