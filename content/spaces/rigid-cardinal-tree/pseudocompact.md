---
value: false
status: lean
lean: TopologyByExample.Spaces.RigidTree.not_pseudocompactSpace
---
Fix distinct letters $i_0, i_1, \dots$ and let $f$ take the value $n$ on every word extending the child $i_n$ of the root, and $0$ on all other words. Each set of words extending $i_n$ is the clopen set $B(i_n, \emptyset)$, so $f$ is continuous at every point other than the root. At the root, $f$ vanishes on $B(\text{root}, \{i_0, i_1, \dots\})$, a neighbourhood since a countable set has fewer than $\kappa(\text{root})$ elements. So $f$ is continuous and unbounded. $\blacksquare$
