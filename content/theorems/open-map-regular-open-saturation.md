---
name: 'Regular open sets are saturated for open maps with small fibres on a dense set'
kind: general
concerns:
  properties: [semiregular, semi-hausdorff]
status: lean
lean: TopologyByExample.BoundaryGerms.saturated
---
## Statement

Suppose $f:X\to Y$ is continuous and open, and some dense
$A\subseteq Y$ has $|f^{-1}(y)|\le 1$ for every $y\in A$.
Every [regular open](../properties/semiregular.md) set $U$
in $X$ is saturated, meaning $f^{-1}(f[U])=U$.

## Proof

Put $V=f^{-1}(f[U])$. This is open by continuity and openness,
and $f^{-1}(A)$ is dense because $f$ is open. Each point of
$V\cap f^{-1}(A)$ lies in $U$ by the bound on the fibres.
Thus $V\subseteq\overline U$ and, since $V$ is open,
$V\subseteq\operatorname{int}\overline U=U$. The reverse
inclusion holds for every $U$. $\blacksquare$
