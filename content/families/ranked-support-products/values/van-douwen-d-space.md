---
property: van-douwen-d-space
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.not_d
lean_proof: 'TopologyByExample.RankedSupports.Mixed.not_d k'
---
First consider either single factor. Choose one admitted label
$a(x)$ for each point $x$. Assign to $x$ the clopen neighbourhood
requiring zero at $a(x)$. Indeed the label cannot be its own
child, by the rank inequality.

If $D$ is closed discrete, it is countable by
[Lindelöfness](lindelof.md). Take a root of countable rank
strictly above the ranks of all $a(d)$ for $d\in D$, with
precisely these children. Every point has a neighbourhood
meeting $D$ in at most one point. Thus the children form one
sparse set below the root rank and the label is admitted.
Its point has value one at each $a(d)$, so it escapes every
neighbourhood assigned on $D$.

Fixing empty supports elsewhere gives a closed copy of one
factor in the product. The D-property passes to closed subspaces
by assigning the complement to points outside the subspace. $\blacksquare$
