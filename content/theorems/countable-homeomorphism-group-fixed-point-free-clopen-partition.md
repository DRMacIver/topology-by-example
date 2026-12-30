---
name: Finite clopen partitions under a fixed-point-free homeomorphism
kind: general
concerns:
  properties: [countable-homeomorphism-group, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.ClopenPartitions.finite_range
---
## Statement

Suppose $X$ has [only countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
and [one of them is fixed-point-free](../properties/homeomorphism-fixed-point-property.md).
Then every locally constant function $f\colon X\to I$ has finite image.
Equivalently, every partition of $X$ into nonempty open sets is finite.

## Proof

Let $e$ be a fixed-point-free homeomorphism. Each union of fibres of $f$
is clopen, since both the union and its complement are open.

*Only finitely many labels cross a given cut.* For $T\subseteq I$ put
$$
U=\{x\in X:f(x)\notin T,\ f(e(x))\in T\}.
$$
Then $U$ is clopen and disjoint from $e[U]$. For each $S\subseteq f[U]$
put $V=U\cap f^{-1}[S]$. Act by $e$ on $V$, by $e^{-1}$ on $e[V]$
and by the identity elsewhere. This is a homeomorphism by pasting on
three clopen sets. Its moved points in $U$ are precisely $V$.
Distinct choices of $S$ therefore give distinct homeomorphisms.
It follows that $f[U]$ is finite.

*Only finitely many fibres fail to be invariant.* Suppose infinitely many
labels $i$ occur as $f(x)$ with $f(e(x))\ne i$. Inductively choose
infinitely many such pairs $(f(x),f(e(x)))$ with all their entries distinct.
At each step discard the finitely many labels already used and the
finitely many others from which $e$ moves some point to a used label.
Taking $T$ to be the set of second entries contradicts the first step,
since every first entry then belongs to $f[U]$. Thus $e$ moves points
out of only finitely many fibres. Applying the argument to $e^{-1}$
shows that all but finitely many fibres are mapped onto themselves.

On any union of these invariant fibres act by $e$ and on its complement
act by the identity. This again gives a homeomorphism, whose moved
points are exactly the chosen union. Countability of the group forces
the number of nonempty invariant fibres to be finite too. $\blacksquare$
