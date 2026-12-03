---
value: true
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.metacompactSpace
---
Let $\tau$ be the product topology on $\mathbb{R} \times \mathbb{N}^{\mathbb{N}}$ formed from the
Euclidean topology on $\mathbb{R}$ and the topology of $\mathbb{N}^{\mathbb{N}}$, and let $\tau'$
be the product topology of $M \times \mathbb{N}^{\mathbb{N}}$. Because every Euclidean open set is
open in $M$, we have $\tau \subseteq \tau'$, and the two topologies share the same neighbourhoods
at every point of $\mathbb{Q} \times \mathbb{N}^{\mathbb{N}}$.

Let $D = (\mathbb{R} \setminus \mathbb{Q}) \times \mathbb{N}^{\mathbb{N}}$. Since every irrational
number is isolated in $M$, $D$ is $\tau'$-open, and in its $\tau'$ subspace topology it is the
product of the discrete space $\mathbb{R} \setminus \mathbb{Q}$ with the metrizable space
$\mathbb{N}^{\mathbb{N}}$, hence metrizable. Because [metrizable spaces are paracompact](../../theorems/metrizable-implies-paracompact.md)
and [paracompact spaces are metacompact](../../theorems/paracompact-implies-metacompact.md), $(D, \tau')$
is metacompact. Likewise, every subspace of the metrizable space $(\mathbb{R} \times \mathbb{N}^{\mathbb{N}}, \tau)$
is metrizable and hence metacompact. Applying the theorem on
[refining the topology on an open metacompact part](../../theorems/metacompact-refinement-on-open-part.md)
shows that $M \times \mathbb{N}^{\mathbb{N}}$ is metacompact. $\blacksquare$
