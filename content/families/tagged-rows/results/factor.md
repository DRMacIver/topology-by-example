---
name: 'Real factorisation by a countable discrete quotient'
order: 11
status: lean
lean: TopologyByExample.TaggedRows.Data.factor
---
## Statement

The group $G$ is
[$\mathbb R$-factorizable](../../../theorems/real-factorization-narrow.md).

## Proof

Given a continuous $f:G\to\mathbb R$, choose a
[countable test](tests.md) $K$ determining it. Restriction to
$K$ is a homomorphism onto the group of
[realised patterns](patterns.md), a countable Boolean group.
Give it the discrete topology. Each fibre is open in $G$, so
the homomorphism is continuous. The induced real function on
the quotient is continuous by discreteness. $\blacksquare$
