---
value: true
status: lean
lean: TopologyByExample.Alpha.Tree.positive
---
Only the root can be the limit of an infinite set, since every other
point is isolated. Let $S_i$, for $i\in\mathbb N$, be infinite sets
converging to the root. By the [convergence criterion](results/convergence.md),
each meets every branch in a finite set.

View the words temporarily as points of the compact Cantor space
$\{0,1\}^{\mathbb N}$ by taking characteristic functions. For each $i$
choose $x_i\subseteq\mathbb N$ such that every Cantor neighbourhood
of $x_i$ meets $S_i$ in infinitely many points. Choose a subsequence
$x_{i_n}$ converging in Cantor space to some $x\subseteq\mathbb N$.
Passing to a further subsequence, arrange that $x_{i_n}$ agrees
with $x$ below $n$.

Let $T_n$ consist of the words of $S_{i_n}$ agreeing with $x$ below $n$,
having an entry at least $n$, and lying outside $B_x$. The agreement
condition holds on a neighbourhood of $x_{i_n}$. Only finitely many
words lack an entry at least $n$, and only finitely many words of
$S_{i_n}$ lie on $B_x$. Hence $T_n$ is infinite.

The union $A=\bigcup_n T_n$ misses $B_x$. For $y\ne x$ choose $j$ at
which $y$ and $x$ differ. A word of $T_n$ with $n>j$ has an entry
above $j$, so if it lay on $B_y$ it would agree with $y$ at $j$.
Thus $A\cap B_y$ is contained in the finite union of the finite sets
$S_{i_n}\cap B_y$ for $n\le j$. It follows that $A$ converges to the
root and meets each $S_{i_n}$ in an infinite set. $\blacksquare$
