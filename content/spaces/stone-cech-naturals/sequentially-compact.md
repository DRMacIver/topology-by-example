---
value: false
status: lean
lean: TopologyByExample.StoneCechNaturals.not_seqCompactSpace
---
## Proof

We show that the sequence $(\hat{n})$ has no convergent subsequence. Let
$n_0 < n_1 < \cdots$ and suppose that $\widehat{n_k} \to p$. Put
$A = \{n_{2k} : k \in \mathbb{N}\}$. Exactly one of $A$ and
$\mathbb{N} \setminus A$ belongs to $p$.

- If $A \in p$, then $\widehat{A}$ is an open set containing $p$, so
  $\widehat{n_k} \in \widehat{A}$, that is $n_k \in A$, for all large $k$. But
  $n_{2k+1} \notin A$ for every $k$, since the $n_k$ are distinct.
- If $\mathbb{N} \setminus A \in p$, then likewise $n_k \notin A$ for all large
  $k$. But $n_{2k} \in A$ for every $k$.

Either way the subsequence does not converge to $p$. $\blacksquare$
