---
name: The closure of an open ball can be smaller than the closed ball
status: lean
lean: TopologyByExample.BookIllustrations.capped_balls
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 6, p. 152'}
---
## Statement

For the metric $\delta(x,y)=\min\{|x-y|,1\}$ on $\mathbb R$,
$$B_\delta(0,1)=(-1,1),\qquad
\overline{B_\delta(0,1)}=[-1,1],\qquad
\{x:\delta(x,0)\leq1\}=\mathbb R.$$

## Proof

The strict inequality $\min\{|x|,1\}<1$ holds exactly when $|x|<1$.
This metric induces the usual real topology, so the closure of that ball
is $[-1,1]$. The weak inequality $\min\{|x|,1\}\leq1$ holds for every
real number. $\blacksquare$
