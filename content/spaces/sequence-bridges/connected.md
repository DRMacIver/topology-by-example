---
value: true
status: lean
lean: instance
---
Let $H$ be clopen and $q$ the [quotient onto the real line](results/real-quotient.md).
Each vertex $v_{s,j,w}$ has the same membership in $H$ as $d_{s_j}$,
since whichever of the two open sets $H$ and $H^c$ contains the vertex
must contain $d_{s_j}$. Applying the same argument at
$v_{s,n,\varepsilon}$ shows that $p_{s,n}$ and $d_{s_n}$ have the
same membership as well.

Thus $H=q^{-1}(E)$ for $E=\{x\in\mathbb R:d_x\in H\}$. Since $q$ is a
quotient map, $E$ is clopen in the usual real line. The line is
[connected](../real-line/results/connected-subsets.md), so $E$ and hence
$H$ must be empty or the whole space. $\blacksquare$
