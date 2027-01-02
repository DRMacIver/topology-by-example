---
property: compact-open-homeo-group
value: true
when: [test-set]
status: lean
lean: TopologyByExample.PeriodicMotion.Space.compactOpenHomeoGroup
---
We show that the [compact-open topology](../../../glossary/compact-open-topology.md) on the group of
homeomorphisms of $X$ is discrete. The group operations are then continuous.

Let $C=\{p\}\cup S$ and $O=\{x:c_2(x)\ne 2\}$. By property 3 of
[the topologies](../results/topologies.md) the set $C$ is compact and $O$ is open. By the
[choice of the colouring](../results/colouring.md) we have $C\subseteq O$, and for each motion
$g\ne 1$ there is $x\in S$ with $gx\notin O$. Since every homeomorphism is given by a
[motion](../results/homeomorphisms.md), the identity is the only homeomorphism that maps $C$ into $O$.

Let $h$ be a homeomorphism. The homeomorphisms $f$ with $f(C)\subseteq h(O)$ form an open set in the
compact-open topology. It contains $h$. If $f$ is a member, then $h^{-1}f$ maps $C$ into $O$, so $f=h$.
Hence $\{h\}$ is open. $\blacksquare$
