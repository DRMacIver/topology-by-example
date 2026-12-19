---
value: true
status: lean
lean: TopologyByExample.RationalKSpace.instSecondCountableTopology
---
## Proof

The set $\mathbb{Q}\setminus K$ is open. At $0$ the defining condition
holds for every radius. Each nonzero $x\notin K$ has a usual ball
missing $K$, since $B(x,|x|/2)$ meets only finitely many terms of
the sequence and the radius can be reduced to avoid them.

Let $\mathcal{B}$ be the countable base of balls with positive rational
radius and rational centre for the usual topology of $\mathbb{Q}$.
All its members are open in the K-topology, as are the sets
$V\setminus K$ for $V\in\mathcal{B}$. These two countable families
together form a base. At a nonzero point the first family suffices.
At $0$, every neighbourhood contains some $B(0,r)\setminus K$, hence
contains $B(0,s)\setminus K$ for a rational $s$ with $0<s<r$.
$\blacksquare$
