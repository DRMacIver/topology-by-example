---
name: Countably tight $C$-spaces are first countable
kind: implication
hypotheses: [countable-tightness, c-space]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_cSpace_countablyTight
---
## Statement

Every [$C$-space](../properties/c-space.md) of
[countable tightness](../properties/countable-tightness.md) is
[first countable](../properties/first-countable.md).

## Proof

Fix $x$ and put $A=\{y:x\in\operatorname{int}(\uparrow y)\}$, where
$\uparrow y$ is the intersection of the open neighbourhoods of $y$.
The $C$-space condition says that every open neighbourhood of $x$ meets
$A$. Choose a countable $B\subseteq A$ with $x\in\overline B$.

The sets $\operatorname{int}(\uparrow y)$ for $y\in B$ form a countable
neighbourhood base at $x$. Indeed, any open neighbourhood $U$ of $x$
contains a point $y\in B$ and hence all of $\uparrow y$. $\blacksquare$
