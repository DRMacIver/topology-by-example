---
property: compact-open-homeo-group
value: true
status: lean
lean: TopologyByExample.DoubleRay.Walk.compactOpen
lean_proof: "TopologyByExample.DoubleRay.Walk.compactOpen A"
---
The two pole pairs are precisely the nonsingleton classes of
indistinguishable points. Their least neighbourhoods determine the caps,
hence also the two wings and the closed base. A homeomorphism permutes
the sides and restricts to homeomorphisms on the base and between the
wings. The permutation is locally constant by testing a pole in a cap.
The restriction maps, identifying each wing with the same half-line,
are continuous by compact-open tests.

Conversely a test $g(K)\subseteq V$ with $K$ compact and $V$ open is
unchanged on replacing $K$ by its compact saturation. The
[compact traces](coherent.md) then give tests on the individual pieces.
For a whole cap it suffices to fix the side permutation. Thus these
maps determine the topology. [Composition and inversion are continuous](../../../theorems/locally-compact-locally-connected-t2-implies-compact-open-homeo-group.md)
on each piece by local compactness, local connectedness and Hausdorffness.
The side permutation determines which restrictions to compose or invert. $\blacksquare$
