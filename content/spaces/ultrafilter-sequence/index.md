---
name: Ultrafilter sequence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterSequence
  module: TopologyByExample.Spaces.UltrafilterSequence
forms:
  subject: the ultrafilter sequence space
---
## Definition

Choose a countable dense subset $D$ of $I=[0,1]$, a free ultrafilter
$\mathcal F$ on $\mathbb N$ and, for each $x\in I\setminus D$, a sequence
$u_x$ in $D$ converging to $x$ in the Euclidean topology.

On $I\cup\{p\}$ isolate $D$. At $x\in I\setminus D$, called a *branch*,
use the sets $\{x\}\cup u_x[A]$ for $A\in\mathcal F$ as a neighbourhood
base. At $p$ use the complements of countable Euclidean closed subsets of
$I$. This last prescription gives open sets because each sequence
approaching a point outside such a closed set eventually avoids it.
