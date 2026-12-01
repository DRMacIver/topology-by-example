---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.not_semiregularSpace
lean_proof: TopologyByExample.CocountableFibre.not_semiregularSpace (ℝ ⊕ ℝ)
---
Let $i_0,i_1$ be the constant functions with values $0,1$. If an open set
$V$ contains $p_{i_0}$, its lower part $V\cap B$ is cocountable. Every
neighbourhood of $p_{i_1}$ meets that lower part, so $p_{i_1}\in\overline V$.
Moreover, $\{p_{i_1}\}\cup(V\cap B)$ is open and lies in $\overline V$.
Hence $p_{i_1}\in\operatorname{int}\overline V$.
If regular open sets formed a base, the open neighbourhood
$X\setminus\{p_{i_1}\}$ of $p_{i_0}$ would contain a regular open
neighbourhood $V$ of $p_{i_0}$. Then
$p_{i_1}\in\operatorname{int}\overline V=V$, a contradiction.
$\blacksquare$
