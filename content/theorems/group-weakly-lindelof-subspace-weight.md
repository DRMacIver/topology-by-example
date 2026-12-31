---
name: 'Weakly Lindelöf subspaces of a group have weight at most its character'
kind: general
concerns:
  properties: [weakly-lindelof, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.weight_le_character
---
## Statement

Suppose the topology of a [weakly Lindelöf](../properties/weakly-lindelof.md)
space $X$ is induced by a map $f:X\to G$ into a
[topological group](../properties/admits-topological-group-structure.md).
Then $w(X)\le\chi(G)$, with weight and character taken to be at least
$\aleph_0$. In particular this holds for every weakly Lindelöf subspace
of $G$.

## Proof

Take an open base $\mathcal B$ at the identity of size at most $\chi(G)$.
For each $B\in\mathcal B$, choose
[countably many translates](group-countable-translates.md) of $B$ covering
$f(X)$. Their inverse images, over all $B$, form an open family of size
at most $\chi(G)$.

Given $x\in f^{-1}(O)$ for $O$ open, take a symmetric identity
neighbourhood $V$ with $f(x)VV\subseteq O$ and choose $B\subseteq V$ from
$\mathcal B$. A chosen translate $gB$ containing $f(x)$ satisfies
$gB\subseteq f(x)B^{-1}B\subseteq O$. The inverse images therefore form
a base. $\blacksquare$
