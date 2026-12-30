---
name: 'First countability under finite-to-one closed surjections'
kind: general
concerns:
  properties: [first-countable, finite]
status: lean
lean: TopologyByExample.CofiniteTorus.firstCountable_of_finite
---
## Statement

A closed continuous finite-to-one surjection preserves
[first countability](../properties/first-countable.md).

More precisely, if $q:X\to Y$ is a closed continuous surjection,
a point $y\in Y$ has a countable neighbourhood base exactly when
its fibre has a countable neighbourhood base in $X$.

## Proof

The preimages of neighbourhoods of $y$ form a neighbourhood base
of its fibre. In fact, for any open $U$ containing that fibre,
$Y\setminus q(X\setminus U)$ is a neighbourhood of $y$ whose
preimage lies in $U$. Conversely the same formula sends an open
neighbourhood base of the fibre to one at $y$.

In a first countable space a finite set has a countable
neighbourhood base. Take unions of one basic neighbourhood at
each of its points. $\blacksquare$
