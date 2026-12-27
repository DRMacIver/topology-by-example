---
property: k-analytic
value: false
status: lean
lean: TopologyByExample.IdealPoint.System.Relabel.ranked_no_analytic
lean_proof: 'TopologyByExample.IdealPoint.System.Relabel.ranked_no_analytic h_ranked'
when: [ranked]
---
Suppose $(K_t)_{t\in\mathbb N^{\mathbb N}}$ were an upper
semicontinuous compact cover. For each $\alpha<\omega_1$
choose $t_\alpha$ with $x_{\alpha,0}\in K_{t_\alpha}$, using
the [array of small rows](../results/rows.md).
In this array $x_{\alpha,0}$ denotes a label.

By [simultaneous choice of prefixes](../results/descents.md),
there are distinct $\alpha_k$ such that $t_{\alpha_k}\to t$
and a single sequence whose first $k$ terms code a descent for
$\alpha_k$. As in the [last step for the rows](../results/rows.md),
the set $S=\{x_{\alpha_k,0}:k\in\mathbb N\}$ is therefore small.
By [compactness](../results/compact.md), $K_t$ meets $S$ only
finitely. The complement of $S\setminus K_t$ is open and contains
$K_t$, yet fails to contain $K_{t_{\alpha_k}}$ for all sufficiently
large $k$. $\blacksquare$
