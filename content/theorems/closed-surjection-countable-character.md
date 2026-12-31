---
name: 'Finite-to-one closed continuous surjections preserve first countability'
kind: general
concerns:
  properties: [first-countable, finite]
status: lean
lean: TopologyByExample.CofiniteTorus.closed_character

---
## Statement

Let $q:X\to Y$ be a closed continuous surjection. A point $y\in Y$ has a
countable neighbourhood base exactly when its fibre has a countable
neighbourhood base in $X$. If all fibres of $q$ are finite and $X$ is
[first countable](../properties/first-countable.md), then so is $Y$.

## Proof

The preimages of neighbourhoods of $y$ form a neighbourhood base
of its fibre. In fact, for any open $U$ containing that fibre,
$Y\setminus q(X\setminus U)$ is a neighbourhood of $y$ whose
preimage lies in $U$. Conversely the same formula sends an open
neighbourhood base of the fibre to one at $y$.

In a first countable space a finite set has a countable
neighbourhood base. Take unions of one basic neighbourhood at
each of its points. $\blacksquare$
