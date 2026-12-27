---
name: Completely Ramsey families are closed under the Souslin operation
status: lean
lean: TopologyByExample.Ellentuck.CompletelyRamsey.souslinOperation
order: 6
---
## Statement

For a countable set $I$, assign a [completely Ramsey](open-completely-ramsey.md)
family $\mathcal F_s$ to each finite sequence $s$ in $I$, including the empty
sequence. The family
$$
\bigcup_{z\in I^{\mathbb N}}\bigcap_{n\in\mathbb N}\mathcal F_{z\upharpoonright n}
$$
is completely Ramsey, where $z\upharpoonright n$ is the first $n$ entries of $z$.

## Proof

By [Ellentuck’s theorem](completely-ramsey.md) each $\mathcal F_s$ has
the Baire property in the Ellentuck topology. The
[Souslin operation](../../../theorems/baire-property-souslin-operation.md)
preserves this property. Apply Ellentuck’s theorem in the reverse direction.
$\blacksquare$
