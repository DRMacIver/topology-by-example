---
name: "Covering a group by translates indexed by a dispersion set"
kind: general
concerns: {properties: [admits-topological-group-structure, has-countable-dispersion-set]}
status: lean
lean: TopologyByExample.DispersionGroups.cover
---
## Statement

Let $G$ be a topological group and let $D$ be a subset with
[totally disconnected](../properties/totally-disconnected.md) complement.
For any connected subset $K$ with at least two points,
$$
G = \bigcup_{d\in D} dK^{-1}.
$$

## Proof

Each left translate $xK$ is connected and contains at least two points,
so it meets $D$. Writing $xk=d$ for a point of intersection gives
$x=dk^{-1}$. $\blacksquare$
