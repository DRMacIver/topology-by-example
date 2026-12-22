---
name: Ultraconnected open covers in dimension at most one
kind: general
concerns: {properties: [artinian, dim-at-most-one, ultraconnected]}
status: lean
lean: TopologyByExample.ArtinianSpace.ultraconnected_cover
---
## Statement

Every [Artinian space](../properties/artinian.md) of
[dimension at most one](../properties/dim-at-most-one.md) has a finite
open cover by nonempty [ultraconnected](../properties/ultraconnected.md)
sets with no three distinct members meeting.

## Proof

Take a [finite cover by incomparable ultraconnected open sets](artinian-ultraconnected-cover.md)
$U_i$. By the dimension bound it has an open shrinking $V_i\subseteq U_i$
of multiplicity at most two. In fact $V_i=U_i$ for every $i$.

Indeed, the traces on $U_i$ of the $V_j$ form a finite open cover of
$U_i$. If none of them were all of $U_i$, their complements in $U_i$
would be nonempty closed sets with empty intersection. This contradicts
ultraconnectedness by induction on the size of the family.
So $U_i\subseteq V_j\subseteq U_j$ for some $j$, forcing $j=i$ by
incomparability. $\blacksquare$
