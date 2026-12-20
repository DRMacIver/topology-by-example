---
name: Testing sequential continuity with countable closed sets
kind: general
concerns:
  properties: [countable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.seqContinuous_of_countable_closed_preimages
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $f\colon Y\to X$ has closed inverse images of all countable
closed sets. Then $f$ is sequentially continuous, meaning that
$u_n\to u$ implies $f(u_n)\to f(u)$.

## Proof

Suppose $u_n\to u$ but $f(u_n)$ fails to converge to $f(u)$.
Infinitely many images miss some open neighbourhood of $f(u)$.
Take the corresponding subsequence. Its images lie in the closed
complement $F$ of that neighbourhood. Their range $B$ is countable and
cannot be closed, since its inverse image would contain the subsequence
and miss the limit. By sequentiality a sequence $w_n$ in $B$ converges
to some $z\notin B$.

The set $D$ of all $w_n$ together with $z$ is countable and compact,
hence [sequentially compact](compact-countable-implies-sequentially-compact.md)
and [closed](sequential-unique-limits-sequentially-compact-closed.md).
Since $D\subseteq F$, the original subsequence eventually avoids the
closed set $f^{-1}(D)$. Thus all $w_n$ lie among finitely many
earlier values. Finite sets are closed because uniqueness of limits
for constant sequences gives $T_1$. This forces $z\in B$. $\blacksquare$
