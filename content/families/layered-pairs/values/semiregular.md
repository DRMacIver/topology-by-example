---
property: semiregular
when: [separative]
value: true
status: lean
lean: TopologyByExample.LayeredPairing.semiregularSpace
lean_proof: "TopologyByExample.LayeredPairing.semiregularSpace R h_separative"
---
By the second property of a layered pairing the function $\ell$ has [dense layers](../../../glossary/layered-topology.md). Since $X$ is regular and $P$ is separative, [the layered topology is semiregular](../../../theorems/layered-topology-semiregular.md). In the rest of the proof closures and interiors of subsets of $X$ refer to the layered topology.

Let $G^*$ be a basic neighbourhood of the orbit of a point $a$. We show that there is a set $O$ with $a,\sigma(a)\in O$, open in the layered topology, such that the interior of $\overline O$ is contained in $G$. If $\sigma(a)=a$, this follows from semiregularity. Otherwise the regular Hausdorff space $X$ contains open sets around $a$ and $\sigma(a)$ with disjoint closures. So there are open sets $V\ni a$ and $W\ni\sigma(a)$ in the layered topology, contained in $G$, with disjoint closures and equal to the interiors of their closures. The interior of $\overline V\cup\overline W$ is $V\cup W$, and we take $O=V\cup W$.

It is enough to show that the interior of the closure of $O^*$ is contained in $G^*$. Let $T$ be an open set in the layered topology such that $T^*$ is contained in the closure of $O^*$. If the open set $T\setminus\overline O$ were nonempty, it would contain an orbit. This orbit would belong to the closure of $O^*$, but $(T\setminus\overline O)^*$ is a neighbourhood of it that is disjoint from $O^*$. So $T\subseteq\overline O$. Then $T$ is contained in the interior of $\overline O$ and hence in $G$, so $T^*\subseteq G^*$. $\blacksquare$
