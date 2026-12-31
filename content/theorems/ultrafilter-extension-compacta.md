---
name: 'A subset of an ultrafilter closed extension is compact iff its trace on the original space is compact and its trace on the core is finite'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [compact]
status: lean
lean: TopologyByExample.CantorUltrafilter.compact_iff
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all points of $R$ marked and with an ultrafilter $\mathcal U$
on $\mathbb N$. Then $K\subseteq E$ is compact exactly when
$K\cap R$ is compact in $R$ and $K\cap\mathbb N$ is finite.

## Proof

*If $K$ is compact.* The copy of $R$ is closed, so $K$ has compact
trace there.
Collapse $R$ to $0$ and fix $\mathbb N$, giving a continuous map to
$\mathbb N$ with the ultrafilter topology. Indeed, the inverse image
of any nonempty open set has the same large trace on $\mathbb N$,
and its trace on $R$ is either all of $R$ or empty. The image of $K$
is [finite](../spaces/free-ultrafilter-topology/anticompact.md), so
$K\cap\mathbb N$ is finite.

*If the traces satisfy these conditions.* The union of a compact
subset of $R$ and finitely many
points of $\mathbb N$ is compact in $E$. $\blacksquare$
