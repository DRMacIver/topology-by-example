---
value: false
status: lean
lean: TopologyByExample.SmallDenseCube.not_secondCategory
---
For each $f\in D$ choose a pair $(F_f,n_f)$ such that $f$ is [twisted](index.md) over it. For $m\in\mathbb N$ let $D_m=\{f\in D:|F_f|\le m\}$. The space is the union of the sets $D_m$.

Each $D_m$ is closed. The proof that the space is [metacompact](metacompact.md) gives a neighbourhood $N_f$ of each $f$ with $F_f\subseteq F_g$ for all $g\in N_f$. So $N_f$ is disjoint from $D_m$ if $f\notin D_m$.

Each $D_m$ has empty interior. For let $f\in D$ and let $S\subseteq C$ be finite. By the result on [finite patterns](results/finite-patterns.md) there is a function $g$ that agrees with $f$ on $S$ and is twisted over a pair $(F,n)$ with $|F|>m$. A change of the argument at $(x,n)$ with $x\in F$ changes the value of $g$, and $g$ depends only on the values of its argument on $F_g\times\{0,\ldots,n_g\}$. So $F\subseteq F_g$ and $g\notin D_m$.

So $D$ is a countable union of nowhere dense sets. $\blacksquare$
