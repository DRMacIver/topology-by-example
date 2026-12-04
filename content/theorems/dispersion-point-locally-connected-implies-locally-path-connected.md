---
name: Locally connected spaces with a dispersion point are locally path connected
kind: implication
hypotheses: [has-dispersion-point, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_hasDispersionPoint_locallyConnected
---
## Statement

Every [locally connected](../properties/locally-connected.md) space that
[has a dispersion point](../properties/has-dispersion-point.md) is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be a locally connected space with a dispersion point $p \in X$. As shown in the proof that
$X$ is [path connected](dispersion-point-locally-connected-implies-path-connected.md), every
$z \in X$ satisfies either $p \in \overline{\{z\}}$ or $z \in \overline{\{p\}}$, and whenever
$a, b \in U$ satisfy $b \in \overline{\{a\}}$, the two-point map $t \mapsto a$ ($t < 1$),
$1 \mapsto b$ is a continuous path from $a$ to $b$ lying inside $U$.

Let $U \subseteq X$ be open and let $x \in U$. Since $X$ is locally connected, the connected
component $C$ of $x$ in $U$ is open in $X$. We show that the path component of $x$ in $U$ equals
$C$. Every point joined to $x$ by a path in $U$ lies in $C$. Conversely, let $y \in C$. If
$p \in C$, then every $z \in C$ is joined to $p$ by a two-point path inside $C \subseteq U$, so
$x$ and $y$ are joined by a path in $U$. If $p \notin C$, then $C \subseteq X \setminus \{p\}$ is
connected in the totally disconnected set $X \setminus \{p\}$, so $C = \{x\}$ and $y = x$, which
is trivially joined to $x$ in $U$. Thus every path component of an open set is open, so $X$ is
locally path connected. $\blacksquare$
