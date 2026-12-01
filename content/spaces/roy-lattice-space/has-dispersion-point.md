---
value: true
status: lean
lean: TopologyByExample.RoyLattice.hasDispersionPoint
---
Let $A$ be a nonempty clopen set missing $\omega$. Some neighbourhood of $\omega$ misses $A$, so the lines that $A$ meets have a largest number $i$. Take a basic neighbourhood in $A$ at a point on line $i$, cut out by a horizontal interval $I$. Choose a point $q$ on line $i+1$ over $I$. The lists of lines used by the neighbourhoods on lines $i$ and $i+1$ share the even one of these two lines. Its coordinates are dense, so every neighbourhood of $q$ meets the chosen basic neighbourhood in $A$. Closedness gives $q\in A$, contradicting maximality of $i$. Thus the only clopen sets are the empty set and the whole space, so the space is connected.

Deleting $\omega$ leaves the [totally separated ordinary lattice](../roy-lattice-subspace/totally-separated.md). Its connected subsets have at most one point, so $\omega$ is a dispersion point. $\blacksquare$
