---
name: Irrational cuts of the convergent sequence
status: lean
lean: TopologyByExample.BookConvergentSequence.irrational_cut_clopen
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

In the real subspace $H_0=\{0\}\cup\{1/n:n\geq1\}$ representing
$[0,\omega]$, the set $H_0\cap(-\infty,r)$ is clopen for every irrational
number $r$.

## Proof

Every point of $H_0$ is rational, so $r\notin H_0$. The displayed set is
open, and its complement in $H_0$ is the open set $H_0\cap(r,\infty)$.
$\blacksquare$
