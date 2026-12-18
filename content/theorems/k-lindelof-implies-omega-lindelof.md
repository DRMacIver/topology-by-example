---
name: $k$-Lindelöf spaces are $\omega$-Lindelöf
kind: implication
hypotheses: [k-lindelof]
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.CoverGames.omegaLindelof_of_k
cross_ids:
  pi-base: [T000364]
---
## Statement

Every [$k$-Lindelöf](../properties/k-lindelof.md) space is
[$\omega$-Lindelöf](../properties/omega-lindelof.md).

## Proof

Fix an $\omega$-cover $\mathcal U$. Say that a family covers the
$n$-tuples in $W$ if for each such tuple one member contains all its
entries. We claim that for every compact $K$ some finite subfamily covers
the $n$-tuples in an open neighbourhood of $K$.

For $n=0$ take any member. Suppose the claim holds for $n$ and every
$\omega$-cover. For each $x\in K$, the members containing $x$ still form
an $\omega$-cover. Choose finitely many of them covering the $n$-tuples
in a neighbourhood $W_x$ of $K$. Their intersection $J_x$ contains $x$.
Take finitely many $J_x$ covering $K$ and intersect their union with
the corresponding $W_x$. In this neighbourhood, the first entry of any
$(n+1)$-tuple belongs to one of these $J_x$. The remaining entries lie in
$W_x$, so one of the members chosen for $x$ contains the entire tuple.

For each $n$, these neighbourhoods form a $k$-cover unless one is the
whole space. Select countably many still containing every compact set
in some member, or just the whole space when available. Collecting the
associated finite families over these choices and all $n$ gives a countable
$\omega$-subcover, since every finite set is compact. $\blacksquare$
