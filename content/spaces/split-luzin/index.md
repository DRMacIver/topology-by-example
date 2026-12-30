---
name: Split Luzin subgroup with countable deletions
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitLuzin.Space required_pos_ch
  module: TopologyByExample.Spaces.SplitLuzin
forms:
  subject: the split Luzin subgroup with countable deletions
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Choose an
[additive Luzin subgroup](../../theorems/additive-luzin-subgroup.md)
$H\subseteq\mathbb R$ that meets each nonempty open interval
uncountably and is ω-Rothberger in its ordinary topology.

Replace each $s\in H$ by two points $s^-,s^+$. At $s^-$ take the
basic neighbourhoods
$$
\{s^-\}\cup\{t^-,t^+:t\in H\setminus C,\ s-\varepsilon<t<s\},
$$
where $\varepsilon>0$ and $C\subseteq H$ is countable. At $s^+$
replace the inequalities by $s<t<s+\varepsilon$. Denote the space by
$X$ and write $p(s^\pm)=s$.

## Description

The projection $p$ is two-to-one. Any continuous map into a separable
metric space must
[identify the two points](../../theorems/split-line-small-diagonal-maps.md)
over all but countably many labels. In fact, a subspace admits a
[separable compression](results/compression.md) exactly when it
retains both points over only countably many labels.

The space is [totally separated](totally-separated.md),
[homogeneous](homogeneous.md), [Baire](baire.md) and [nodec](nodec.md). It is
[ω-Rothberger](omega-rothberger.md), so in particular
[ω-Menger](../../theorems/omega-rothberger-implies-omega-menger.md).
Every [subspace](results/hereditary.md) and every
[finite power](results/powers.md) is Rothberger. These conclusions
cannot be combined, since the [square](results/square.md) contains
an uncountable discrete subspace.

The labels give a continuous real function with finite fibres.
Every [F-space subspace](results/f-spaces.md) is countable, as is
every [semiregular or strongly locally homogeneous subspace](results/regular.md).
Since $X$ is uncountable, it is itself neither semiregular nor
strongly locally homogeneous.
