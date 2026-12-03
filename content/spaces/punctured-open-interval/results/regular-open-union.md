---
name: A union of regular open sets need not be regular open
status: lean
lean: TopologyByExample.BookIllustrations.regular_open_union
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

A subset of $\mathbb{R}$ is *regular open* if it equals the interior of its
closure. The intervals $L = (0, 1/2)$ and $R = (1/2, 1)$ are regular open in
$\mathbb{R}$, whereas their union $A = L \cup R$ is not regular open.

## Proof

Taking the closure of $L$ gives $[0, 1/2]$, whose interior is $(0, 1/2) = L$,
and similarly $\operatorname{int}(\overline{R}) = \operatorname{int}([1/2, 1]) = (1/2, 1) = R$.
However, $\overline{A} = [0, 1]$, so $\operatorname{int}(\overline{A}) = (0, 1)$
contains the midpoint $1/2 \notin A$. Thus $A$ is not regular open. $\blacksquare$
