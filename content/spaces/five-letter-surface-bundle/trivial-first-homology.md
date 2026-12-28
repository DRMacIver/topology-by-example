---
value: true
status: lean
lean: TopologyByExample.FiveLetters.trivial_first
---
By [degree-one Hurewicz](../../theorems/degree-one-hurewicz.md)
and [path connectedness](path-connected.md), it suffices to show
that every homomorphism from the
[fundamental group $N\rtimes\Gamma$](aspherical.md) to an abelian
group is trivial. Such a homomorphism kills $\Gamma$, because
[first homology of $X$ vanishes](../octagon-of-pages/trivial-first-homology.md).

*Stabilisers of triples.* The [monodromy](results/monodromy.md)
contains $e$ and $h$, hence also $r=eh=(0\,1\,2\,3\,4)$ and
$v=er^2e=(1\,3\,2)$. Powers of $r$ can send $4$ to any letter.
Keeping $4$ fixed, the identity and the permutations $v^k h$
can send $0$ to any other letter. Keeping both $4$ and $0$
fixed, powers of $v$ permute the remaining three transitively.
Successively undoing these moves sends any ordered triple of
distinct letters to $(4,0,2)$. Thus the setwise stabiliser of
each triple induces every permutation of its three letters.

*Each factor.* Restriction to $N_A$ factors through
$H_1(F_A;\mathbb Z)$ by the same Hurewicz isomorphism. Conjugating
by elements of $\Gamma$ that preserve $A$ shows that the induced
map is invariant under all relabellings of the three indices.
The [surface calculation](../octagon-of-pages/results/boundary-isomorphism.md)
gives two families of generators, differences of two edges of the
first graph and differences of two paths across the annuli at
angle zero. Within either family the relabellings carry any ordered
pair of distinct paths to any other. All their differences thus
have a common image $a$. Adding the differences for the pairs
$(0,1)$ and $(1,2)$ gives the difference for $(0,2)$, so $a+a=a$
and $a=0$. This kills each $N_A$, hence their finite product and
the whole group. $\blacksquare$
