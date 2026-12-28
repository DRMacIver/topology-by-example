---
name: Three Michael lines with a Lindelöf square
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PowerThreshold.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.PowerThreshold.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.PowerThreshold.nontrivial}
lean:
  type: TopologyByExample.PowerThreshold.Space (Fin 3)
  module: TopologyByExample.Spaces.PowerThreshold
forms:
  subject: the sum of three Michael lines
references:
  - {source: okunev-tamano-1996, locator: 'Theorems 1.5, 1.12 and 1.13', note: 'The disjoint sets, the criterion for finite powers and related examples. The theorem numbers have not been checked against the paper.'}
---
## Definition

For a countable set $J$ of labels, choose pairwise disjoint sets
$E_i\subseteq\mathbb R$ for $i\in J$ as follows. Call a closed set
$F\subseteq\mathbb R^n$ **fat** if for each $A\subseteq\mathbb R$ of
cardinality less than $\mathfrak c$ some tuple in $F$ has every
coordinate outside $A$. Require that $E_i^n$ meet every fat closed
set for every finite $n$. [Such sets exist](results/blocks.md).

For each $i$ take a copy of the real line with the usual neighbourhoods
at the points of $\bigcup_{j\ne i} E_j$. Isolate all remaining points.
Let $X_J$ be the [disjoint sum](../../operators/sum.md) of these lines.

Here $J=\{0,1,2\}$.

## Description

Any two coordinates miss at least one of the three labels. This makes
the [square Lindelöf](lindelof-square.md). In the cube, one coordinate
from each summand suffices to produce an
[uncountable closed discrete subspace](results/diagonal.md).
Taking [countably many summands](../countably-many-michael-lines/index.md)
moves the same obstruction beyond every finite power.
