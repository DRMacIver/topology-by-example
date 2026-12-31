---
name: Binary layers of the Suslin double arrow
construction: base
requires: [binary-souslin-tree]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.PrefixLayers.Example.nonempty
    lean_proof: TopologyByExample.PrefixLayers.Example.nonempty required_pos_binary_2d_souslin_2d_tree
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.PrefixLayers.Example.nontrivial
    lean_proof: TopologyByExample.PrefixLayers.Example.nontrivial required_pos_binary_2d_souslin_2d_tree
lean:
  type: TopologyByExample.PrefixLayers.Example.Space required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.PrefixLayers.Normal
forms:
  subject: the space of binary layers of the Suslin double arrow
---
## Definition

Assume there is a [normal binary Souslin tree](../../axioms/binary-souslin-tree.md)
and let $K$ be the [Suslin double arrow](../suslin-double-arrow/index.md).
Choose a [point-countable family](../../theorems/point-countable-clopens-on-lines.md)
of nonempty clopen sets $V_i\subseteq K$ for $i<\omega_1$, meaning that
each point of $K$ lies in at most countably many $V_i$.
Choose distinct $q_i\in 2^\omega$.

For each finite binary string $s$ take one open copy $\{s\}\times K$.
Add a point $p_i$ for every $i<\omega_1$, with basic neighbourhoods
$$
W(i,m)=\{p_i\}\cup
  \bigcup_{n\ge m}\{q_i\upharpoonright n\}\times V_i.
$$
Here $q_i\upharpoonright n$ is the word formed by the first $n$ bits
of $q_i$. The points $p_i$ are called tips.

## Description

The union of the countably many layers is dense. This gives the
[countable chain condition](countable-chain-condition.md), whereas
the uncountably many tips defeat
[strong star-Lindelöfness](strongly-star-lindelof.md). Every point
has a [compact neighbourhood](weakly-locally-compact.md).

The definition works on either side of the continuum hypothesis.
Under CH the space is [neither countably paracompact nor normal](results/ch.md).
Under Martin’s axiom for $\sigma$-centred orders with
CH false, the space is [perfectly normal](results/positive.md).
It then separates strong star-Lindelöfness from weak Lindelöfness
even among perfectly normal Čech-complete spaces.
