---
name: A compact preimage of Cantor space in a non-scattered Čech-complete space
kind: general
concerns: {properties: [cech-complete, scattered, compact, contains-cantor-set]}
status: lean
lean: TopologyByExample.CechCompleteSpace.exists_compact_surjection
---
## Statement

If a [Čech-complete](../properties/cech-complete.md) space $X$ is
[not scattered](../properties/scattered.md), some compact subspace
of $X$ maps continuously onto Cantor space $2^{\mathbb N}$.

## Proof

Write $X=\bigcap_{n\ge 0}W_n$ with $W_n$ open in a compact Hausdorff
space $Y$. Choose a nonempty subset $A$ of $X$ without isolated points.

Index open subsets of $Y$ by finite binary strings, starting with
$U_\varnothing=Y$. Given $U_s$ meeting $A$, where $s$ has length $n$,
pick two distinct points of $A\cap U_s$. By regularity and Hausdorffness
they have open neighbourhoods $U_{s0}$ and $U_{s1}$ with disjoint
closures contained in $U_s\cap W_n$.

In $2^{\mathbb N}\times Y$ consider the set
$$
F=\{(b,y):y\in\overline{U_{b\upharpoonright n}}\text{ for every }n\}.
$$
Failure of any one condition is open, since the first $n$ bits determine
the closed set in that condition. Thus $F$ is compact. The projection
onto Cantor space is surjective by compactness of the nested nonempty
closed sets along each branch.

The other projection takes its values in $X$ since the closure at level
$n+1$ lies in $W_n$. It is injective since branches that differ at their
next bit give disjoint closures. Hence it is a homeomorphism from $F$
onto a compact subspace of $X$. Compose its inverse with the first
projection. $\blacksquare$
