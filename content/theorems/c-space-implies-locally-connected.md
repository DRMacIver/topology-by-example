---
name: '$C$-spaces are locally connected'
kind: implication
hypotheses: [c-space]
conclusion: locally-connected
status: lean
lean: TopologyByExample.SatF.locallyConnectedSpace_of_cSpace
---
## Statement

Every $C$-space is locally connected. In particular its components are open.

## Proof

Let $X$ be a $C$-space, $x \in X$, and $W$ a neighbourhood of $x$; choose an open $U$ with
$x \in U \subseteq W$. By the definition of a $C$-space there is $y \in U$ with
$x \in \operatorname{int}(\uparrow y)$. Since $U$ is open and $y \in U$, we get $\uparrow y \subseteq U$,
so $\uparrow y$ is a neighbourhood of $x$ contained in $W$.

The set $\uparrow y$ is connected. For $z \in \uparrow y$ we have $y \in \overline{\{z\}}$, so
$\{y, z\}$ lies between $\{z\}$ and its closure and is therefore connected; these connected sets all
contain $y$ and cover $\uparrow y$, so their union is connected.

Hence every neighbourhood of every point contains a connected neighbourhood of that point, which is
local connectedness. $\blacksquare$
