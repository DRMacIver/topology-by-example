---
name: 'Pseudoradiality at the first uncountable power'
when: [aleph-one]
status: lean
lean: TopologyByExample.MartinPower.split_pseudo_iff
order: 31
---
## Statement

At $|I|=\aleph_1$ the power is pseudoradial if and only if
$\aleph_1<\mathfrak s$, where $\mathfrak s$ is the
[splitting number](../../../axioms/splitting-number-aleph-one.md).

## Proof

The power is [compact](../values/compact.md)
[Hausdorff](../values/t2.md) with
[character $\aleph_1$](character.md), so
[pseudoradiality is equivalent to sequential compactness](../../../theorems/pseudoradial-character-aleph-one.md).
Apply the [splitting number criterion](sequential-compactness.md).
$\blacksquare$
