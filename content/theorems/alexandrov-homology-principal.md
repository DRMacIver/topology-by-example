---
name: Homology isomorphisms over principal opens
kind: general
concerns:
  properties: [alexandrov, contractible, acyclic]
status: lean
lean: TopologyByExample.PrincipalComparison.homologyIso
---
## Statement

Let $f:X\to Y$ be continuous, with $Y$
[Alexandrov](../properties/alexandrov.md). Suppose the inverse image
of each least open neighbourhood in $Y$ is
[contractible](../properties/contractible.md). Then $f$ induces an
isomorphism on [singular homology](../glossary/singular-homology.md)
in every degree over every commutative coefficient ring.

## Proof

Write $U_y$ for the least open neighbourhood of $y$. It is
contractible by [specialisation](specialization-relative-homotopy.md),
since every neighbourhood of $y$ contains every point of $U_y$.
The restriction over $U_y$ thus induces homology isomorphisms.
The same holds over the empty set.

Fix the coefficients. We prove the result in degree $n$ for all such
maps, by induction on $n$. This includes the restrictions over arbitrary
open subsets, since the least open neighbourhoods are unchanged there.

*Surjectivity.* Suppose the assertion of surjectivity holds over two
open sets. It holds over their union by the
[Mayer–Vietoris comparison](mayer-vietoris-surjective.md) if $n>0$,
since in degree $n-1$ we already have isomorphisms on both pieces
and their intersection. For $n=0$ every class on the union is a sum
of classes from the two pieces. This proves surjectivity over finite
unions of least neighbourhoods. Any class on $Y$ has
[compact support](compact-support-singular-homology.md), covered by
finitely many such neighbourhoods, so it lifts.

*Injectivity.* We can now use surjectivity in degree $n$ on every
intersection. If we have injectivity on two open sets, we obtain it
on their union by [Mayer–Vietoris](mayer-vietoris-injective.md) for
$n>0$. In degree zero represent a class in the kernel by a pair of
classes on the two inverse images. Its image pair is a relation coming
from the intersection. Lift this relation using surjectivity there.
By injectivity on the two pieces, the original pair is the lifted
relation, so represents zero. Thus we have injectivity over finite
unions of least neighbourhoods.

For $v\in\ker f_*$ use a
[compact diagram](compact-metrizable-homology-diagram.md)
$i:A\to X$, $j:B\to Y$, $r:A\to B$, with $fi=jr$ and $v=i_*w$,
$r_*w=0$. Finitely many least neighbourhoods cover $j(B)$.
Then $i$ takes values in the inverse image of their union and its
class maps to zero already over that union. By injectivity there,
$v=0$. $\blacksquare$
