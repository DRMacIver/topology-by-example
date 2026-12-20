---
name: Adjoining isolated points and a unit separates path components
kind: general
concerns: {properties: [path-connected]}
status: lean
lean: TopologyByExample.UnitTips.not_pathConnected
---
## Statement

For every space $C$ and point $p\in C$, the
[space $X(C,p)$](unit-tips-h-space.md) is not
[path connected](../properties/path-connected.md).

## Proof

The image of a path is separable. Each isolated point of $T$ that
lies in the image must belong to every dense subset of the image,
so the image meets $T$ in at most countably many points. Their
indices are bounded in $\omega_1$. Thus $e$ together with a sufficiently
late tail of $T$ is an open neighbourhood of $e$ meeting the image
at most in $e$. Since $\{e\}$ is also closed, no connected path image
can contain both $e$ and $p$. $\blacksquare$
