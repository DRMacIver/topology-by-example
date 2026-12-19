---
name: Closures of compact sets in pseudonormal spaces with countable indistinguishability classes
kind: general
concerns:
  properties: [pseudonormal, compact]
status: lean
lean: TopologyByExample.SmallClassRetraction.compactClosure
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md). Suppose
all singleton closures are compact and all classes of topologically
indistinguishable points are countable. Then the closure of every
compact subset of $X$ is compact.

## Proof

Write $q:X\to Q$ for the Kolmogorov quotient. The
[closed points of $Q$](pseudonormal-countable-classes-retraction.md)
form a Hausdorff retract $Y$. The retraction $r$ can be chosen with
$r(z)\in\overline{\{z\}}$ for each $z\in Q$.

For compact $K\subseteq X$, put $C=q[K]$. Then $r[C]$ is compact,
hence closed in $Y$. It follows that $r[\overline C]\subseteq r[C]$.
Every point of $\overline C$ therefore belongs to the saturation
of $r[C]$ in $Q$, since any open set containing $r(z)$ contains $z$.
The saturation of a compact set is compact, as finitely many open sets
covering the set cover its saturation as well. Thus $\overline C$ is
a closed subset of a compact set and is compact.

Open sets in $X$ are exactly the inverse images of open sets in $Q$.
Consequently $q[\overline K]=\overline C$, and a finite subcover of
the image gives one of $\overline K$. $\blacksquare$
