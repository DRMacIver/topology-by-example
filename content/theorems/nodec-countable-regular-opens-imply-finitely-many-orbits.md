---
name: Finitely many orbits in nodec spaces with countably many regular open sets
kind: implication
hypotheses: [nodec, countably-many-regular-open-sets]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.NodecSpace.finite_orbits
---
## Statement

A [nodec](../properties/nodec.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

There are [only finitely many regular open sets](finite-regular-open-algebra.md).
For each point record the regular open sets containing it and whether
its singleton is nowhere dense. We show that any two points $x,y$
with the same record can be interchanged by a homeomorphism.

Let $e$ transpose $x$ and $y$. For any open $U$, put
$R=\operatorname{int}\overline U$ and $D=R\setminus U$. Then
$R$ is regular open, so $e^{-1}(R)=R$. Also $D$ is nowhere dense
as a subset of the boundary of $U$.

If $\{x\}$ and $\{y\}$ are nowhere dense, so is $e^{-1}(D)$, since it
lies in $D\cup\{x,y\}$. Otherwise neither $x$ nor $y$ lies in $D$,
so $e^{-1}(D)=D$. In either case $e^{-1}(D)$ is closed by the nodec
property. Thus $e^{-1}(U)=R\setminus e^{-1}(D)$ is open. The
transposition is continuous and is its own inverse. $\blacksquare$
