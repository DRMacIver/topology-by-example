---
value: false
status: lean
lean: TopologyByExample.MillerBiconnectedSet.not_hasDispersionPoint
lean_proof: TopologyByExample.MillerBiconnectedSet.not_hasDispersionPoint required_pos_ch
---
We show that removing any single point $p \in M$ leaves $M \setminus \{p\}$ connected; since $M$ is uncountable (the points $p_\alpha$ for $\alpha < \omega_1$ are pairwise distinct), $M \setminus \{p\}$ has at least two points and is therefore not [totally disconnected](../../properties/totally-disconnected.md).

Suppose for contradiction that $M \setminus \{p\} = A \cup B$ for two nonempty disjoint sets $A, B$ closed in $M \setminus \{p\}$. Then $A \cup \{p\}$ and $B \cup \{p\}$ are closed subsets of $M$ covering $M$ whose intersection is $\{p\}$. Because $M$ is [biconnected](biconnected.md), in particular connected, both $A \cup \{p\}$ and $B \cup \{p\}$ are connected subsets of $M$: if $A \cup \{p\}$ were partitioned into two disjoint nonempty relatively closed sets, the piece not containing $p$ would be clopen in $M$, contradicting connectedness of $M$. Since $A$ is nonempty, $A \cup \{p\}$ is a closed connected subset of $M$ with at least two points. As shown in the proof of [biconnectedness](biconnected.md), every connected subset of $M$ with at least two points is dense in $M$, so $A \cup \{p\} = \overline{A \cup \{p\}} = M$, contradicting that $B$ is nonempty and disjoint from $A \cup \{p\}$. $\blacksquare$
