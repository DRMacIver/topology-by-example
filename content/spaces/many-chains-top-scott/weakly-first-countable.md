---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.weaklyFirstCountable
---
Let $T_m(n)$ be the set of points of chain $m$ at height at least $n$.
Take the following decreasing weak base sets.
$$
B_n(\top)=\{\top\}\cup T_0(n),\qquad
B_n((m,k))=\{\top\}\cup T_m(k)\cup T_{m+1}(n).
$$
An open set containing a point contains one of its weak base sets,
since it is upward closed and contains a tail on every chain.

Conversely, a set passing all these tests is upward closed. If it
contains $\top$, it meets chain zero. If it meets chain $m$, the test
at any such point forces it to meet chain $m+1$. Thus it meets every
chain, as required.
