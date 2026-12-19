---
value: true
status: lean
lean: TopologyByExample.LiphamPort.PortOmegaOne.normalSpace
---
## Proof

Let $E, F$ be disjoint closed subsets of $X$. The closed subspace $S = B \cup K$ is the sum
of $B$, which is normal, [as every linearly ordered space is](../../theorems/linearly-orderable-implies-completely-normal.md), and the discrete space $K$; so $S$ is normal. Take a
continuous $f \colon S \to [0, 1]$ that is $0$ on $E \cap S$ and $1$ on $F \cap S$.

For each $b$, define a function on the closed set
$P \cup \iota_b^{-1}(E) \cup \iota_b^{-1}(F)$ of $Y$ to be $f \circ \iota_b$ on $P$, to be $0$ on
$\iota_b^{-1}(E)$ and $1$ on $\iota_b^{-1}(F)$. These prescriptions agree where they overlap, and the
function is continuous. Extend it by Tietze's theorem to $g_b \colon Y \to [0, 1]$. Setting
$g(\iota_b(y)) = g_b(y)$ and $g = f$ on $S$ gives a well-defined continuous function on $X$ that is $0$
on $E$ and $1$ on $F$. $\blacksquare$
