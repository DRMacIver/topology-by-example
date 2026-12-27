---
name: 'Quotients of spaces defined by ideals'
order: 9
status: lean
lean: TopologyByExample.IdealPoint.System.quotient_lift
---
## Statement

For a surjection $f:D\to E$, the [extension of $f$](maps.md)
is a quotient map if and only if
$$
B\in\mathcal J\quad\Longleftrightarrow\quad f^{-1}(B)\in\mathcal I
\qquad(B\subseteq E).
$$

## Proof

Sets consisting of labels are open and have open inverse images.
A set containing the extra point is open precisely when its omitted
labels form a small set. The equivalence says exactly that this
last test agrees with the corresponding test on the inverse image. $\blacksquare$
