---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.countableDimensional
---
## Proof

A space is [zero-dimensional](../../properties/zero-dimensional.md) if its clopen sets form a base. We write $X$ as a countable union of zero-dimensional subspaces.

For $q\in\mathbb Q$ let $S_q$ be the set of real numbers which are irrational or equal to $q$, and let $A_q=\{x\in N:x_j\in S_q\text{ for all }j\}$. Every point of $N$ has at most one rational coordinate, so $N=\bigcup_{q\in\mathbb Q}A_q$. The complement of $S_q$ is dense in $\mathbb R$. The sets $S_q\cap(a,b)=S_q\cap[a,b]$ with $a,b\notin S_q$ are therefore clopen in $S_q$ and form a base for it. So $S_q$ is zero-dimensional. Products and subspaces of zero-dimensional spaces are zero-dimensional, so $A_q\subseteq S_q^{\mathbb R}$ is zero-dimensional.

The sets $\{c_{j,q}:j\in\mathbb R,q\in\mathbb Q\}$, $\{d_x:x\in N_1\}$, $\{\ell_x:x\in N_1\}$ and $\{\omega\}$ are discrete subspaces. For the third set, the neighbourhood $\{\ell_x,c(x),d_x\}\cup N$ of $\ell_x$ contains no other point $\ell_y$. Together with the sets $A_q$ they cover $X$. $\blacksquare$
