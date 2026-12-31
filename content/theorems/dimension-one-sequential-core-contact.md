---
name: 'Simultaneous limits along specialisations in dimension at most one'
kind: general
concerns:
  properties: [dim-at-most-one, compact]
status: lean
lean: TopologyByExample.TailDimension.contact_sequence
---
## Statement

Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md)
and every point closure $P(x)=\overline{\{x\}}$ is compact.
Let $(D_i)$ be a decreasing family of closed sets with empty intersection,
indexed by a partially ordered set with least upper bounds for all
finite subsets, including the empty one. Put
$$
C=\bigcap_i\bigcap_{V\text{ open},\ D_i\subseteq V}\overline V.
$$
If $a_n\in C$ tends to $x$, $b_n\in P(a_n)$ and $y$ is a cluster
point of $(b_n)$, then $P(x)$ meets $P(y)$.

## Proof

Otherwise choose $i$ with $D_i$ missing the compact set
$P(x)\cup P(y)$. By the [three-set argument](dimension-one-bounded-core.md)
there are open sets $U,V,W$ containing $P(x),P(y),D_i$ respectively
with $U\cap V\cap W=\varnothing$.

Choose $n$ with $a_n\in U$ and $b_n\in V$. Since $b_n\in P(a_n)$,
also $a_n\in V$. But $a_n\in C\subseteq\overline W$, so the
open set $U\cap V$ meets $W$, a contradiction. $\blacksquare$
