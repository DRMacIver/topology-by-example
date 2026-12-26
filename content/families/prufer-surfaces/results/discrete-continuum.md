---
name: 'Closed discrete subsets of size continuum'
order: 6
status: lean
lean: TopologyByExample.Pruefer.continuum_section_iff
---
## Statement

The surface $P_A$ has a closed discrete subset of cardinality at least
$\mathfrak c$ if and only if $|A|=\mathfrak c$.

## Proof

*If $|A|=\mathfrak c$.* Take the [zero section](zero-section.md).

*If there is such a subset.* The [discrete subspace bound](discrete-cardinality.md)
gives $\mathfrak c\le\max(\aleph_0,|A|)$. Since
$\aleph_0<\mathfrak c$ and $A\subseteq\mathbb R$, this forces equality
$|A|=\mathfrak c$. $\blacksquare$
