---
name: A subspace containing a dense tail of a row of bridges is strongly connected
kind: general
concerns:
  properties: [strongly-connected]
status: lean
lean: TopologyByExample.LineBridges.Rows.contains_tail
---
## Statement

In the [construction by rows of bridges](line-bridges-constant.md)
suppose the marks $p_{in}$ with $n\ge k$ are dense in $Y$ for
some $i$ and $k$. Every subspace containing all these marks and
all $b_{in}$ with $n\ge k$ is dense and
[strongly connected](../properties/strongly-connected.md).

## Proof

Call the subspace $A$. Each bridge has old points in every
neighbourhood, so $Y$ is dense in the whole space. The retained
marks are therefore dense in the whole space, and hence in $A$.

For each retained bridge and either endpoint, two open
neighbourhoods in the whole space have nonempty open
intersection. This intersection meets $A$, so the pair still
has no disjoint neighbourhoods within $A$. A continuous
real-valued function on $A$ takes equal values on the pair.
Following the row from $p_{ik}$ onwards gives a single value on
a dense set in $A$. $\blacksquare$
