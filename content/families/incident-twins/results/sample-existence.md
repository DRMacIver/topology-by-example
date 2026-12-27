---
name: 'Countable samples with large closure'
order: 24
status: lean
lean: TopologyByExample.IncidentTwins.sample_exists
---
## Statement

Every uncountable subset $A$ of Cantor space contains a
countable set with no isolated points and uncountable closure.

## Proof

Remove from $A$ its intersections with all cylinders meeting it
in only countably many points. Since there are countably many
cylinders this leaves an uncountable set $H$. Each cylinder meeting
$H$ meets $H$ uncountably. Choose a countable dense subset $S$ of
$H$. Its closure contains $H$. For any $a\in S$, each cylinder
about $a$ contains a point of $H$ other than $a$. A smaller
cylinder at that point can miss $a$ and still meet $S$. $\blacksquare$
