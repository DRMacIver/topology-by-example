---
name: No compact T₁ space is a cut-point space
kind: implication
hypotheses: [compact, t1]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.ForbiddenTriples.not_cutPointSpace_of_compact_t1
---
## Statement

No [compact](../properties/compact.md) [T₁](../properties/t1.md) space
is a [cut-point space](../properties/cut-point-space.md).

## Proof

Suppose $X$ is such a space. Fix a point $r$ of $X$. For each $p \ne r$
choose a separation $U_p,V_p$ of $X \setminus \{p\}$ with $r \in U_p$.
Both sets are open in $X$ since $X$ is T₁. Thus the sets
$$
A_p = U_p \cup \{p\}, \qquad B_p = V_p \cup \{p\}
$$
are closed. Moreover $A_p$ is connected. If it split into two nonempty
disjoint closed sets, adjoining $B_p$ to the part containing $p$ would
give such a splitting of $X$.

If $z \in V_p$, then $A_p$ misses $z$ and contains $r$. Connectedness
forces $A_p \subseteq U_z$, so $B_z \subseteq V_p$. Hence $B_z$ is a
proper subset of $B_p$. In particular, for every $z \in B_p$ we have
$B_z \subseteq B_p$, allowing equality when $z=p$.

The family of all $B_p$ is nonempty since removing $r$ disconnects $X$.
Every nonempty chain under inclusion has nonempty intersection by compactness.
A point $z$ of the intersection differs from $r$, and $B_z$ is a lower bound
for the chain. Zorn's lemma now gives a minimal $B_p$, contradicting the
strict inclusion just proved for any $z \in V_p$. $\blacksquare$
