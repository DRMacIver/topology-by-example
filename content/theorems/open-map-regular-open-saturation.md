---
name: 'Regular open sets are saturated for continuous open maps with at most one point in each fibre over a dense set'
kind: general
concerns:
  properties: [semiregular, semi-hausdorff]
status: lean
lean: TopologyByExample.BoundaryGerms.saturated
---
## Statement

Let $f:X\to Y$ be continuous and open, and let $A\subseteq Y$ be a dense set
with $|f^{-1}(y)|\le 1$ for every $y\in A$. Then every
[regular open](../glossary/regular-open-set.md) set $U$ in $X$ is saturated,
that is, $f^{-1}(f[U])=U$.

## Proof

Put $V=f^{-1}(f[U])$. This is open by continuity and openness,
and $f^{-1}(A)$ is dense because $f$ is open. Each point of
$V\cap f^{-1}(A)$ lies in $U$ by the bound on the fibres.
Thus $V\subseteq\overline U$ and, since $V$ is open,
$V\subseteq\operatorname{int}\overline U=U$. The reverse
inclusion holds for every $U$. $\blacksquare$
