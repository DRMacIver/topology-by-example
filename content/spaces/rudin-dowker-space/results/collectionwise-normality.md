---
name: Disjoint neighbourhoods for every discrete family
status: lean
lean: TopologyByExample.RudinDowker.collectionwise_normal
references:
- source: rudin-1971-dowker
  locator: §III, Lemmas 4–6 and final refinement, pp. 181–184
---
## Statement

Let $(H_i)_{i\in I}$ be a discrete family of subsets of Rudin’s space: every point has an open neighbourhood meeting at most one $H_i$. There are pairwise disjoint open sets $U_i$ with $H_i\subseteq U_i$ for every $i$.

## Proof

Call a set *good* if it meets at most one $H_i$. For a nonempty open set $W$, let $t(n)=\sup\{x(n):x\in W\}$. Each $t(n)$ is a limit ordinal.

*Local refinement.* Partition a neighbourhood of $W\cap\bigcup_i H_i$ into disjoint open subsets of $W$ so that every piece which is not good has a strictly smaller coordinate supremum than $W$.

If some $t(n)$ has countable cofinality, choose a countable cofinal sequence below it. No point of $W$ reaches $t(n)$, since its coordinate cofinality is uncountable. The successive coordinate strips determined by that sequence are open and disjoint, cover $W$, and each has a smaller supremum in coordinate $n$.

Suppose every $t(n)$ has uncountable cofinality. There is a function $f<t$ such that points between $f$ and $t$ cannot lie in different family members. To see this first with all coordinate cofinalities bounded by a fixed finite aleph $\kappa$, suppose no such $f$ exists. Recursively choose pairs of points in different members. At coordinates where $\operatorname{cf}(t(n))>\kappa$, make both points exceed all earlier pairs. At the other coordinates, use fixed cofinal sequences and enumerate the finitely many cofinality classes recurrently along a chain of length $\kappa$. The coordinatewise limit equals $t(n)$ at the latter coordinates and the supremum of the chain at the former; all its cofinalities are bounded by one finite aleph. Every neighbourhood contains both points of some pair, contradicting discreteness. Taking coordinatewise suprema of the lower bounds obtained for all finite alephs gives the unrestricted $f<t$.

Partition $W$ according to the truth values of $x(n)\leq f(n)$ at all coordinates. These pieces are open because the coordinate cuts are clopen and the space is a [P-space](../p-space.md). A piece with no upper cut lies in the good cone. Every other piece has its supremum bounded by $f(n)<t(n)$ at one coordinate. This proves the local refinement claim.

*Refinement through $\omega_1$.* At each countable ordinal, intersect all preceding cells containing a given point and then apply the local refinement. The intersection is open by the P-space property. Cells selected by different points are equal or disjoint, and every later cell lies in an earlier cell or misses it.

Fix a point of $\bigcup_i H_i$. For each coordinate, its descending sequence of cell suprema attains a minimum. Countably many stages have a common upper bound below $\omega_1$. Beyond that bound a cell cannot be bad, since the local refinement would strictly lower an already minimal coordinate. Thus every family point eventually belongs to a good cell.

For each $i$, take the union of all good cells meeting $H_i$. It is open and contains $H_i$. Two such cells from different stages are nested or disjoint; if nested, their common earlier good cell forces the family indices to agree. The resulting neighbourhoods are pairwise disjoint. $\blacksquare$
