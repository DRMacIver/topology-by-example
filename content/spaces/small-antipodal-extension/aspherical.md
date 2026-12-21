---
value: true
status: lean
lean: TopologyByExample.SmallAntipodal.aspherical
---
No sequence in $X$ tends to a point of the remainder. Such a sequence
would eventually avoid every countable compact set, and hence have
no convergent subsequence in $X$. In particular its range is infinite,
and every subset of its range is closed in $X$. Indeed, by first
countability a point in the closure outside the subset would be a
subsequential limit, since finite sets are closed. Split an injective
subsequence into two disjoint infinite ranges. For at least one of
them, say $A$, the proposed limit lies in $Y\setminus(A\cup\widehat A)$,
contradicting convergence.

The preimage of $X$ under any path is therefore both open and closed.
In the remainder each $\widehat A$ for countable closed discrete $A$
is clopen, and their complements together with these sets generate
its topology. Points of a connected subset of the remainder are thus
indistinguishable there, so every nonempty such subset is contractible.
Every based cube stays in its path component. The higher homotopy
groups vanish there, using [asphericity of $X$](../antipodal-sequences/aspherical.md)
for the original points. $\blacksquare$
