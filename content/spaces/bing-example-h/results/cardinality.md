---
name: Cardinality of Bing's Example H
status: lean
lean: TopologyByExample.BingExampleH.cardinality
---
## Statement

$|X|=2^{2^{\mathfrak c}}$.

## Proof

Put $\kappa = |Q| = 2^{\mathfrak{c}}$. The underlying set $X = \mathbb{N}^Q$ has cardinality $\aleph_0^{\kappa}$. Since $2 \le \aleph_0 \le \mathfrak{c} = 2^{\aleph_0}$ and $\aleph_0 \kappa = \kappa$, we have
$$2^{\kappa} \le \aleph_0^{\kappa} \le (2^{\aleph_0})^{\kappa} = 2^{\aleph_0 \kappa} = 2^{\kappa},$$
so $|X| = 2^{\kappa} = 2^{2^{\mathfrak{c}}}$. $\blacksquare$
