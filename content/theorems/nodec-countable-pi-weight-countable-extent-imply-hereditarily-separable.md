---
name: 'Countable extent gives hereditary separability in nodec spaces of countable π-weight'
kind: implication
hypotheses: [countable-pi-weight, nodec, countable-extent]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.RigidTraces.hereditary_self
---
## Statement

A [nodec](../properties/nodec.md) space with
[countable π-weight](../properties/countable-pi-weight.md) and
[countable extent](../properties/countable-extent.md) is
[hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Fix $A\subseteq X$. From each element of a countable π-base meeting
$A$, choose a point in its intersection with $A$. Call the resulting
countable set $D$. Every nonempty open subset of
$\operatorname{int}\overline A$ contains a basic set meeting $A$,
hence meets $D$. Thus $A\setminus\overline D$ lies in the boundary
of $\overline A$. This remainder is nowhere dense, so all its subsets
are closed in $X$. It is closed discrete and hence countable. Adding
it to $D$ gives a countable dense subset of $A$. $\blacksquare$
