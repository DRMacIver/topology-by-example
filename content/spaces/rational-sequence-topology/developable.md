---
value: true
status: lean
lean: TopologyByExample.Develop.rationalSequence
---
Take the irrationals as the exceptional set. Each basic neighbourhood
there contains just one irrational and a tail of rational points.
The open part is countable, first countable and $T_1$, hence
[developable](../../theorems/countable-first-countable-t1-implies-developable.md).
Its complement is a $G_\delta$ since the open part is a countable union
of closed singletons.

Write the exceptional set as $\bigcap_k G_k$ with each $G_k$ open.
At level $(n,k)$ take the $n$th cover of a development of the open
part. For each exceptional point add its $n$th basic open neighbourhood,
chosen to contain no other exceptional point, intersected with $G_k$.
These covers can be enumerated. At an exceptional point only its own
added set contributes to the star. At any other point choose $k$ with
the point outside $G_k$, leaving just the original stars as $n$ varies. $\blacksquare$
