---
name: Irrational cuts of the convergent sequence
status: lean
lean: TopologyByExample.BookConvergentSequence.irrational_cut_clopen
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 2, p. 60'}
---
## Statement

In $H_0 = \{0\} \cup \{1/n : n \ge 1\}$ with the subspace topology of $\mathbb{R}$, the set
$H_0 \cap (-\infty, r)$ is clopen for every irrational number $r$.

## Proof

Every point of $H_0$ is rational, so $r \notin H_0$. The set $H_0 \cap (-\infty, r)$ is open in
$H_0$, and its complement in $H_0$ is the open set $H_0 \cap (r, \infty)$; hence
$H_0 \cap (-\infty, r)$ is both open and closed in $H_0$. $\blacksquare$
