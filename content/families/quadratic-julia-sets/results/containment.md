---
name: 'The Julia set determines the parameter by inclusion'
status: lean
lean: TopologyByExample.juliaSet_subset_filledJuliaSet_iff
order: 56
---
## Statement

For any complex parameters $c,b$,
$$
 J_c\subseteq K_b\quad\Longleftrightarrow\quad c=b.
$$

## Proof

Write $K_c$ as the boundedness locus for the polynomials
$A_0(t)=t$ and $A_{n+1}=A_n^2+c$. Its frontier is $J_c$.
Apply [polynomial rigidity](../../../theorems/polynomial-locus-rigidity.md)
with common initial polynomial $t$ and constant parameter polynomials
$c$ and $b$. Conversely $J_c\subseteq K_c$ since $K_c$ is closed. $\blacksquare$
