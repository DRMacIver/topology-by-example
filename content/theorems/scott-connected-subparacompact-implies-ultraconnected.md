---
name: Connected subparacompact spaces with the Scott topology are ultraconnected
kind: implication
hypotheses: [scott, connected, subparacompact]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ScottTopologySpace.ultraconnected_of_connected_subparacompact
---
## Statement

Every [connected](../properties/connected.md) [subparacompact](../properties/subparacompact.md)
space with the [Scott topology](../properties/scott.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

Write $a\sim b$ when the closures of $\{a\}$ and $\{b\}$ meet.
Suppose $a,b\in\overline{\{x\}}$. If $a\not\sim b$, the complements of
their closures cover the space. By subparacompactness there is an open
refinement in which exactly one member contains $x$. Every member meeting
$\overline{\{x\}}$ contains $x$, so that one member contains both $a$ and $b$,
which is impossible.

It follows that $\sim$ is transitive. Indeed, if $a\sim x$ and $x\sim b$,
the two witnesses lie in $\overline{\{x\}}$ and hence have a common
specialisation, which also witnesses $a\sim b$.

Each equivalence class is clopen. Membership is constant on comparable
points, so the class and its complement are upper sets. Both are Scott
open, since each member of a nonempty directed set is comparable with
its supremum whenever that supremum exists. Connectedness gives at most
one class. $\blacksquare$
