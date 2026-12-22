---
name: Omitting all isolated marks after exchanging two branches
kind: general
concerns:
  properties: [artinian, t0, finite, connected, rigid, ultraconnected,
    has-closed-point, has-isolated-point, has-cut-point, collectionwise-hausdorff,
    homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.Branches.twins_erase
---
## Statement

Let $X$ be a finite connected rigid T₀ space failing
[collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md).
At a closed point of $X$ attach
[two interchangeable branches](artinian-interchangeable-branches.md)
with the same infinite rigid ultraconnected Artinian T₀ space
without closed points. Call the resulting space $E$.
Form $E'$ by [adding a predecessor](artinian-removing-isolated-cuts.md)
at each isolated point of $E$.

Both spaces fail collectionwise Hausdorffness. The space $E'$
admits a [set of moving marks](infinite-moving-marked-indiscrete-fibres.md)
omitting just finitely many points and containing no isolated,
closed or cut point.

## Proof

The original space embeds as a closed subspace at each stage, so a
closed discrete subset obstructing collectionwise Hausdorffness
continues to do so.

The exchange moves every point of both branches and fixes just
the original finite space. Mark the points that move. Adding the
predecessors and [pulling back the marks](artinian-moving-marks-without-cuts.md)
leaves no marked cut point and still omits only finitely many points,
including all closed points. Finally
[remove the isolated marks](moving-unmark-isolated-points.md).
This preserves the motion and adds only finitely many omissions.
$\blacksquare$
