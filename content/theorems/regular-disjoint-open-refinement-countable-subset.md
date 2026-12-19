---
name: Disjoint open refinements over a countable subset of a regular space
kind: general
concerns:
  properties: [regular, countable, dim-at-most-one]
status: lean
lean: TopologyByExample.disjoint_open_refinement_of_countable
---
## Statement

Let $X$ be [regular](../properties/regular.md) and let finitely
many open sets $U_i$ cover a countable subset $L\subseteq X$.
There are pairwise disjoint open sets $V_i\subseteq U_i$ covering
$L$.

## Proof

If $L$ is empty take all $V_i$ empty. Otherwise list its points,
repeating entries if $L$ is finite. Start with empty open pieces, one for each index.
After each finite stage require pairwise disjoint closures, each
contained in the corresponding $U_i$. If the next point is already
in one closure, choose that index. Otherwise choose any $i$ with
the point in $U_i$. Remove from $U_i$ all other closures. The
result is an open neighbourhood of the point. By regularity,
choose an open neighbourhood whose closure lies inside it.
Adjoin this neighbourhood to the chosen piece. The requirements
on closures persist. Taking unions over stages gives the desired
sets, since an intersection between two final pieces would have
occurred at a finite stage. $\blacksquare$
