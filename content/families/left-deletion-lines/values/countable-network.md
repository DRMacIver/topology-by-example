---
property: countable-network
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_network
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_network I'
---
Suppose there is a countable network. It is nonempty since the line
is nonempty. List its members as $N_0,N_1,\ldots$ with repetitions
if necessary. For each $n$ only countably many $x\in N_n$ satisfy
$N_n\cap(a,x)=\varnothing$ for some $a<x$, since their chosen
gaps are disjoint and contain distinct rationals.

Choose $x$ avoiding all those exceptional points. For each $n$ take
$y_n$ in $(x-1/(n+1),x)$, choosing it in $N_n$ whenever $x\in N_n$.
The range is countable and becomes ordinarily closed on adjoining
$x$. Deleting it at $x$ gives an open neighbourhood containing no
$N_n$ that contains $x$, a contradiction. $\blacksquare$
