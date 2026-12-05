---
value: true
status: lean
lean: TopologyByExample.SwinglePowerGlobal.biconnectedSpace
---
## Proof

The seed space $W$ is widely connected: it is connected and every connected subset with at least two points is dense. Indeed it meets every closed connected planar set whose trace separates $K$, which gives connectedness by the [planar separation argument](../miller-biconnected-set/biconnected.md). If a connected subset of $W$ were not dense in $K$, its closure in $K$ would be a proper subcontinuum and hence would lie in one composant. Each composant meets $W$ in at most countably many points, and a countable metric space has no connected subset with two points: the distance from either point omits some value strictly between zero and their distance.

The puncture $W\setminus\{p\}$ is connected. Indeed, a separation would give two closed proper subsets covering $W$ after adding $p$ to both sides. Each would be connected, since a relatively clopen piece missing their sole intersection point would be clopen in $W$. Each would also have two points, contradicting wide connectedness. Thus the homeomorphic graph $G$ is connected, as is its closure $Y$ in the original topology. Every connected subset of $Y$ with at least two points projects onto a connected subset of $W$ with at least two points, because each projection fibre is totally disconnected. Its projection is therefore dense in $W$. The projection is a homeomorphism on the open graph, so the subset is dense in $G$ and hence in $Y$.

For each refined basic neighbourhood $O\cap H$, its refined closure contains the original closure of $O$. Indeed, another basic neighbourhood $V\cap L$ at a point of that closure meets $O\cap H$, since $V\cap O$ is nonempty open and $L\cap H$ is originally dense. Consequently a refined clopen set is originally open: at each of its points it contains the entire original open support of a basic neighbourhood. The same holds for its complement. Thus the refined topology is connected.

Now let $A$ be a connected subset of the refined space with at least two points. It is originally connected, hence originally dense. If $A\notin\mathcal F$, adjoining $A$ to the filter would violate density, so there are $H\in\mathcal F$ and a nonempty originally open $O$ with $A\cap H\cap O=\emptyset$. Choose $a\in A\cap O\cap G$. The refined open set $O\cap G\cap(H\cup\{a\})$ meets $A$ only at $a$. This contradicts connectedness, since singletons are closed. Thus $A\in\mathcal F$. In particular two such sets meet and cannot form a partition. Moreover $A$ is dense in the refinement: any basic neighbourhood $V\cap L$ meets $A$ because $A\cap L$ is originally dense. $\blacksquare$
