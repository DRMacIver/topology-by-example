---
name: 'Bounding the parameter from the starting point'
status: lean
lean: TopologyByExample.norm_parameter_le_of_mem_filledJuliaSet
order: 18
---
## Statement

For $z\in K_c$ we have $|c|\le\max(8,2|z|^2)$.

## Proof

Suppose $|c|>8$ and $|c|>2|z|^2$. Then $|f_c(z)|>|c|/2$ and
$$
|f_c^2(z)|\ge |f_c(z)|^2-|c|>|c|^2/4-|c|>|c|.
$$
Once the modulus exceeds $\max(2,|c|)$, the orbit escapes. Indeed for
any $w$ beyond this radius, $|f_c(w)|>|w|(|w|-1)$, giving at least
geometric growth. Thus $z\notin K_c$. $\blacksquare$
