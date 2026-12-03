---
value: false
status: lean
lean: TopologyByExample.AlexandroffPlank.not_metacompactSpace
---
The bottom edge $B = [0, \omega_1) \times \{0\}$ is closed in $X$: points $(s, y)$ with $y \ne 0$ lie in the open set $[0, \omega_1] \times (J \setminus \{0\})$ disjoint from $B$, and the corner $c = (\omega_1, 0)$ has the open neighbourhood $U(0, 2)$ disjoint from $B$. Because $B$ avoids $c$, it retains its subspace topology from the product $P = [0, \omega_1] \times J$ and is homeomorphic to the [first uncountable ordinal](../omega-one/index.md) $[0, \omega_1)$.

Suppose for contradiction that $X$ is metacompact. Then the closed subspace $B$ is also metacompact: given an open cover $\mathcal{U}$ of $B$, choose for each $U \in \mathcal{U}$ an open set $\tilde{U} \subseteq X$ with $\tilde{U} \cap B = U$, take a point-finite open refinement $\mathcal{V}$ of $\{\tilde{U} : U \in \mathcal{U}\} \cup \{X \setminus B\}$ in $X$, and restrict the members of $\mathcal{V}$ to $B$ to obtain a point-finite open refinement of $\mathcal{U}$. However, $[0, \omega_1)$ is [ω-bounded](../omega-one/omega-bounded.md) and hence countably compact since [ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md), yet it is [not compact](../omega-one/compact.md). This contradicts the theorem that [metacompact countably compact spaces are compact](../../theorems/metacompact-countably-compact-implies-compact.md). $\blacksquare$
