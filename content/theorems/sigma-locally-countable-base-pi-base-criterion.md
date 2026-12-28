---
name: A criterion for obtaining a σ-locally finite $\pi$-base
kind: general
concerns: {properties: [sigma-locally-countable-base, sigma-locally-finite-pi-base]}
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.piBase_of_hits
---
## Statement

Suppose $\mathcal B=\bigcup_n\mathcal B_n$ is a
[σ-locally countable base](../properties/sigma-locally-countable-base.md),
with each $\mathcal B_n$ locally countable. If every nonempty open set
contains a nonempty open set meeting only countably many members of
$\mathcal B$, then the space has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Retain the nonempty members of $\mathcal B$ meeting only countably
many members of $\mathcal B$. They form a $\pi$-base by hypothesis.

Fix $n$ and let $\mathcal G$ be the retained members of $\mathcal B_n$.
For each $V\in\mathcal B$ meeting only countably many members of
$\mathcal G$, form the set
$$
T_V=\{A\in\mathcal G:A\cap V\ne\varnothing\}.
$$
These $V$ cover the space by local countability of $\mathcal B_n$.
Every $A\in\mathcal G$ belongs to only countably many $T_V$, since
it meets only countably many $V$. Hence each $T_V$ intersects only
countably many other sets $T_W$.

Join two sets $T_V$ by an edge if they intersect. Each component
is countable, since from a fixed vertex only countably many vertices
can be reached in any finite number of steps. Its union is also
countable. Assign distinct natural numbers to the members of this
union. This numbers every member of $\mathcal G$ unambiguously,
since the sets $T_V$ containing it all lie in the same component.

Now each $V$ meets at most one member of $\mathcal G$ bearing any
fixed number. Grouping by $n$ and the number assigned gives
countably many locally finite families. $\blacksquare$
