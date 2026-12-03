---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_scatteredSpace
---
## Proof

The subspace $P$ is nonempty (since $D$ is countably infinite, the construction picks a point of $P$ in $\overline{D} \setminus D$). We show that $P$ has no isolated points.

Let $p \in P$ and let $\widehat{A} \cap P$ be a basic open neighbourhood of $p$ in $P$, where $A \subseteq \mathbb{N}$ and $A \in p$. Because $p$ is nonprincipal, $A$ is infinite, so $A$ can be partitioned into two disjoint infinite subsets $T_1$ and $T_2$. Since $p$ is an ultrafilter and $T_1 \cap T_2 = \emptyset \notin p$, at least one of these sets, say $T$, does not belong to $p$.

The set $B = \{\hat{n} : n \in T\}$ is a countably infinite subset of $\beta\mathbb{N}$, so the construction selects a point $q \in P \cap \overline{B}$. Because $B \subseteq \widehat{T}$ and $\widehat{T}$ is closed in $\beta\mathbb{N}$, we have $q \in \widehat{T}$, meaning $T \in q$. Since $T \subseteq A$ we obtain $A \in q$ (so $q \in \widehat{A} \cap P$), while $T \notin p$ gives $q \ne p$. Thus every neighbourhood of $p$ in $P$ contains another point of $P$. $\blacksquare$
