---
value: false
status: lean
lean: TopologyByExample.MisraSubspace.not_countablyParacompactSpace
---
## Proof

Partition the row indices into countably many uncountable sets $A_n$. Let $F_n$ consist of the row points whose indices lie in $\bigcup_{k\ge n} A_k$. Each $F_n$ is closed, the sequence decreases, and its intersection is empty.

Every open set $G_n\supseteq F_n$ accumulates at the retained apex $a$. Indeed, any neighbourhood of $a$ has a threshold $\delta$. The uncountable set $A_n$ contains an index above $\delta$, since initial segments of $\omega_1$ are countable. On that row the neighbourhood and $G_n$ contain cocountable cell sets on the retained sheet, so they meet. Hence $a\in\bigcap_n\overline{G_n}$ for every choice of open enlargements. This contradicts the [decreasing-closed-set condition for countable paracompactness](../../theorems/countably-paracompact-decreasing-closed-sets.md). $\blacksquare$
