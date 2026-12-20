---
name: An upper bound from neighbourhood traces
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.Complementary.trace_bound
---
## Statement

On an infinite set $X$ there are at most
$\max(|X|,2^{\mathfrak c})$ pairwise
[$T_1$-complementary topologies](complementary-topologies-power.md),
where $\mathfrak c=|\mathbb R|$.

## Proof

Choose a countably infinite proper subset $D$. In at most one
member is $D$ closed, since its complement is nonempty and has
infinite complement. For that member record a point of $D$.
For each other member choose a point in the closure of $D$
outside $D$. Record it and the collection of traces on $D$ of
its neighbourhoods. The [discrete join forces different traces](discrete-join-traces.md)
whenever two members pick the same point. There are at most
$|X|$ points and $2^{\mathfrak c}$ collections of traces. $\blacksquare$
