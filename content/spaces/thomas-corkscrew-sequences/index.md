---
name: Thomas corkscrew sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThomasCorkscrewSequences.ThomasSeqs
  module: TopologyByExample.Spaces.ThomasCorkscrewSequences
forms:
  subject: the space of Thomas corkscrew sequences
---
## Definition

Let $Z$ be the [Thomas corkscrew](../thomas-corkscrew/index.md) with its ends $a=a^+$ and $b=a^-$. Let $S=S(Z;a,b)$ be the space of sequences in $Z$ that are eventually $a$, with the topology that was defined for [corkscrew sequences](../corkscrew-sequences/index.md): the *start* $s(x)$ of $x\in S$ is the largest $i$ with $x_i=b$, or $0$, and a neighbourhood base at $x$ is given by the sets
$$
\operatorname{Box}_{s(x)}(O)=\{y\in S:y_i\in O_i\text{ for all }i\ge s(x)\}
$$
with open sets $O_i\ni x_i$ of $Z$. The space is the [T₀ quotient](../../glossary/t0-quotient.md) of $S$.

## Description

[Every continuous real-valued function on the space is constant](strongly-connected.md). The space is [regular](regular.md), [Hausdorff](t2.md) and [metacompact](metacompact.md), and it is [not a Baire space](baire.md). It is [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md). Since [completely regular pseudocompact spaces are Baire spaces](../../theorems/completely-regular-pseudocompact-implies-baire.md), it is not completely regular.
