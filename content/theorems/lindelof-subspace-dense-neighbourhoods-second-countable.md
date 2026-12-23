---
name: Spaces with a σ-locally finite base and a Lindelöf subspace all of whose neighbourhoods are dense
kind: general
status: lean
lean: TopologyByExample.secondCountableTopology_of_isLindelof_of_dense
concerns:
  spaces: [cantor-set-antichain-strata, hilbert-cube-antichain-strata]
---
## Statement

Let $X$ be a space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md), and let $Z\subseteq X$ be a [Lindelöf](../properties/lindelof.md) subspace such that every open set of $X$ that contains $Z$ is dense in $X$. Then $X$ is [second countable](../properties/second-countable.md).

## Proof

Let $\bigcup_n\mathcal B_n$ be a base of $X$ with every $\mathcal B_n$ locally finite. Fix $n$. Every point of $Z$ has an open neighbourhood in $X$ that meets only finitely many members of $\mathcal B_n$. Countably many of these neighbourhoods cover $Z$, because $Z$ is Lindelöf. Their union $W$ is an open set that contains $Z$, so it is dense. Every nonempty member of $\mathcal B_n$ is open and therefore meets $W$, and so it meets one of the countably many chosen neighbourhoods. Each of these meets only finitely many members of $\mathcal B_n$. So $\mathcal B_n$ is countable. Hence $\bigcup_n\mathcal B_n$ is a countable base of $X$. $\blacksquare$
