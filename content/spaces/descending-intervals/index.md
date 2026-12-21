---
name: A descending chain with a shared interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedInterval.Lower
  module: TopologyByExample.Spaces.SharedInterval.LowerStrips
forms:
  subject: the descending chain with a shared interval
---
## Definition

Take a sequence of distinct points $s_0,s_1,\ldots$ and disjoint
copies $J,I_0,I_1,\ldots$ of the closed unit interval, all disjoint
from the sequence. Put
$$
U_n=J\cup\bigcup_{i=0}^{n}(\{s_i\}\cup I_i).
$$
A set is open if it has open trace on every interval and contains
$U_n$ whenever it contains $s_n$. Thus the $s_n$ form a closed
copy of the natural numbers with the lower set topology and each
$U_n$ is the least neighbourhood of $s_n$.

## Description

Every finite open cover contains
[the whole space as a member](finite-dimensional.md).
The increasing countable cover by the sets $U_n$, however,
[has no point-finite open refinement](countably-metacompact.md).
The private intervals $I_n$ make the sets $U_n$
[regular open](semiregular.md) while the common interval $J$
[connects them](locally-connected.md).
