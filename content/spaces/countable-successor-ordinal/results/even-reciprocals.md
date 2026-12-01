---
name: An open subset whose closure is not open
status: lean
lean: TopologyByExample.BookIllustrations.even_reciprocals
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

In $H_0=\{0\}\cup\{1/n:n\geq1\}$, the set
$$E=\{1/(2n+2):n\in\mathbb N\}$$
is open and has closure $E\cup\{0\}$. This closure is not open in $H_0$.

## Proof

Each nonzero reciprocal is isolated, so $E$ is open. Its terms converge to
zero, and a convergent sequence together with its limit is compact and
therefore closed in $H_0$. This proves the closure formula. The intervening
odd reciprocals $1,1/3,1/5,\dots$ also tend to zero and all lie outside the
closure. Thus the closure contains no neighbourhood of zero. $\blacksquare$
