---
name: 'Every continuous choice escapes somewhere on a large circle'
status: lean
lean: TopologyByExample.exists_escape_on_circle
order: 7
---
## Statement

Let $R>2$. Given any continuous $s:\{|c|=R\}\to\mathbb C$, there is
a $c$ on the circle for which $s(c)\notin K_c$.

## Proof

Apply the [circle estimate](../../../theorems/circle-square-approximation.md)
to $u\mapsto s(-Ru)$. For some $c=-Ru$ we get
$|s(c)^2+c|\ge R$. Any $w$ with $|w|\ge R$ satisfies
$$
|w^2+c|\ge |w|^2-R\ge (R-1)|w|.
$$
The orbit of $s(c)$ therefore escapes from its first iterate onwards. $\blacksquare$
