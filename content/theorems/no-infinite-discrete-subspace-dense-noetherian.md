---
name: Dense Noetherian subspaces when discrete subspaces are finite
kind: general
concerns:
  properties: [no-infinite-discrete-subspace, noetherian]
status: lean
lean: TopologyByExample.Alpha.Joint.noetherian_part
---
## Statement

Suppose $X$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md).
Every $S\subseteq X$ has a [Noetherian](../properties/noetherian.md)
subspace $D\subseteq S$ such that
$$
  S\subseteq\bigcup_{y\in D}\overline{\{y\}}.
$$
In particular $D$ is dense in $S$.

## Proof

Well-order $S$. Keep a point $y$ in $D$ if no earlier point has
$y$ in its singleton closure. For each $x\in S$, take the first
$y\in S$ with $x\in\overline{\{y\}}$. Then $y$ was kept, since
$y\in\overline{\{z\}}$ would imply
$x\in\overline{\{z\}}$.

By [heredity](no-infinite-discrete-subspace-hereditary.md), $D$ has
no infinite discrete subspace. If $D$ were not Noetherian, the
[specialisation chain argument](no-infinite-discrete-subspace-t-half-imply-noetherian.md)
would give distinct $y_n\in D$ with
$y_{n+1}\in\overline{\{y_n\}}$ for every $n$.
Thus $y_{n+1}$ precedes $y_n$ for every $n$, contradicting the
well-order. $\blacksquare$
