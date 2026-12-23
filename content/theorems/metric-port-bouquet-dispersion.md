---
name: Countable dispersion sets in metric port bouquets
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.CHBouquet.hasCountableDispersionSet
concerns:
  spaces: [metric-port-bouquet-balogh, metric-port-bouquet-balogh-cube, metric-port-bouquet-ordinal]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Let $M$ be the [complete metric dispersion-free biconnected space](../spaces/complete-metric-biconnected-space/index.md), let $P$ be the countably infinite closed discrete core of the metric amalgam $M$, whose points are called *ports*, and fix $p\in P$. For a space $D$ let $X$ be the *metric port bouquet* over $D$: start with $Z=D\sqcup(P\setminus\{p\})$, where the second summand is discrete, and attach to $Z$, for each $d\in D$, a copy $M_d$ of $M$, identifying its port $p$ with $d$ and each other port with its namesake in $Z$. A subset of $X$ is open if its inverse images in $Z$ and in all the copies $M_d$ are open. The [bouquet over the countable ordinals](../spaces/metric-port-bouquet-ordinal/index.md) is an example.

If $D$ is [totally disconnected](../properties/totally-disconnected.md), then $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The set $Q=P\setminus\{p\}$ of shared ports is countable. We show that $X\setminus Q$ is totally disconnected.

*The space $M\setminus Q$ is totally disconnected.* The space $M$ is the union of the pieces $Y_i$ of the amalgam. They are totally disconnected, any two of them meet exactly in $P$, and the sets $Y_i\setminus P$ [are open in $M$](../spaces/complete-metric-biconnected-space/separable.md). So each $Y_i$ is closed, as the complement of the union of the other sets $Y_j\setminus P$. Let $r_i:M\setminus Q\to Y_i$ be the identity on $Y_i\setminus Q$ and constant with value $p$ elsewhere. The sets $Y_i\setminus Q$ and $(M\setminus Q)\setminus(Y_i\setminus P)$ are closed in $M\setminus Q$, cover it and meet only in $p$. So $r_i$ is continuous. Let $C\subseteq M\setminus Q$ be connected with distinct points $a$ and $b$, where $a\ne p$, and let $a\in Y_i$. The connected set $r_i(C)$ has only one point, so $r_i(b)=r_i(a)=a\ne p$. Hence $b\in Y_i$ and $b=r_i(b)=a$, a contradiction.

*The space $X\setminus Q$ is totally disconnected.* Let $\pi:X\to M$ be the identity on each copy $M_d$ and on $Q$, and map $D$ to $p$. This map is well defined, and it is continuous by the definition of the topology of $X$. Let $C\subseteq X\setminus Q$ be connected. Then $\pi(C)$ is a connected subset of $M\setminus Q$, so $C$ lies in a fibre $\pi^{-1}(m)$ with $m\notin Q$. If $m=p$, the fibre is $D$. The inclusion of $Z$ in $X$ is continuous. Conversely, if $V$ is open in $D$, then $V\cup(X\setminus Z)$ is open in $X$, because its inverse image in $Z$ is $V$ and its inverse image in each $M_d$ is the complement of a set of ports, which is closed in $M$. So $D$ carries its given topology, and the fibre is totally disconnected. If $m\notin P$, the fibre has one point in each copy $M_d$, and the sets $M_d\setminus P$ are disjoint and open in $X$, so the fibre is discrete. In both cases $C$ has at most one point. $\blacksquare$
