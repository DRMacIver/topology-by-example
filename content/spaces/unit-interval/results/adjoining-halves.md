---
name: Adjoining closed intervals and their interiors
status: lean
lean: TopologyByExample.BookIllustrations.adjoining_closed_intervals
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 6, p. 61'}
---
## Statement

In $\mathbb R$ let $L=[0,1/2]$ and $R=[1/2,1]$. Both are regular closed,
meaning that each is the closure of its interior. Their intersection
$L\cap R=\{1/2\}$ is not regular closed. Moreover,
$$\operatorname{int}L\cup\operatorname{int}R=(0,1/2)\cup(1/2,1),\qquad
\operatorname{int}(L\cup R)=(0,1).$$

## Proof

The interiors of the two intervals are $(0,1/2)$ and $(1/2,1)$, whose
closures restore their endpoints. Their singleton intersection has empty
interior, so closing that interior cannot restore the singleton. The union
$L\cup R$ is $[0,1]$, whose interior contains the midpoint omitted by
the union of the two interiors. $\blacksquare$
