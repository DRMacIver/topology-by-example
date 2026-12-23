---
property: semiregular
when: [separative]
value: true
status: lean
lean: TopologyByExample.HiddenValues.Swap.semiregularSpace
lean_proof: "TopologyByExample.HiddenValues.Swap.semiregularSpace h_separative"
---
By the [third property](../index.md) the labels have dense layers. Since $X$ is regular and $P$ is separative, [the layered topology is semiregular](../../../theorems/layered-topology-semiregular.md). In the rest of the proof closures and interiors of subsets of $X$ refer to the layered topology.

Let $G^*$ be a basic neighbourhood of the orbit of a point $z$. We show that there is a set $H$ with $z,\sigma(z)\in H$, open in the layered topology, such that the interior of $\overline H$ is contained in $G$. If $\sigma(z)=z$, this follows from semiregularity. Otherwise the regular Hausdorff space $X$ contains open sets around $z$ and $\sigma(z)$ with disjoint closures. So there are open sets $V\ni z$ and $W\ni\sigma(z)$ in the layered topology, contained in $G$, with disjoint closures and equal to the interiors of their closures. The interior of $\overline V\cup\overline W$ is $V\cup W$, and we take $H=V\cup W$.

It is enough to show that the interior of the closure of $H^*$ is contained in $G^*$. Let $S$ be an open set in the layered topology such that $S^*$ is contained in the closure of $H^*$. If the open set $S\setminus\overline H$ were nonempty, it would contain an orbit. This orbit would belong to the closure of $H^*$, but $(S\setminus\overline H)^*$ is a neighbourhood of it that is disjoint from $H^*$. So $S\subseteq\overline H$. Then $S$ is contained in the interior of $\overline H$ and hence in $G$, so $S^*\subseteq G^*$. $\blacksquare$
