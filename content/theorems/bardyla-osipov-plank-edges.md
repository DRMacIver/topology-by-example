---
name: A common eventual value on the two edges of a deleted plank
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.plank_eventually_eq_of_pseudocharacter
concerns:
  properties: [t1]
references:
  - {source: bardyla-osipov-2020, locator: "Lemma 3", note: "The ordinal case, with constancy on a whole deleted rectangle."}
---
## Statement

Let $\kappa$ be an infinite cardinal. Let $M,N$ be complete linear orders with the [order topology](../glossary/order-topology.md), each with at least two elements. Suppose their greatest elements $t,u$ have no immediate predecessors. Write $M'=M\setminus\{t\}$ and $N'=N\setminus\{u\}$. Assume the following bounds.

- Every subset of $M'$ of size at most $\kappa^+$ has supremum below $t$.
- Every subset of $N'$ of size at most $\kappa$ has supremum below $u$.
- For every family $(v_x)_{x\in M'}$ of points of $N'$ we have $\sup_{x\in M'}v_x<u$.

Let $R$ be [T₁](../properties/t1.md) with [pseudocharacter at most $\kappa$](bardyla-osipov-eventual.md). For every continuous map $g:(M\times N)\setminus\{(t,u)\}\to R$ there are $r\in R$, $s<t$ and $v<u$ such that
$$
 g(x,u)=r\quad(s\le x<t),\qquad g(t,y)=r\quad(v\le y<u).
$$

## Proof

We first find the eventual value on the top edge and then use vertical lines to carry it to the right edge.

*Top edge.* By [eventual constancy below $t$](bardyla-osipov-eventual.md), the continuous map $x\mapsto g(x,u)$ on $M'$ has a constant value $r$ for $s\le x<t$, for some $s<t$.

*Vertical lines.* Fix any $x\in M'$. Write $\{g(x,u)\}$ as the intersection of at most $\kappa$ open sets. For each of these sets, continuity at $(x,u)$ gives a threshold below $u$ such that $g(x,y)$ belongs to that set for all $y$ at or above the threshold. Indeed, the vertical inverse image contains a final open ray, and there is a point of $N'$ in that ray since $u$ has no immediate predecessor. Taking the supremum of these thresholds gives $v_x<u$ with $g(x,y)=g(x,u)$ whenever $v_x\le y\le u$.

*Right edge.* By the last bound in the statement, $v=\sup_{x\in M'}v_x<u$. Fix $v\le y<u$. For $s\le x<t$ we have $g(x,y)=g(x,u)=r$. Since $t$ has no immediate predecessor, the point $(t,y)$ lies in the closure of this part of the horizontal line. The fibre of $r$ is closed because $R$ is T₁, so $g(t,y)=r$. $\blacksquare$
