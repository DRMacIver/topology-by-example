---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.totallySeparatedSpace
---
Let $x \ne y$ be points of $X$. We find $A \subseteq \mathbb{N}$ with $x \in \widetilde{A}$ and
$y \notin \widetilde{A}$; the set $\widetilde{A}$ is [clopen](results/clopen-sets.md).

*Case $x = n \in \mathbb{N}$.* Take $A = \{n\}$. Then $y \notin \widetilde{A}$: if
$y \in \mathbb{N}$ then $y \ne n$, and if $y \in M$ then $\{n\} \notin y$, since $y$ is free.

*Case $x = F \in M$ and $y = m \in \mathbb{N}$.* Take $A = \mathbb{N} \setminus \{m\}$, which
lies in $F$ since $F$ is free.

*Case $x = F$ and $y = G$ in $M$.* Since $F \ne G$ and an ultrafilter contained in another is
equal to it, some $A \in F$ does not belong to $G$. $\blacksquare$
