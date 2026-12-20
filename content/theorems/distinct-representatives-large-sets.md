---
name: Distinct representatives for a family of large sets
kind: general
concerns:
  properties: [finite]
status: lean
lean: TopologyByExample.TorontoStudy.distinct_choices
---
## Statement

If $(F_i)_{i\in I}$ is a family of subsets of a set $Y$ and
$|F_i|\ge |I|$ for all $i$, there is an injection $f:I\to Y$
with $f(i)\in F_i$ for all $i$.

## Proof

Well-order $I$ in order type the least ordinal of cardinality
$|I|$. At stage $i$ fewer than $|I|$
representatives have been chosen, so some point of $F_i$ remains
unused. Choose such a point for $f(i)$ and continue by transfinite
recursion. $\blacksquare$
