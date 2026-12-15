---
value: false
status: lean
lean: TopologyByExample.SpineOfQuadrants.not_locallyHausdorffSpace
---
Suppose $S$ is a Hausdorff neighbourhood of $0 \in I$ in $Z$. Choose an open set $U$ with
$0 \in U \subseteq S$. By definition of the topology at $0$, there exists $\varepsilon > 0$ such
that $Q_k \subseteq U \subseteq S$ whenever $a_k = 1 / (k + 1) < \varepsilon$. Choose such an index
$k$. Then the two ends $c_k, r_k \in Q_k$ are distinct points of $S$, so there exist open sets
$W_1, W_2 \subseteq Z$ with $c_k \in W_1$, $r_k \in W_2$, and $S \cap W_1 \cap W_2 = \emptyset$.
Pulling back to $Q_k$, $W_1 \cap Q_k$ and $W_2 \cap Q_k$ are open neighbourhoods of $c_k$ and $r_k$
in $Q_k$, so they contain half-planes $\{x > N_1\}$ and $\{y > N_2\}$ respectively. The point
$(N_1 + 1, N_2 + 1) \in Q_k \subseteq S$ lies in $W_1 \cap W_2$, contradicting disjointness. Hence
$Z$ is not [locally Hausdorff](../../properties/locally-hausdorff.md). $\blacksquare$
