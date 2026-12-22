---
name: 'Clopen separation in paracompact scattered Hausdorff spaces'
kind: implication
hypotheses: [paracompact, t2, scattered]
conclusion: ultranormal
status: lean
lean: TopologyByExample.ultra_of_scattered
---
## Statement

Every paracompact scattered Hausdorff space is ultranormal.

## Proof

Argue by induction on the Cantor–Bendixson height. Cover the space
by open sets isolating their centres at the respective ranks, and
take a locally finite open refinement. Each point has a neighbourhood
whose closure $K$ lies in a finite union of the original sets.
Thus at a limit height, $K$ has smaller height. At a successor height,
$K$ meets the last nonempty derivative in only finitely many points.

In the latter case separate two disjoint closed sets in $K$ by a
continuous function taking values zero and one on them. Choose
$0<a<b<1$ so that $[a,b]$ misses the values on that finite set.
The inverse image of $[a,b]$ has smaller height. Separate the two
end fibres there by a clopen set containing the lower fibre.
Adjoining the points where the function is less than $a$ gives
a clopen separator in $K$.

Thus each point has a closed ultranormal neighbourhood. A locally
finite closed refinement of these neighbourhoods gives ultranormality
by the locally finite closed sum theorem for clopen separation.
$\blacksquare$
