---
name: Computing rational homology of a cubical quotient from one character
kind: general
concerns:
  properties: [cw-complex, rationally-acyclic]
status: lean
lean: TopologyByExample.CubeManifold.base_homology
---
## Statement

Let $\Gamma$ be a finite graph and $G$ a sign group satisfying
the [clique condition](cubical-graph-cw.md). In $Z_\Gamma/G$ let
$\chi_S(g)=\prod_{v\in S}g_v$ for each vertex subset $S$.
Fix $n\geq0$. Suppose $\chi_S$ is trivial on $G$ and every
other $\chi_T$ trivial on $G$ has
[sign eigenspace](cubical-graph-character-deletion.md) $H_n^T=0$.
Then
$$
H_n(Z_\Gamma/G;\mathbb Q)\cong H_n^S.
$$

## Proof

The projection $p$ is a finite covering. Summing all lifts of
each singular simplex gives a transfer $\tau$, satisfying
$p_*\tau=|G|\,\mathrm{id}$ and $\tau p_*=\sum_{g\in G}g_*$.
Since $|G|$ is invertible over $\mathbb Q$, projection identifies
the invariant subspace of $H_n(Z_\Gamma;\mathbb Q)$ with the
homology of the quotient.

Coordinate reflections are commuting involutions, so they admit
a simultaneous eigenspace decomposition. On $H_n^T$ the element
$g$ acts by $\chi_T(g)$. Thus the invariant subspace is the sum
of the eigenspaces for characters trivial on $G$, which by
hypothesis reduces to $H_n^S$. $\blacksquare$
