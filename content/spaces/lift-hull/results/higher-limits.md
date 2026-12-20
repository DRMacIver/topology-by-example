---
name: Distinct limits at each greater height
order: 13
status: lean
lean: TopologyByExample.LiftHull.exists_limits
---
## Statement

Suppose a free ultrafilter $p$ contains $\{x:h(x)<b\}$. For each
rational $q\in(b,1)\cap(0,1)$ there is a family of distinct limits
$y_s$ indexed by $s\in\mathbb R$, all of height $q$, such that
for every generator $A$ in the chosen family
$$
 y_s\in D(A)\quad\Longleftrightarrow\quad H(A)\in p.
$$

## Proof

If $p$ contains no hull of a generator in the chosen family, take leaves of height $q$ tagged
by $s$. Otherwise choose $b<c<q$ and take
[children and an ultrafilter retaining all hull tests](lift-data.md).
Use them at the root of each $y_s$, with height $q$ and tag $s$.
The height inequality for the children on an ultrafilter member makes
these valid lifts. Their descendant memberships are exactly as stated.

Every basic neighbourhood of $y_s$ has a height cutoff above $b$.
Its excluded hulls all lie outside $p$. Since $p$ is free it also
avoids the finitely many excluded points. Thus each neighbourhood of
$y_s$ belongs to $p$. $\blacksquare$
