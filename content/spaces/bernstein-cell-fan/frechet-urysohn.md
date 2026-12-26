---
value: false
status: lean
lean: TopologyByExample.BernsteinCellFan.not_frechetUrysohnSpace
---
Fix a cell. Its point $t$ is in the closure of the leaves, since
[every nonempty open set in the cell contains leaves](t2.md).
Suppose a sequence of leaves converges to $t$. Take a subsequence
whose indices converge to $y$ in $[0,1]$. Eventually the subsequence
avoids $a_y$, since singletons are closed. Hence its indices are
eventually in every punctured neighbourhood of $y$.

The subsequence therefore converges to $b_y$ as well as to $t$.
This contradicts uniqueness of sequential limits in a
[KC space](kc-space.md). $\blacksquare$
