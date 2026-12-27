---
property: pytkeev
value: true
status: lean
lean: TopologyByExample.IdealPoint.System.Relabel.ranked_network
lean_proof: 'TopologyByExample.IdealPoint.System.Relabel.ranked_network h_ranked'
when: [ranked]
---
It suffices to find [countably many infinite refinements](../results/pytkeev.md)
of each positive set. Pass to a [countable positive subset](../results/countable.md)
$A$ and take the least ordinal $\theta$ for which the labels of $A$
of rank below $\theta$ form a positive set. Such a countable
ordinal exists because the ranks in $A$ are bounded in $\omega_1$.

For each $r<\theta$ the part $A_r$ of $A$ of ranks in $[r,\theta)$
is still positive. There is an admitted label $b_r$ of rank below
$\theta$ at which $A_r$ fails the sparsity test. Otherwise $A_r$
itself could be a support at rank $\theta$. For each finite set $K$
of labels take
$$
B(r,K)=\{d\in A_r\setminus K:x_d|_K=x_{b_r}|_K\},
$$
where $x_d$ is the characteristic function of the support of $d$.
Each such set is infinite, for we could otherwise add its members to
$K$ to witness sparsity. There are only countably many different
sets for fixed $r$. Only the coordinates in $A_r$ or in the supports
of its members or of $b_r$ can matter. Since $\theta$ is countable,
there are only countably many in all.

Cover any small set by finitely many [sparse pieces](../../ranked-support-products/index.md).
Take $r$ to be the maximum of zero and the piece bounds strictly
below $\theta$. These lower pieces miss $A_r$. Each remaining
piece has a sparsity test at $b_r$. Combine their finite coordinate
sets and the finitely many exceptions into $K$. Then $B(r,K)$ misses
the whole small set. $\blacksquare$
