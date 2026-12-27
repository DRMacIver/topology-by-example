---
name: 'Joint approximation by increasing compact sets'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.tendsto_increasing_nonemptyCompacts
---
## Statement

Let $F_i$ and $G$ take a parameter $x\in X$ to nonempty compact
subsets of $Y$ with the Vietoris topology. Suppose each $F_i$ is
continuous, the indices are preordered, and $F_i(x)\subseteq F_j(x)$
for $i\le j$. Suppose $F_i(x)\subseteq G(x)$ everywhere, and that
at a parameter $a$ the union of the $F_i(a)$ is dense in $G(a)$.
Assume also that each open set containing $G(a)$ contains $G(x)$
near $a$. Then $F_i(x)$ tends to $G(a)$ jointly as $i$ tends to
infinity in the given order and $x$ tends to $a$.

More precisely, for each Vietoris neighbourhood of $G(a)$ there are
a neighbourhood of $a$ and finitely many indices such that $F_i(x)$
lies in the given neighbourhood whenever $x$ is in the chosen
neighbourhood and $i$ dominates all the chosen indices.

## Proof

Containment in any open neighbourhood of $G(a)$ persists for
all nearby $x$ uniformly in $i$, since every $F_i(x)$ lies in $G(x)$.
If an open $V$ meets $G(a)$ then it meets some $F_j(a)$ by density.
Continuity gives a neighbourhood of $a$ in which $F_j(x)$ meets $V$.
All larger $F_i(x)$ meet $V$ there too. These are the two subbasic
tests for Vietoris convergence. For a finite intersection of
subbasic neighbourhoods take all the indices obtained and
intersect the corresponding parameter neighbourhoods. $\blacksquare$
