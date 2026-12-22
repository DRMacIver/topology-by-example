---
name: Different neighbourhood traces in a discrete join
kind: general
concerns:
  properties: [discrete]
status: lean
lean: TopologyByExample.Watson.trace_ne
---
## Statement

Let $\sigma,\tau$ be topologies on $X$ generating the discrete
topology together. Let $f:\mathbb N\to X$ have range $D$ and
suppose $x\notin D$ lies in the $\sigma$-closure of $D$.
The collections of inverse images under $f$ of neighbourhoods of
$x$ in the two topologies are different.

## Proof

Take [neighbourhoods intersecting in a singleton](discrete-join-neighbourhoods.md)
$U\in\mathcal N_\sigma(x)$ and $V\in\mathcal N_\tau(x)$. If the
collections agreed, a $\sigma$-neighbourhood $W$ of $x$ would have
the same trace on $D$ as $V$. Then $U\cap W$ would meet $D$,
contrary to $U\cap V=\{x\}$. $\blacksquare$
