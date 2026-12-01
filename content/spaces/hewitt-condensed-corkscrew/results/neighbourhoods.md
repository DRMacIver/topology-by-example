---
name: Expanding a set through attached ends
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.preimage_grow
order: 40
---
## Statement

Choose in each $T_i$ a seed $S_i$ containing neither end. For each
end $e$ of $T_i$, choose a set $A_{ie}$ containing $e$ and missing the
other end. Start with the ordinary seeds. Whenever the point $q_i(e)$
has been reached, adjoin the ordinary points of $A_{ie}$. Let $G$ be
the set reached after finitely many steps. Then
$$
q_i^{-1}(G)=S_i\;\cup\!\!\bigcup_{e:\,q_i(e)\in G}A_{ie}.
$$

## Proof

An ordinary point of copy $i$ is reached either in its seed or by a
step at one of its own two ends. Conversely, every point obtained by
such a step lies in $G$. The end $e$ belongs to the left side exactly
when $q_i(e)\in G$. On the right it belongs only to its own available
piece $A_{ie}$, with exactly the same condition.

In particular open seeds and open pieces give an open $G$. Closed
seeds and closed pieces likewise give a closed $G$, since the displayed
union has at most three terms in each individual copy. $\blacksquare$
