---
value: true
status: lean
lean: instance
---
The [continuous surjection](compact.md) $q$ is a quotient map by
compactness and the Hausdorff property. Let $C$ be a component of an
open set $U$. We show that near every tuple mapping into $C$ all
tuples map into $C$.

Whenever one parameter is ignored at the original tuple, its entire
range maps into $U$ with the other parameters fixed. By the tube
lemma this remains true for nearby choices of those other parameters.
Thus if the parameter ranges over a connected space, it suffices to
put one value of it into $C$ for each of those choices.

* At $x=\infty$ both $t,b$ are ignored. Resetting both to zero
  gives the original image.
* At $x=n$ and $m=A\in\mathcal A$ the two indices are isolated, so
  local connectedness of $H^2$ suffices. When $x=n$ and $m=\infty$,
  reset $b$ to $t$. The resulting image is independent of the marker,
  and local connectedness in $t$ suffices.
* At $x=m=A\in\mathcal A$ the marker is isolated in $D$. Keep $A$
  active and reset $t$ to zero. Only the $A$ coordinate can now be
  nonzero, and local connectedness in $b$ suffices.
* At $x=A$ and $m\ne A$ reset $b$ to $t$. The image is then unchanged
  on replacing the marker by $A$. These new tuples lie near
  $(A,A,t,t)$, which maps to the original point, so the preceding
  case applies.

Thus $q^{-1}(C)$ is open and hence so is $C$. $\blacksquare$
