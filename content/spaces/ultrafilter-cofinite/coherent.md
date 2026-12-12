---
value: true
status: lean
lean: instance
---
A subset $K$ is compact precisely when $K\cap D$ is finite. Indeed,
every subset of $C$ is compact since any open set meeting $C$ misses
only finitely many points of $C$. Adding finitely many points preserves
compactness.

Conversely, if $K\cap D$ is infinite, split it into two infinite sets.
At least one of them, say $A$, does not belong to $\mathcal U$, since
they are disjoint. Then $D\setminus A\in\mathcal U$, so $A$ is closed
in the whole space. It is infinite and discrete, hence cannot be a closed
subset of a compact set.

It follows that every subset of a compact set is compact. In particular
the intersection of two compact saturated sets is compact. $\blacksquare$
