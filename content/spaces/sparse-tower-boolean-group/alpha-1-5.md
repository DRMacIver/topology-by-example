---
value: false
status: lean
lean: TopologyByExample.Alpha.TowerGroup.not_alpha_half
lean_proof: TopologyByExample.Alpha.TowerGroup.not_alpha_half required_pos_ch
---
For $n<m$, let $f_{nm}$ be the indicator that $m$ is the first
member of a support $x$ strictly above $n$. This test depends on the
bits through $m$, so belongs to the group. Singletons distinguish
different $m$. For fixed $m$ and $n<p<m$, the set $\{p,m\}$ gives
different values for the two thresholds. Thus the rows
$S_n=\{f_{nm}:m>n\}$ are countably infinite and pairwise disjoint.
Each converges to zero, since at most one function per row is nonzero
at a given support.

Suppose $A$ converges to zero and almost contains infinitely many
rows. Choose increasing indices $a_i$ of such rows, each time taking
$a_{i+1}$ so large that $f_{a_i m}\in A$ for all $m\ge a_{i+1}$.
By [sparsity](../../theorems/michael-sparse-tower-gamma.md) there
exists an infinite support $x\in B$ missing infinitely many open
intervals $(a_i,a_{i+1})$. For each such $i$ the first member $m$
of $x$ above $a_i$ is at least $a_{i+1}$, so $f_{a_i m}$ belongs
to $A$ and takes value one at $x$. The distinct thresholds give
infinitely many such functions, contradicting convergence.
$\blacksquare$
