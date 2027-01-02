---
name: 'Compact sets are finite in the refinement by countably many free ultrafilters'
kind: general
concerns:
  properties: [compact, finite]
status: lean
lean: TopologyByExample.Spaces.ThinTopology.finite
---
## Statement

Let $F$ be a countable set of free ultrafilters on a space $X$. Every
compact subset of the
[refinement of $X$ by $F$](ultrafilter-refinement-closures.md) is finite.

## Proof

Let $K\subseteq X$ be infinite. We find an infinite $A\subseteq K$
belonging to no member of $F$.

If $F$ is empty take $A=K$. Otherwise list $F$ as $p_0,p_1,\dots$ with
repetitions allowed, and put $K_0=K$. Given an infinite $K_n$, take two
disjoint infinite subsets of it. They cannot both belong to $p_n$. Let
$K_{n+1}$ be one of them not in $p_n$. Then $K_n\setminus K_{n+1}$ is
nonempty, and we choose $a_n$ in it. The points $a_n$ are distinct. Let
$A=\{a_n:n\in\mathbb N\}$. All but finitely many points of $A$ lie in
$K_{n+1}\notin p_n$. Since $p_n$ is free, $A\notin p_n$.

The complement of any subset of $A$ belongs to every member of $F$ and is
therefore open in the refinement. So $A$ is an infinite closed discrete
subset of $K$, and $K$ is not compact. $\blacksquare$
