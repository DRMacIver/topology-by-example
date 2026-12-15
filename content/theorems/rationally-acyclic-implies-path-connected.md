---
name: Rationally acyclic spaces are path connected
kind: implication
hypotheses:
- rationally-acyclic
conclusion: path-connected
status: lean
lean: TopologyByExample.SatH.pathPreconnected_of_rationallyAcyclic
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md) space is
[path connected](../properties/path-connected.md).

## Proof

Rational acyclicity says that the reduced rational homology vanishes in every degree. In degree
zero, $H_0(X;\mathbb{Q})$ is the rational vector space with one basis vector for each path component of $X$,
so vanishing of $\tilde H_0(X;\mathbb{Q})$ says that $X$ is nonempty and has exactly one path
component. Thus any two points of $X$ are joined by a path. $\blacksquare$
