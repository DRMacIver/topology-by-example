---
name: A partition into two strongly connected subspaces
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.exists_partition_stronglyConnected
order: 70
---
## Statement

The space $X$ can be partitioned into two [strongly connected](../../../properties/strongly-connected.md) subspaces, each containing at least two points.

## Proof

We partition the index set $\omega_1$ into two colour classes (red and blue) so that for every pair $(x, y) \in X \times X$ and each colour $c$, there is a point $z \in X$ whose copy index, $\Gamma(x, z)$, and $\Gamma(y, z)$ all have colour $c$.

*Constructing the colouring.* For each $j < \omega_1$, fix one ordinary point $z_j$ belonging to copy $T_j$. Enumerate the pairs $(x, y) \in X \times X$ as $\Gamma^{-1}(\alpha)$ for $\alpha < \omega_1$, and assign colours to disjoint triples of indices by transfinite recursion over $\alpha < \omega_1$.

At stage $\alpha$, write $(x, y) = \Gamma^{-1}(\alpha)$. Only countably many indices have been assigned a colour in stages $\beta < \alpha$; call this countable set $D_\alpha$. The maps $j \mapsto j$, $j \mapsto \Gamma(x, z_j)$, and $j \mapsto \Gamma(y, z_j)$ are all injective on $\omega_1$, so the set of indices $j < \omega_1$ for which $\{j, \Gamma(x, z_j), \Gamma(y, z_j)\}$ meets $D_\alpha$ is countable. Since $\omega_1$ is uncountable, we may choose $j_1 < \omega_1$ so that $\{j_1, \Gamma(x, z_{j_1}), \Gamma(y, z_{j_1})\}$ is disjoint from $D_\alpha$, and colour these indices red. Repeating the same argument with $D_\alpha \cup \{j_1, \Gamma(x, z_{j_1}), \Gamma(y, z_{j_1})\}$ in place of $D_\alpha$, choose $j_2 < \omega_1$ avoiding all previously used indices and colour $\{j_2, \Gamma(x, z_{j_2}), \Gamma(y, z_{j_2})\}$ blue. After all $\omega_1$ stages, colour any remaining uncoloured indices blue.

*Verifying the partition.* For each colour $c$, let $X_c \subseteq X$ be the union of the sets of ordinary points of all copies $T_j$ whose index $j$ has colour $c$. Then $X_{\mathrm{red}}$ and $X_{\mathrm{blue}}$ partition $X$. Each colour receives at least one index $j$ at stage $0$, and copy $T_j$ contributes infinitely many ordinary points to $X_c$, so each $X_c$ contains at least two points.

Now let $f : X_c \to \mathbb{R}$ be continuous and take any $x, y \in X_c$. By construction, there is an index $j$ of colour $c$ such that $z = z_j \in X_c$ and both $i_1 = \Gamma(x, z)$ and $i_2 = \Gamma(y, z)$ have colour $c$. For $i_1 = \Gamma(x, z)$, every ordinary point of $T_{i_1}$ lies in $X_c$ (since $i_1$ has colour $c$) and its attached points $x$ and $z$ also lie in $X_c$, so $q_{i_1}$ maps $T_{i_1}$ continuously into $X_c$. Composing with $f$ yields a continuous real-valued function on $T_{i_1}$, which takes the same value at both ends by the [equal-end property of the Tychonoff corkscrew](../../tychonoff-corkscrew/results/ideal-values.md); hence $f(x) = f(z)$. The same argument for $i_2 = \Gamma(y, z)$ gives $f(y) = f(z)$, so $f(x) = f(y)$. Thus $f$ is constant, and $X_c$ is strongly connected. $\blacksquare$
