---
value: true
status: lean
lean: TopologyByExample.EndFan.compactOpen
---
The end is fixed by all homeomorphisms since it alone has no least
open neighbourhood. Spine vertices are distinguished by having
infinite least open neighbourhoods. Two distinct spine vertices are adjacent
exactly when these neighbourhoods meet.

Fixing any isolated edge is an open condition on a homeomorphism.
Fixing two consecutive spine edges fixes their common vertex and
then both other endpoints. Adjacency now forces all spine vertices
to be fixed, so each tail is preserved. Fixing a pendant edge fixes
its unique pendant endpoint. Hence every basic neighbourhood has
a setwise stabiliser containing a neighbourhood of the identity.

For any basic neighbourhood $B$ and homeomorphism $f$, the equality
$g(B)=f(B)$ therefore holds for $g$ sufficiently close to $f$,
since postcomposition with $f^{-1}$ is continuous. Choosing $B$
at $x$ inside $f^{-1}(U)$ proves joint continuity of evaluation.
Choosing $B$ at $f^{-1}(x)$ inside $U$ gives $g^{-1}(f(B))=B$ and
proves joint continuity of inverse evaluation. By compactness in the
compact-open tests these give continuity of composition and inversion. $\blacksquare$
