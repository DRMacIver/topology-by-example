---
name: The closed discrete diagonal
order: 7
when: [hausdorff]
status: lean
lean: TopologyByExample.MichaelModification.closed_discrete
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: '§2, Proposition 2.4, p. 3, for subsets of Cantor space'
---
## Statement

Let $X$ be Hausdorff. If $A\subseteq X$ is disjoint from $D$, with
its ordinary subspace topology, then
$$
\{(x,x):x\in A\cap L\}
$$
is closed and discrete in $A\times M(D,L)$.

## Proof

Both inclusions into $X$ are continuous. The displayed set is the
inverse image of the diagonal under the product of the inclusions,
since $A\cap D=\varnothing$. The diagonal of the Hausdorff space $X$
is closed. For each $x\in A\cap L$ the set $A\times\{x\}$ is open in
the product and meets the displayed set only at $(x,x)$.
$\blacksquare$
