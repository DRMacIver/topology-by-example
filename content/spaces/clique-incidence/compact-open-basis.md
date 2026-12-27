---
value: true
status: lean
lean: TopologyByExample.ScottCliqueIncidence.prespectralSpace
---
In the test space $S$ the [specialisation order](../../glossary/specialisation-preorder.md)
is inclusion of cliques with the word fixed. Indeed, $[w;\varnothing]$
detects the word and $[w;\{i\}]$ detects each member of a clique with
that word. Conversely, enlarging the clique preserves membership in
every basic open set.

If $F$ is a finite clique, $[w;F]$ is the principal upper set of
$(w,F)$, so any open set containing that point covers $[w;F]$.
If $F$ is not a clique, $[w;F]$ is empty. Thus $S$ is a
[$B$-space](../../properties/b-space.md) and the displayed basis
consists of compact open sets.

In the [incidence space](../../theorems/scott-incidence-spaces.md)
the least open neighbourhoods of $b$ and the $z_{i,n}$ are compact
by the same one-member cover argument. The latter neighbourhoods also
form a basis at the tips. Adjoining $d_i$ to $U_{i,n}$ preserves
compactness and gives the required neighbourhoods at the feet.
$\blacksquare$
