---
value: false
status: lean
lean: TopologyByExample.MichaelTower.full_not_half
lean_proof: TopologyByExample.MichaelTower.full_not_half required_pos_ch
---
For each $n<m$ choose a different positive integer $c_{nm}$.
Define $f_{nm}(x)=c_{nm}$ if $m$ is the first member of $x$ strictly
above $n$, and $f_{nm}(x)=0$ otherwise. This test depends on finitely
many coordinates, so $f_{nm}$ is continuous. Each test succeeds on
the singleton $\{m\}$. The labels thus distinguish all the functions.

Put $S_n=\{f_{nm}:m>n\}$. At each point of $M$ at most one function
of $S_n$ is nonzero. Hence each $S_n$ converges to zero, and these
countably infinite sets are pairwise disjoint.

Suppose $A\subseteq\bigcup_n S_n$ converges to zero and contains all
but finitely many members of $S_n$ for infinitely many $n$. Choose
a strictly increasing sequence $(a_i)$ of such indices, each time
taking $a_{i+1}$ so large that $f_{a_i m}\in A$ for every
$m\ge a_{i+1}$. By [sparsity](../../theorems/michael-sparse-tower-gamma.md)
there is an infinite tower member $x$ missing infinitely many of the
intervals $(a_i,a_{i+1})$. For each of these $i$ the first member
$m$ of $x$ above $a_i$ is at least $a_{i+1}$. Thus infinitely many
distinct functions in $A$ take values at least one at $x$, contradicting
convergence to zero. $\blacksquare$
