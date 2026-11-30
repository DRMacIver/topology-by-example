---
name: Compact sets have bounded indices
status: lean
lean: TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact
order: 11
---
## Statement

For every compact set $K \subseteq X$ there is an index $\alpha$ such that every
index in $K$ is at most $\alpha$.

## Proof

The open set $\mathbb{N}$ and the open sets $D_\beta$, $\beta < \tau$, cover $X$, since
$\beta \in D_\beta$. Finitely many of them cover $K$: $\mathbb{N}$ and
$D_{\beta_1}, \dots, D_{\beta_k}$, say. The indices in $D_{\beta_i}$ are at most
$\beta_i$. So if $k \ge 1$, every index in $K$ is at most $\max_i \beta_i$; if
$k = 0$, the set $K$ contains no index, and any index $\alpha$ will do. $\blacksquare$
