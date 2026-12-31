---
name: Branches and thin sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SplitTreeTraces.nontrivial}
lean:
  type: TopologyByExample.SplitTreeTraces.Space
  module: TopologyByExample.Spaces.SplitTreeImages
forms:
  subject: the space of branches and thin sets
---
## Definition

Code all finite binary strings by distinct even natural numbers. For
$b\in 2^{\mathbb N}$ let $B_b$ be the set of codes of its finite
initial segments. Write $O$ for the odd numbers. Call a set of natural
numbers *thin* if it meets each $B_b$ in a finite set. Put
$$
\mathcal A=\{B_b:b\in 2^{\mathbb N}\}\cup
\{A\subseteq\mathbb N: O\subseteq A\text{ and }A\text{ is thin}\}.
$$

Start with the natural numbers, all isolated, and adjoin a distinct
point $p_A$ for each $A\in\mathcal A$. At $p_A$ use the neighbourhood
base
$$
N(A,F)=\{p_A\}\cup(A\setminus F),\qquad F\subseteq\mathbb N\text{ finite}.
$$
Two such neighbourhoods at the same point intersect in one of the
same form, and basic neighbourhoods at distinct added points intersect
only in isolated points.

## Description

The branches give [uncountably many clopen sets](countably-many-clopen-sets.md).
Every sequence of isolated points either has thin range or meets some
branch infinitely often. In both cases it visits a compact basic
neighbourhood infinitely often, so it
[has a cluster point](countably-pracompact.md).
The thin sets also restrict real functions. Every continuous real-valued
function takes a common value at their added points, and all but countably
many of the branch points must take that value too. Thus the space
is [functionally countable](functionally-countable.md).
