---
name: Finite deletions from semi-Hausdorff anti-Urysohn spaces
kind: general
status: lean
lean: TopologyByExample.AntiUrysohnSpace.preconnected_compl_finite
concerns:
  properties: [anti-urysohn, semi-hausdorff, connected]
---
## Statement

If $X$ is [semi-Hausdorff](../properties/semi-hausdorff.md) and
[anti-Urysohn](../properties/anti-urysohn.md), then $X\setminus F$ is
[connected](../properties/connected.md) for every finite $F\subseteq X$.

## Proof

The space is [T₁](semi-hausdorff-implies-t1.md), so $X\setminus F$
is open. Each nonempty open $U\subseteq X\setminus F$ contains a
nonempty open set whose closure misses $F$. Indeed, take $p\in F$
and $x\in U$. There is a regular open neighbourhood $R$ of $p$
missing $x$. If $U\subseteq\overline R$, then
$x\in\operatorname{int}\overline R=R$, a contradiction. Replace $U$
by the nonempty open set $U\setminus\overline R$, whose closure misses
$p$. Repeat for the remaining points of $F$.

If $X\setminus F$ had a separation, shrink both sides in this way.
Each of the resulting closures misses $F$ and stays in its own side
of the separation, since the other side is open. This contradicts
the anti-Urysohn property. $\blacksquare$
