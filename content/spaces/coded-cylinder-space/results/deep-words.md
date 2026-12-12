---
name: Neighbourhoods along a path
status: lean
lean: TopologyByExample.CodedCylinderSpace.deep_in_nhds
order: 1
---
## Statement

For $p \in S_s$, every neighbourhood of $s$ contains all sufficiently
long words $t$ supported at $p$ with $h(t)\le h(s)$.

## Proof

Fix $s$ and $p\in S_s$. Every neighbourhood of $s$ contains all
sufficiently long words $t$ with $p\in S_t$ and $h(t)\le h(s)$.
Indeed, take a basic neighbourhood $B(U,a,F)$ inside it. Then
$p\in U$, and once $|t|$ is large enough, $t$ avoids $F$ and
the cylinder $[t]$ lies in $U$ since $t$ is an initial word of $p$.

There are [arbitrarily long such words](../core-compact.md) of height
in $(h(s)-1,h(s))$, so $s$ is not isolated. $\blacksquare$
