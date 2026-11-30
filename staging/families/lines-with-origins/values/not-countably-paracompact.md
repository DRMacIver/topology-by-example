---
property: countably-paracompact
value: false
when: [infinite]
status: lean
lean: TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
---
Since $I$ is infinite, it contains distinct elements $i_0, i_1, i_2, \dots$. Let
$F_n = \{0_{i_k} : k \ge n\}$. Every set of origins is closed, since its preimage under each
$\varphi_j$ has at most one point, so the $F_n$ are closed; they decrease, and their intersection
is empty, since $0_{i_k} \notin F_{k+1}$.

Suppose that the space is countably paracompact. By the
[criterion for decreasing closed sets](../../../theorems/countably-paracompact-decreasing-closed-sets.md)
there are open sets $G_n \supseteq F_n$ with $\bigcap_n \overline{G_n} = \emptyset$. But $G_n$ is
an open set containing the origin $0_{i_n}$, so its closure
[contains every origin](../results/closure-contains-all-origins.md), $0_{i_0}$ among them. So
$0_{i_0} \in \bigcap_n \overline{G_n}$, a contradiction. $\blacksquare$
