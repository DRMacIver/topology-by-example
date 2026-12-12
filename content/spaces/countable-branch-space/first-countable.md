---
value: false
status: lean
lean: TopologyByExample.CountableCoreExample.not_firstCountableTopology
---
## Proof

Suppose each point $(0,0,j)$ has a countable neighbourhood base.
Refine every member to a basic neighbourhood. Together these bases
explicitly delete only countably many branches.

For every $S\subseteq\mathbb N$ put
$$
K_S=\{x:h(x)<-1\}\cup\{(0,i,j):i\in S\}.
$$
These are distinct indices with cut $-1$. Choose one whose branch is
never explicitly deleted. Every chosen basic neighbourhood has cutoff
above zero, so it contains all but finitely many points of this branch.

The complement of the branch is open and contains some $(0,0,j)$,
since an odd last coordinate avoids all upper points and the lower
points have height below $-1$. None of the chosen neighbourhoods of
that point lies in this complement, a contradiction. $\blacksquare$
