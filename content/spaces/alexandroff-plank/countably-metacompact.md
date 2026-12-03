---
value: true
status: lean
lean: TopologyByExample.AlexandroffPlank.countablyMetacompactSpace
---
The bottom edge $B = [0, \omega_1) \times \{0\}$ is closed in $X$: every point $(s, y)$ with $y \ne 0$ lies in the open set $[0, \omega_1] \times (J \setminus \{0\})$ disjoint from $B$, and the corner $c = (\omega_1, 0)$ has the open neighbourhood $U(0, 2)$ disjoint from $B$. Because $B$ avoids $c$, it inherits the product subspace topology from $P = [0, \omega_1] \times J$ and is homeomorphic to the [first uncountable ordinal](../omega-one/index.md) $[0, \omega_1)$, which is [ω-bounded](../omega-one/omega-bounded.md) and therefore countably compact since [ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).

The open complement $O = X \setminus B$ is the union of $\{c\}$ and the horizontal strips
$$K_n = [0, \omega_1] \times \{y \in J : |y| \ge 1/(n + 1)\} \qquad (n \in \mathbb{N}).$$
Each $K_n$ avoids $c$ and therefore retains its compact product subspace topology from $P$, so $O$ is σ-compact. Because the topology of $X$ refines the Hausdorff product topology on $P$, the subspace $O$ is also Hausdorff. Hence $O$ is [metacompact](../../theorems/sigma-compact-t2-implies-metacompact.md) and in particular countably metacompact, since [metacompact spaces are countably metacompact](../../theorems/metacompact-implies-countably-metacompact.md). Applying the [open-subspace criterion](../../theorems/open-countably-metacompact-countably-compact-complement.md) to $O$ shows that $X$ is countably metacompact. $\blacksquare$
