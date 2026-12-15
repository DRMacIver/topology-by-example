---
name: '$C$-spaces have open path components'
kind: implication
hypotheses: [c-space]
conclusion: open-path-components
status: lean
lean: TopologyByExample.SatM.openPathComponents_of_cSpace
---
## Statement

Every [$C$-space](../properties/c-space.md) has [open path components](../properties/open-path-components.md):
each point has a path connected neighbourhood. In particular this holds for every $B$-space.

## Proof

Write $x \le y$ for $x \in \overline{\{y\}}$. For a point $y$ the principal up-set
$\uparrow y = \{z : y \le z\}$ is the intersection of all open sets containing $y$.

The set $\uparrow y$ is path connected. If $z \in \uparrow y$, then the map $[0,1] \to X$ sending $0$ to $y$ and
every $t > 0$ to $z$ is continuous: an open set containing $y$ contains $z$, so the preimage of an open set is
empty, equal to $(0,1]$, or all of $[0,1]$. This path joins $y$ to $z$ inside $\{y, z\} \subseteq \uparrow y$.

In a $C$-space, each point $x$ has a point $y$ with $x \in \operatorname{int}(\uparrow y)$. So
$\uparrow y$ is a path connected neighbourhood of $x$. Every $B$-space is a $C$-space, since there the sets
$\uparrow y$ are open. $\blacksquare$
