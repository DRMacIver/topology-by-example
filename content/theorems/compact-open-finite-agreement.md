---
name: 'Agreement on compact sets gives a clopen neighbourhood base for maps to a finite discrete space'
kind: general
concerns:
  properties: [finite, discrete, zero-dimensional]
status: lean
lean: TopologyByExample.Alpha.CompactDual.agreement_base
---
## Statement

Let $X$ be a space and $F$ a finite discrete space.
The space $C_k(X,F)$ of continuous maps with the
[compact-open topology](../glossary/compact-open-topology.md)
is [zero-dimensional](../properties/zero-dimensional.md).
At $f$ a clopen neighbourhood base consists of the sets
$$
N(f,K)=\{g\in C_k(X,F):g|_K=f|_K\},
$$
where $K$ ranges over the compact subsets of $X$.

## Proof

For each $b\in F$, the set $K\cap f^{-1}\{b\}$ is compact. Requiring
$g$ to send it into $\{b\}$ gives a compact-open condition.
Their finite intersection is $N(f,K)$, so it is open. It is closed
because each point evaluation is continuous and the target is Hausdorff.

For a finite intersection of subbasic neighbourhoods of $f$, take $K$
to be the union of the compact sets they use. Every map agreeing
with $f$ on $K$ belongs to the intersection. $\blacksquare$
