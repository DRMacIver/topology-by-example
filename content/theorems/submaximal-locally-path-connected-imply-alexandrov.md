---
name: 'Locally path connected submaximal spaces are Alexandrov'
kind: implication
hypotheses: [locally-path-connected, submaximal]
conclusion: alexandrov
status: lean
lean: TopologyByExample.SubmaximalSpace.alexandrov
---
## Statement

A [locally path connected](../properties/locally-path-connected.md)
[submaximal](../properties/submaximal.md) space is
[Alexandrov](../properties/alexandrov.md).

## Proof

Fix $x$ and take the neighbourhood $U$ from the
[small loop argument](submaximal-implies-semilocally-simply-connected.md).
Choose a path connected open neighbourhood $V$ of $x$ inside $U$.
The image of each path in $V$ starting at $x$ is compact and connected,
so each of its points specialises to $x$. Thus every point of $V$ belongs
to every open neighbourhood of $x$. This gives a smallest open neighbourhood
at every point, making arbitrary intersections of open sets open. $\blacksquare$
