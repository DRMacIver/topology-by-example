---
name: Countably based traces of neighbourhoods in a product
kind: general
concerns:
  properties: [alpha-1, first-countable]
status: lean
lean: TopologyByExample.FrechetJoin.traces_prod
---
## Statement

Suppose in each of $X,Y$ that the traces on any countable set of
the neighbourhoods of any point have a countable base, even if
the point lies outside the set. Thus we can choose countably many
traces so that every trace contains one we have chosen. The same holds in $X\times Y$.

## Proof

Project the countable set onto both factors. Choose countable
bases of traces on these projections at the two coordinates of
the given point. Take all products of members of the two bases
and intersect them with the original set. They are neighbourhood
traces, and any neighbourhood contains a product of two
neighbourhoods, so their traces form a countable base. $\blacksquare$
