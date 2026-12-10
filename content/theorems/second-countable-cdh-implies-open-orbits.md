---
name: Second-countable countable dense homogeneous spaces have open orbits
kind: implication
hypotheses:
  - second-countable
  - countable-dense-homogeneous
conclusion: open-orbits
status: lean
lean: TopologyByExample.OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
---
## Statement

Every [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space has [open homeomorphism orbits](../properties/open-orbits.md).

## Proof

Fix $x \in X$ and let $O = \{h(x) : h \in \operatorname{Homeo}(X)\}$ be its orbit. Suppose for contradiction that $O$ has empty interior; then $X \setminus O$ is dense in $X$. Since $X$ is second-countable, $X \setminus O$ is hereditarily separable and therefore contains a countable subset $D \subseteq X \setminus O$ that is dense in $X$. Both $D$ and $D \cup \{x\}$ are countable dense subsets of $X$, so countable dense homogeneity yields an autohomeomorphism $h$ of $X$ with $h(D \cup \{x\}) = D$. Then $h(x) \in D \subseteq X \setminus O$, contradicting $h(x) \in O$. Hence $O$ has nonempty interior, and translating an interior neighbourhood of a point of $O$ by autohomeomorphisms shows that $O$ is open. $\blacksquare$
