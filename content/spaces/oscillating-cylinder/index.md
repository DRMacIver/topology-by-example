---
name: Oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OscillatingCylinder
  module: TopologyByExample.Spaces.CWComplexes.Bundle03
forms:
  subject: the oscillating mapping cylinder
---
## Definition

Let $I=[0,1]$, put $K=\{0\}\cup\{2^{-n}:n=1,2,\dots\}$ and define
$f(t)=2\operatorname{dist}(t,K)$. This continuous map carries $I$ into
itself and fixes both endpoints. Form its mapping cylinder by identifying
each $(t,0)$ in a square $I^2$ with $f(t)$ in a separate copy of $I$, the
base. Equivalently take the subspace of $I^3$ consisting of the points
$$
(x,0,0)\quad(x\in I),\qquad (f(t),h,ht)\quad(t,h\in I).
$$
The indicated parametrisations induce a continuous bijection from the
compact quotient to this Hausdorff subspace.

## Description

This [contractible](contractible.md) [finite CW-complex](cw-complex.md)
has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
The base contains points whose removal produces arbitrarily large
finite first Betti numbers.
