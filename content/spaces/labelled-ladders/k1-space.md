---
value: true
status: lean
lean: TopologyByExample.LabelledLadders.compactlyCoherentSpace
lean_proof: "TopologyByExample.LabelledLadders.compactlyCoherentSpace required_pos_diamond"
---
For each $\alpha$ the set
$K_\alpha=L_\alpha\cup\{p_\alpha,\alpha\}$ is compact.
A member of an open cover containing $p_\alpha$ leaves only finitely
many points to cover.

Suppose that $U$ meets each compact set in a relatively open set.
If $p_\alpha\in U$, there is an open $V$ with
$V\cap K_\alpha=U\cap K_\alpha$. Thus
$L_\alpha\setminus U=L_\alpha\setminus V$ is finite.
This proves that $U$ is open. $\blacksquare$
