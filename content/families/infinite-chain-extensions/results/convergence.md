---
name: Convergence by projection
order: 16
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.tendsto_iff
---
## Statement

Suppose compact residuals are closed. A net $(y_i)$ converges to $y$
in $E$ if and only if $\pi(y_i)\to\pi(y)$ and $y_i$ eventually
belongs to $W_y$, where $W_y=E$ at old points and
$W_{p_n}=(Z\setminus\{o\})\cup T_n$.

## Proof

*The tests imply convergence.* The two conditions together give eventual membership in every
[basic neighbourhood](neighbourhoods.md) $W_y\cap\pi^{-1}V$.

*Convergence implies the tests.* Convergence gives eventual membership in the open set
$W_y$ and projected convergence by [continuity](kernel.md). $\blacksquare$
