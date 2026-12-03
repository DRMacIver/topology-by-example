---
name: Connected Euclidean open sets
status: lean
lean: TopologyByExample.Tangora.isPreconnected_preimage
order: 10
---
## Statement

Every connected Euclidean open set is connected in Tangora's topology.

## Proof

Let $S \subseteq \mathbb{R}$ be open and connected in the Euclidean topology. If $S = \emptyset$, then $S$ is connected in Tangora's topology. Otherwise, suppose for contradiction that $S = U \cup V$, where $U$ and $V$ are disjoint nonempty sets open in $S$ in Tangora's topology. Since $S$ is Euclidean open, $S$ is open in Tangora's topology, so $U$ and $V$ are open in Tangora's space.

We show that $U$ is open in the Euclidean topology. Let $x \in U$. Since $U$ is open in Tangora's topology, there is a Euclidean open interval $J \subseteq S$ containing $x$ such that $U$ contains $J \cap A$ (if $x \in A$), $J \cap B$ (if $x \in B$), or $J \cap \mathbb{Q}$ (if $x \in C$). In all three cases, $U$ contains $J \cap D$ for a dense rational class $D \in \{A, B\}$.

Every irrational $c \in J$ lies in the Tangora closure of $U$: any basic Tangora neighbourhood $\{c\} \cup (J' \cap \mathbb{Q})$ of $c$ meets $J \cap D \subseteq U$ because $D$ is dense in the Euclidean topology and $J \cap J'$ is a nonempty Euclidean open interval. Since $V$ is Tangora open and disjoint from $U$, no irrational in $J$ can belong to $V$, so $J \cap C \subseteq U$.

If some $y \in J$ belonged to $V$, the same argument with $U$ and $V$ exchanged would produce a Euclidean open interval $J_1 \subseteq J$ containing $y$ with $J_1 \cap C \subseteq V$. Because $J_1$ is a nonempty Euclidean open interval, it contains an irrational point, which would then belong to both $U$ and $V$, a contradiction. Thus $J \subseteq U$, proving that $U$ is open in the Euclidean topology.

Exchanging the roles of $U$ and $V$ shows that $V$ is also open in the Euclidean topology. Then $U$ and $V$ separate $S$ in the Euclidean topology, contradicting that $S$ is Euclidean connected. $\blacksquare$
