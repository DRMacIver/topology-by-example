---
name: When pinched cylinders have cut points
order: 8
when: [dense]
status: lean
lean: TopologyByExample.PinchedCylinder.hasCutPoint_iff
---
## Statement

Suppose the range of $d$ is dense. Then $P(d)$ has a cut point if and only if $X$ has an isolated point.

## Proof

*An isolated point gives a cut.* Suppose $x$ is isolated in $X$. The ray $\{[x,t]:t<-1\}$ is open in the [unpinched part](open-part.md), which is open in $P(d)$. Adjoining $[x,-1]$ makes the ray [closed](closed-projection.md). Thus deleting $[x,-1]$ separates the ray from the rest of the space. The whole space is [connected](../values/connected.md).

*No isolated points.* Fix $p\in P(d)$ and let $h$ be its height. Let $B$ consist of the first coordinates of the [finitely many representatives](finite-fibres.md) of $p$. Take a natural number $N>h$. For each $n\ge N$ keep the whole line over $d_n$ if $d_n\notin B$, and just the ray above height $h$ otherwise. Each of these sets is connected and avoids $p$. Consecutive sets meet at height $n$, so their union is connected.

The feet of the full lines include the range of $d$ minus $B\cup\{d_0,\ldots,d_{N-1}\}$. Removing a finite set from a dense set leaves it dense here. Indeed, any nonempty open set contains infinitely many points, and removing finitely many of them leaves a nonempty open set. The product of these remaining feet with $\mathbb R$ is therefore dense, so its image is dense in $P(d)$. Thus $P(d)\setminus\{p\}$ contains a dense connected subset and is connected. $\blacksquare$
