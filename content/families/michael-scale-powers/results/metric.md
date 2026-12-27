---
name: 'Metrizability of a Michael modification'
order: 4
status: lean
lean: TopologyByExample.MichaelScale.metric_iff
---
## Statement

In a Michael modification of a metrizable space, metrizability is
equivalent to the retained subspace being a $G_\delta$ in the modification.

## Proof

*Necessity.* The retained subspace is closed. Closed sets in metric spaces are $G_\delta$.

*Sufficiency.* Let it
be the intersection of open sets $U_n$. In addition to the original
metric coordinate, use a discrete label for each $n$. Set it equal to a
blank on $U_n$ and to a distinct name for each point outside $U_n$.
The labels are continuous because the points outside $U_n$ are isolated.
Every isolated point added by the modification is singled out by some
label. At retained points the original coordinate already gives a base.
This embeds the modification in a countable product of metrizable spaces. $\blacksquare$
