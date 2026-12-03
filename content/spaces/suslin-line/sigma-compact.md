---
value: true
status: lean
lean: instance
---
## Proof

By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{I}$ of nonempty open intervals $(l, r) \subseteq S$. By the [countable chain condition](results/countable-chain-condition.md), $\mathcal{I}$ is countable. Its set of right endpoints $R = \{r : (l, r) \in \mathcal{I}\}$ is cofinal in $S$: if some $x \in S$ lay above every $r \in R$, then density and the absence of a greatest element would yield $u, v \in S$ with $x < u < v$, so $(u, v)$ could be adjoined to $\mathcal{I}$, contradicting maximality. Reversing the order shows that the set of left endpoints $L' = \{l : (l, r) \in \mathcal{I}\}$ is coinitial in $S$.

Thus $S = \bigcup \{[l, r] : l \in L',\, r \in R,\, l \le r\}$. This union is countable, and each closed interval $[l, r]$ is compact since [closed intervals of a conditionally complete linear order are compact](../../theorems/conditionally-complete-order-compact-intervals.md). Hence $S$ is σ-compact. $\blacksquare$
