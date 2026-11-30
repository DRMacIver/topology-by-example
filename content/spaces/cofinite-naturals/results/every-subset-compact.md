---
name: Every subset is compact
status: lean
lean: TopologyByExample.CofiniteNat.isCompact
order: 2
---
## Statement

Every subset $A \subseteq \mathbb{N}$ is compact.

## Proof

Let $\mathcal{U}$ be a family of open sets covering $A$. If $A$ is empty, the
empty subfamily covers it. Otherwise some $U_0 \in \mathcal{U}$ is nonempty, and
$A \setminus U_0$ is finite, since $\mathbb{N} \setminus U_0$ is. Choosing one
member of $\mathcal{U}$ containing each point of $A \setminus U_0$, together with
$U_0$, gives a finite subcover. $\blacksquare$
