---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.extremallyDisconnected
---
Let $U$ be open and $B = U \cap \mathbb{N}$. We show that $\overline{U}$ is open.

First, $U \subseteq \widetilde{B}$: a natural number in $U$ lies in $B$, and every $F \in M$ in
$U$ contains $B$, since $U$ is open. The set $\widetilde{B}$ is
[closed](results/clopen-sets.md), so $\overline{U} \subseteq \widetilde{B}$.

Now let $F \in M$ lie in $\overline{U}$. Then $F \in \widetilde{B}$, so $B \in F$. Since
$B \subseteq \overline{U} \cap \mathbb{N}$, also $\overline{U} \cap \mathbb{N} \in F$. So
$\overline{U}$ is open. $\blacksquare$
