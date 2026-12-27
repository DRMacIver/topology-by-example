---
name: The irrational numbers form a copy of Baire space
status: lean
lean: TopologyByExample.BoxNormality.irrationals
references:
  - {source: engelking, locator: "Exercise 4.3.G, p. 279", note: "the space of irrational numbers is homeomorphic to the Baire space"}
---
## Statement

The space $P=\mathbb{R}\setminus\mathbb{Q}$ of irrational numbers is
homeomorphic to $\mathbb{N}^{\mathbb{N}}$.

## Proof

The rationals are countable, so $P$ is a $G_\delta$ subset of $\mathbb{R}$ and
hence Polish. Intervals with rational endpoints cut out a base of clopen
subsets of $P$. A compact subset of $P$ has empty interior in $P$. Otherwise it would
contain all the irrational points of some nonempty open interval, and its
closure in $\mathbb{R}$ would contain rational points, although a compact set is
closed in $\mathbb{R}$. So $P$ is nonempty, nowhere locally compact,
zero-dimensional and Polish, and the
[Alexandroff–Urysohn characterisation](../../../theorems/alexandroff-urysohn-baire-characterisation.md)
gives the homeomorphism. $\blacksquare$
