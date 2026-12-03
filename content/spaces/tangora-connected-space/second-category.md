---
value: false
status: lean
lean: TopologyByExample.Tangora.not_secondCategory
---
## Proof

In Tangora's topology, the set $C$ of irrationals is [closed](closed-discrete-continuum.md) and its complement $\mathbb{Q}$ is [dense](separable.md), so $C$ has empty interior and is nowhere dense. Each rational singleton $\{q\}$ ($q \in \mathbb{Q}$) is closed (because Tangora's topology refines the Euclidean topology) and has empty interior (since every basic Tangora neighbourhood of $q$ contains infinitely many points of $A$ or $B$), so $\{q\}$ is also nowhere dense. Since $\mathbb{R} = C \cup \bigcup_{q \in \mathbb{Q}} \{q\}$ is a countable union of nowhere dense sets, the space is meagre and therefore not of second category. $\blacksquare$
