---
name: Outer bases after adjoining the remainder
kind: general
concerns:
  properties: [countable-type, pointwise-countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.character_add_remainder
---
## Statement

If $X$ is a closed subspace of $Y$ and $L\subseteq X$ has countable
character in $X$, then $L\cup(Y\setminus X)$ has countable character
in $Y$.

## Proof

Adjoin $Y\setminus X$ to each member of a countable outer base at $L$
in $X$. The resulting sets are open in $Y$, since their complements
are closed in $X$ and hence in $Y$. Each open neighbourhood of the
enlarged set has trace containing one of the original base members
and therefore contains its enlargement. $\blacksquare$
