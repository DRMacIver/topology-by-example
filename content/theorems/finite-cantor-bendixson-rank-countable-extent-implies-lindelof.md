---
name: Countable extent implies the Lindelöf property in finite Cantor–Bendixson rank
kind: implication
hypotheses: [finite-cantor-bendixson-rank, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelofSpace_of_finiteRank_countableExtent
---
## Statement

Every space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) and
[countable extent](../properties/countable-extent.md) is
[Lindelöf](../properties/lindelof.md).

## Proof

Write $D_n$ for the $n$th derivative of the space. These sets are closed, since each
step removes a relatively open set of isolated points. Some $D_n$ is empty, hence
Lindelöf. We work backwards.

Given an open cover of $D_k$, take a countable subfamily covering $D_{k+1}$. The
uncovered part is closed in $D_k$ and hence in the whole space. It consists entirely
of isolated points of $D_k$, so it is discrete. By countable extent it is countable,
and one more cover member per remaining point suffices. $\blacksquare$
