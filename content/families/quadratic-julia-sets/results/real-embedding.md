---
name: 'Which Julia sets embed in the line?'
status: lean
lean: TopologyByExample.embeddableInRealLine_juliaSet_iff
order: 5
---
## Statement

$J_c$ embeds in $\mathbb R$ if and only if $c\notin M$ or $c=-2$.

## Proof

The [Cantor](cantor.md) and [interval](interval.md) cases embed.
Otherwise suppose $c\in M$. Then $J_c$ is a
[nondegenerate](../values/subsingleton.md) [continuum](connectedness.md).
It is completely invariant, since $K_c$ is completely invariant and $f_c$
is continuous and open. The [interval argument](../../filled-quadratic-julia-sets/results/real-embedding.md)
applied directly to $J_c$ forces $c=-2$ whenever it embeds in the line. $\blacksquare$
