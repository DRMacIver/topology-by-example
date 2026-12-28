---
name: Countably pracompact meta-Lindelöf spaces are quasi-H-closed
kind: implication
hypotheses: [countably-pracompact, meta-lindelof]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.CountablyPracompactSpace.quasiHClosed
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Let $D$ be dense with every sequence in $D$ having a cluster point in
the space. Given an open cover, take a point-countable open refinement
$\mathcal V$. For each $x\in D$, list the members of $\mathcal V$
containing $x$ as $V(x,k)$ for $k\in\mathbb N$, allowing repetitions.

Suppose no finite subfamily covers $D$. Recursively choose $x_n\in D$
outside every $V(x_i,k)$ with $i<n$ and $k\le n$. Take a member $W$
of $\mathcal V$ containing a cluster point of this sequence. Infinitely
many terms lie in $W$. But once $x_i\in W$, we have $W=V(x_i,k)$
for some $k$, so all terms after $\max\{i,k\}$ miss $W$.

Thus finitely many refinement members cover $D$. Replacing them by
original members containing them gives a finite family with dense
union. $\blacksquare$
