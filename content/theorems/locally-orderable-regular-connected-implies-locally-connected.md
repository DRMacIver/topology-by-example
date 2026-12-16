---
name: 'Connected regular locally orderable spaces are locally connected'
kind: implication
hypotheses: [locally-orderable, regular, connected]
conclusion: locally-connected
status: lean
lean: TopologyByExample.LocallyOrderableSpace.connectedLocal
cross_ids:
  pi-base: [T000755]
---
## Statement

Every connected regular locally orderable space is locally connected.

## Proof

Given a neighbourhood of $x$, take a closed neighbourhood $F$ of
$x$ inside it and inside an orderable neighbourhood. In the latter
choose a closed interval $I=[a,b]$ that is a neighbourhood of $x$ and
lies in the interior of $F$. Thus $I$ is closed in $F$ and hence in
the whole space. Except possibly at $a,b$, every point of $I$ is an
interior point in the whole space.

If $I$ is disconnected, split it into two nonempty relatively clopen
pieces. Each must contain an endpoint, since a piece missing both
endpoints would be open and closed in the whole space. Neither piece
can split again, as three disjoint pieces cannot each contain an
endpoint. Thus the piece containing $x$ is a connected neighbourhood.
If $I$ is connected, use $I$ itself.
$\blacksquare$
