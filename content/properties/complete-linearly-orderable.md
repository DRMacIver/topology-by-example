---
name: Completely linearly orderable
aliases: [order topology of a complete linear order]
role: secondary
lean: "∃ o : CompleteLinearOrder X, letI := o; OrderTopology X"
---
## Definition

A space $X$ is **completely linearly orderable** if there is a complete linear
order on $X$ whose order topology is the topology of $X$. A linear order is
*complete* if every subset, including the empty set, has a least upper bound
and a greatest lower bound; in particular a nonempty complete linear order has
a least and a greatest element, and the empty order is not complete.
