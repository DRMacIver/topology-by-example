---
name: Local connectedness and nested subcontinua
kind: general
status: lean
lean: TopologyByExample.HasNestedSubcontinua.subsingleton_of_locallyConnected
concerns:
  properties: [locally-connected, compact, connected, t2]
---
## Statement

Let $X$ be a compact [connected](../properties/connected.md)
[Hausdorff](../properties/t2.md) space in which any two intersecting compact
connected subsets are nested (one is contained in the other). If $X$ is
[locally connected](../properties/locally-connected.md), then $X$ has at most
one point.

## Proof

Suppose for contradiction that $x, y \in X$ are distinct. Because $X$ is
compact Hausdorff (hence regular) and locally connected, there is a connected
open neighbourhood $V$ of $x$ whose closure $C = \overline{V}$ misses $y$. The
set $C$ is compact (closed in $X$), connected (closure of $V$), nonempty
($x \in C$), and proper ($y \notin C$). Since $X$ is connected, $C$ cannot be
clopen, so its boundary $\partial C$ is nonempty; choose $z \in \partial C$.
Since $x \in V \subseteq \operatorname{int}(C)$, we have $z \ne x$.

Again by regularity and local connectedness, choose a connected open
neighbourhood $W$ of $z$ whose closure $D = \overline{W}$ misses $x$. Then $C$
and $D$ are compact connected subsets meeting at $z$. We cannot have
$C \subseteq D$, since $x \in C \setminus D$; and we cannot have
$D \subseteq C$, since then $W \subseteq D \subseteq C$, contradicting
$z \in \partial C$. This contradicts nesting. $\blacksquare$
