---
name: 'A P-space of Lindelöf degree $\aleph_1$ without the D property'
order: 12
status: lean
lean: TopologyByExample.RankedP.martinez
axioms: [ch]
references:
  - source: qagt-v32n1-p1-martinez
    locator: 'Question 1 and the following paragraph, p. 2'
    note: 'The two questions, with and without regularity.'
---
## Statement

Under [CH](../../../axioms/ch.md), $X_s$ is an ultraparacompact
Tychonoff P-space of Lindelöf degree $\aleph_1$ which is not a
D-space.

## Proof

The space is [Hausdorff](../values/t2.md) and
[zero-dimensional](../values/zero-dimensional.md), hence Tychonoff.
It is a [P-space](../values/p-space.md) and fails the
[D property](d-space.md) independently of CH.

By the [degree calculation](degrees.md), the bound
$L(X_s)\le\aleph_1$ holds exactly under CH, and then equality
holds. Apply the [ultraparacompactness theorem](../../../theorems/regular-p-space-aleph-one-ultraparacompact.md)
for regular P-spaces of this degree. $\blacksquare$
