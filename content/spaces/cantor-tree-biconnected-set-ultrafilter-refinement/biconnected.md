---
value: true
status: lean
lean: TopologyByExample.LiphamRefined.UltrafilterRefinement.biconnectedSpace
---
## Proof

*Connected subsets of $M$ remain connected in $R$.* Let $C$ be connected in $M$
and suppose that $C = P \cup Q$, where $P$ and $Q$ are disjoint, nonempty and
open in $C$ for the topology of $R$. If $p \notin C$, the two topologies agree
on $C$, which is impossible. So let $p \in P$, and choose an open neighbourhood
$V$ of $p$ in $M$ and $A \in \mathcal{U}$ with
$C \cap (V \setminus (S \setminus A)) \subseteq P$. Suppose that
$x \in C \cap V \cap Q$. Then $x \in S \setminus A$, so $x \ne p$, and some open
neighbourhood $O \subseteq V$ of $x$ in $M$ meets $S$ only in $x$ and satisfies
$C \cap O \subseteq Q$. A point of $C \cap O$ other than $x$ lies outside $S$,
hence in $P$. So $C \cap O = \{x\}$, and $x$ is isolated in $C$, which is
impossible since the connected metric space $C$ also contains $p$. Therefore
$C \cap V \subseteq P$. It follows that $P$ and $Q$ are open in $C$ for the
topology of $M$, contradicting the connectedness of $C$.

*Conclusion.* Taking $C = M$ shows that $R$ is connected. Suppose that
$R = A \cup B$ with $A$ and $B$ disjoint and connected. The identity map
$R \to M$ is continuous, so $A$ and $B$ are connected in $M$. Since
[$M$ is biconnected](../cantor-tree-biconnected-set/biconnected.md), one of them
has at most one point. $\blacksquare$
