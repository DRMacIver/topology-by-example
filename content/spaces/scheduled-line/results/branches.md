---
name: Each branch is an open line
order: 1
status: lean
lean: TopologyByExample.ScheduledLine.embedding
---
## Statement

Every [branch](../index.md) $b_F:\mathbb R\to X$ is an open embedding.

## Proof

It is continuous by definition and injective by the time coordinate.
Two branches coincide at $t$ if the corresponding schedules agree
through $t$. They then coincide at every earlier time as well.
Both schedules vanish on some common interval $(t,v)$, so the
branches agree throughout $(-\infty,v)$. Thus the set of times at
which the branches agree is open.

For an open set $U\subseteq\mathbb R$,
$b_G^{-1}(b_F(U))$ is the intersection of $U$ with this open
agreement set. Hence $b_F(U)$ is open in $X$. $\blacksquare$
