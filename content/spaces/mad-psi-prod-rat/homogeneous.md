---
value: true
status: lean
lean: TopologyByExample.MADPsiProdRat.homogeneousSpace
---
Let $(x_1, r_1)$ and $(x_2, r_2)$ be points of $\Psi \times \mathbb{Q}$.

*Case $x_1 = x_2$.* The map $(x, r) \mapsto (x, r + r_2 - r_1)$ is a homeomorphism of $\Psi \times \mathbb{Q}$ sending $(x_1, r_1)$ to $(x_2, r_2)$.

*Case $x_1 \ne x_2$.* Because $\Psi$ is [Hausdorff](../mad-psi-space/t2.md), [zero-dimensional](../mad-psi-space/zero-dimensional.md), and locally countable (every natural point has the singleton neighbourhood $\{n\}$ and every added point $p_A$ has the countable neighbourhood $\{p_A\} \cup A$), there exist disjoint countable clopen neighbourhoods $U_1$ of $x_1$ and $U_2$ of $x_2$ in $\Psi$. Put $C_1 = U_1 \times \mathbb{Q}$ and $C_2 = U_2 \times \mathbb{Q}$; these are disjoint clopen subsets of $X$.

Each $C_i$ is nonempty, countable, first countable (as $\Psi$ is [first countable](../mad-psi-space/first-countable.md) and $\mathbb{Q}$ is [metrizable](../rationals/metrizable.md)), and hence second countable; it is also regular and Hausdorff, hence metrizable by [Urysohn's metrisation theorem](../../theorems/regular-t2-second-countable-implies-metrizable.md). Moreover, $C_i$ has no isolated points: if $\{(u, q)\}$ were open in $C_i$, its preimage $\{q\}$ under the continuous embedding $r \mapsto (u, r)$ would be open in $\mathbb{Q}$, contradicting that $\mathbb{Q}$ has [no isolated points](../rationals/has-isolated-point.md). By [Sierpiński's characterisation of the rational numbers](../../theorems/sierpinski-rationals-characterisation.md), there exist homeomorphisms $e_1 : C_1 \to \mathbb{Q}$ and $e_2 : C_2 \to \mathbb{Q}$. Composing $e_1$ with the translation $t \mapsto t + e_2(x_2, r_2) - e_1(x_1, r_1)$ and $e_2^{-1}$ yields a homeomorphism $g : C_1 \to C_2$ sending $(x_1, r_1)$ to $(x_2, r_2)$. Defining $h : X \to X$ to act as $g$ on $C_1$, as $g^{-1}$ on $C_2$, and as the identity on $X \setminus (C_1 \cup C_2)$ produces a homeomorphism of $X$ taking $(x_1, r_1)$ to $(x_2, r_2)$, because $C_1$, $C_2$, and $X \setminus (C_1 \cup C_2)$ form a clopen partition of $X$. $\blacksquare$
