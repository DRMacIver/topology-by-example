---
name: Chains tested by finite binary words
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScottIncidence.Space
  module: TopologyByExample.Spaces.ScottIncidence
forms:
  subject: the space of chains tested by finite binary words
---
## Definition

A label $i$ is an infinite binary sequence. Write $i\upharpoonright k$
for its initial word of length $k$. The tests are all finite binary words,
including the empty word, with the discrete topology. To these points
adjoin a root $b$ and, for each label $i$, a foot $d_i$, a chain
$(z_{i,n})_{n\in\mathbb N}$ and a tip $q_i$.

Use the [construction with chains and tests](../../theorems/scott-incidence-spaces.md)
with
$$
P_{i,n}=\{i\upharpoonright k:k\ge n\},\qquad
U_{i,n}=\{q_i\}\cup\{z_{i,k}:k\ge n\}\cup P_{i,n}.
$$
Every word is isolated. The least open neighbourhood of $b$ consists
of all points except the feet, and that of $z_{i,n}$ is $U_{i,n}$.
As $n$ varies, the sets $U_{i,n}$ form a neighbourhood base at $q_i$,
and the sets $\{d_i\}\cup U_{i,n}$ form one at $d_i$.

## Description

This [sober](sober.md) [coherent](coherent.md) [Scott space](scott.md)
has a [basis of compact open sets](compact-open-basis.md).
It is [weakly Lindelöf](weakly-lindelof.md) and
[submetacompact](submetacompact.md), yet
[not meta-Lindelöf](meta-lindelof.md).
Each word can be excluded from all the chosen neighbourhoods of the
feet by increasing their thresholds past its length. For any single
choice of thresholds, some word belongs to uncountably many of these
neighbourhoods.
