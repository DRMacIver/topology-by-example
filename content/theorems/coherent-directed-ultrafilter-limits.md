---
name: Directed sets of ultrafilter limits and closed common-upper-bound relations
kind: general
concerns:
  properties: [coherent]
status: lean
lean: TopologyByExample.directedUltrafilterLimits_iff
---
## Statement

In a space $X$ write $\le$ for the
[specialisation preorder](../glossary/specialisation-preorder.md).
For a closed set $C$ put
$$R_C=\{(x,y)\in X^2:\text{some }z\in C\text{ satisfies }x\le z,\ y\le z\}.$$

The following conditions are equivalent.

1. Whenever an [ultrafilter](../glossary/filter-and-ultrafilter.md)
   converges to $x$ and $y$, it also converges to some common upper bound
   of $x$ and $y$.
2. The space is [coherent](../properties/coherent.md) and $R_C$ is
   closed in $X^2$ for every closed $C$.

## Proof

*From limits to closed relations.* Let $K,L$ be compact saturated sets.
An ultrafilter containing $K\cap L$ has limits in $K$ and in $L$.
By the first condition it has a limit above both. This limit belongs
to $K\cap L$ by saturation, proving compactness.

Now take an ultrafilter on $X^2$ containing $R_C$ and converging to
$(x,y)$. On $R_C$ choose a common upper bound in $C$ of each pair.
Extend this choice to a map on $X^2$ by taking the value $x$ outside
$R_C$. The image ultrafilter contains $C$ and converges to both $x$ and $y$,
since open sets are upward closed. A common upper limit lies in $C$ by
closedness. Hence $(x,y)\in R_C$, proving that $R_C$ is closed.

*From closed relations to limits.* Suppose an ultrafilter $\mathcal F$
converges to $x$ and $y$ but has no limit in $H=\uparrow x\cap\uparrow y$.
The principal upper sets are compact saturated, so $H$ is compact.
Each point of $H$ has an open neighbourhood outside $\mathcal F$.
Choose finitely many covering $H$. The complement $C$ of their union
is closed, belongs to $\mathcal F$ and misses $H$. The image of
$\mathcal F$ under the diagonal contains $R_C$ and converges to $(x,y)$.
Closedness would give $(x,y)\in R_C$, a contradiction. $\blacksquare$
