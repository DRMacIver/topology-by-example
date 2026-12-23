---
name: Corkscrew sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CorkscrewSequences.CorkscrewSeqs
  module: TopologyByExample.Spaces.CorkscrewSequences
forms:
  subject: the space of corkscrew sequences
---
## Definition

*The space of sequences.* Let $Z$ be a [T₁](../../properties/t1.md) and [regular](../../properties/regular.md) space with two different points $a$ and $b$. The set $S=S(Z;a,b)$ consists of all sequences $x=(x_i)_{i\in\mathbb N}$ in $Z$ with $x_i=a$ for almost all $i$. The *start* $s(x)$ of $x\in S$ is the largest $i$ with $x_i=b$, or $0$ if there is no such $i$. For $n\in\mathbb N$ and sets $O_i\subseteq Z$, $i\ge n$, put
$$
\operatorname{Box}_n(O)=\{y\in S:y_i\in O_i\text{ for all }i\ge n\}.
$$
A set $W\subseteq S$ is open if for each $x\in W$ there are open sets $O_i\subseteq Z$ with
$$
x\in\operatorname{Box}_{s(x)}(O)\subseteq W.
$$
This defines a topology on $S$. For intersections, use the sets $O_i\cap O'_i$. The coordinates of $x$ before its start do not matter: if $x$ and $y$ have the same start $s$ and $x_i=y_i$ for all $i\ge s$, then $x$ and $y$ belong to the same open sets.

*The example.* Let $Z$ be the [sequentially compact Tychonoff corkscrew](../seq-compact-tychonoff-corkscrew/index.md), and let $a=a^+$ and $b=a^-$ be its ends. The space of *corkscrew sequences* is the [T₀ quotient](../../glossary/t0-quotient.md) $X$ of $S$.

## Description

[Every continuous real-valued function on the space is constant](strongly-connected.md). The space is [regular](regular.md), [Hausdorff](t2.md) and [countably paracompact](countably-paracompact.md). For each $k$ the sequences that equal $a$ from the index $k$ on form a closed nowhere dense set, and these sets cover the space, so it is [not a Baire space](baire.md).

The space is [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), and [completely regular pseudocompact spaces are Baire spaces](../../theorems/completely-regular-pseudocompact-implies-baire.md). [Countably compact regular spaces are Baire spaces](../../theorems/countably-compact-regular-implies-baire.md) as well. So the space is neither completely regular nor countably compact.
