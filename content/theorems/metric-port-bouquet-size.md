---
name: Cardinality of metric port bouquets
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.CHBouquet.cardinality
concerns:
  spaces: [metric-port-bouquet-balogh, metric-port-bouquet-balogh-cube, metric-port-bouquet-ordinal]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Let $M$ be the [complete metric dispersion-free biconnected space](../spaces/complete-metric-biconnected-space/index.md), let $P$ be the countably infinite closed discrete core of the metric amalgam $M$, whose points are called *ports*, and fix $p\in P$. For a space $D$ let $X$ be the *metric port bouquet* over $D$: start with $Z=D\sqcup(P\setminus\{p\})$, where the second summand is discrete, and attach to $Z$, for each $d\in D$, a copy $M_d$ of $M$, identifying its port $p$ with $d$ and each other port with its namesake in $Z$. A subset of $X$ is open if its inverse images in $Z$ and in all the copies $M_d$ are open. The [bouquet over the countable ordinals](../spaces/metric-port-bouquet-ordinal/index.md) is an example.

If $D$ is nonempty, then $X$ has cardinality $\max\{|D|,\mathfrak c\}$.

## Proof

The space $M$ [has cardinality $\mathfrak c$](../spaces/complete-metric-biconnected-space/cardinality-c.md). The bouquet contains $D$ and, since $D$ is nonempty, a copy of $M$, and it is the union of the $|D|$ copies $M_d$. So it has at least $\max\{|D|,\mathfrak c\}$ and at most $|D|\cdot\mathfrak c=\max\{|D|,\mathfrak c\}$ points. $\blacksquare$
