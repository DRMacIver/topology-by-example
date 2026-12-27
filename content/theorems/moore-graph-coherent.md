---
name: 'High crossings from coherent functions'
kind: general
concerns:
  properties: [collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.Coherent.crossings
---
## Statement

Choose [coherent finite-to-one maps](coherent-finite-to-one-functions.md)
$c_\beta:\beta\to\mathbb N$ for $\beta<\omega_1$.
The *coherent graph* on $\omega_1$ has just one edge for each
$\alpha<\beta$, from $\alpha$ to $\beta$ at level
$c_\beta(\alpha)$ at both ends. This
[graph](../families/moore-graphs/index.md) has high crossings
above $\aleph_0$.

## Proof

Given uncountable $S,T\subseteq\omega_1$, take
$\beta\in T$ above a countably infinite subset of $S$,
as in the [injection construction](moore-graph-injections.md).
Only finitely many members of that subset can have level below
any given threshold, since $c_\beta$ is finite-to-one. $\blacksquare$
