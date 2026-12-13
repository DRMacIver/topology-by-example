---
property: second-countable
value: true
status: lean
lean: TopologyByExample.FamilyMainClosures.incidence_secondCountableTopology
---
Let $U$ be a nonempty open set. Its complement is covered by finitely many blocks $B_i$ ($i \in I$)
together with a finite set $F$. For each $i \in I$ such that $U$ meets $B_i$, the remainder
$B_i \setminus U$ is finite. Letting $I_0 = \{i \in I : B_i \cap U = \emptyset\}$ and
$F' = F \cup \bigcup_{i \in I \setminus I_0} (B_i \setminus U)$, we obtain
$U = X \setminus ((\bigcup_{i \in I_0} B_i) \cup F')$ with both $I_0$ and $F'$ finite. Since $G$
is countable, there are only countably many finite subsets of $G$, so the entire topology is
countable and in particular has a countable base. $\blacksquare$
