---
name: 'High crossings in the walk graph'
kind: general
concerns:
  properties: [collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.Walks.crossings
---
## Statement

For every square sequence on $\omega_2$ the
[walk graph](moore-graph-walk-isolation.md) has high crossings
above $\aleph_1$.

## Proof

Take $S,T\subseteq\omega_2$ of size greater than $\aleph_1$
and $n\in\mathbb N$. Both sets are unbounded. For each $\eta$
choose $x_\eta\in S$ and $y_\eta\in T$ above $\eta$.
Apply the [long walks lemma](moore-graph-long-walks.md) to
$a_\eta=\{x_\eta,y_\eta\}$. Take two retained indices
$\eta<\eta'$. We have $x_\eta<y_{\eta'}$ and
$$
d(x_\eta,y_{\eta'})\ge\rho(x_\eta,y_{\eta'})>n
$$
by taking the common target $x_\eta$, where the walk from
$x_\eta$ has length zero. $\blacksquare$
