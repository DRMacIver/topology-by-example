---
name: 'The exact multiplicity test for $\alpha_{1.5}$ over finite fibres'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Fibres.half_iff_injections
---
## Statement

Let $f:X\to Y$ have finite fibres. Suppose that for fixed points
$x\in X$, $y\in Y$ and all $S\subseteq X$,
$$
S\longrightarrow x \quad\Longleftrightarrow\quad f[S]\longrightarrow y,
$$
where convergence allows finite sets and means that every
neighbourhood misses only finitely many members.

Then [$\alpha_{1.5}$](../properties/alpha-1-5.md) at $x$ is
equivalent to the following test at $y$. Given countably infinite
sets $T_i\to y$ satisfying
$$
|\{i:z\in T_i\}|\le |f^{-1}\{z\}|\qquad(z\in Y),
$$
there is a countably infinite $B\subseteq\bigcup_iT_i$ converging
to $y$ and almost containing $T_i$ for infinitely many $i$.

## Proof

*From disjoint rows to the multiplicity test.* Assign a distinct
point of the fibre over $z$ to each occurrence of $z$. This gives pairwise disjoint lifts
$S_i$ with $f[S_i]=T_i$. They converge to $x$. Apply $\alpha_{1.5}$
to these lifts and project the answer. A finite-to-one map sends
infinite sets to infinite sets, so the answer remains infinite.

*From the test to disjoint rows.* Project pairwise disjoint
countably infinite rows
$S_i\to x$. For each $z$, the rows projecting onto $z$ meet its
fibre in pairwise disjoint nonempty sets. Thus $T_i=f[S_i]$ obey
the multiplicity bound. Apply the test and take
$$
A=f^{-1}[B]\cap\bigcup_iS_i.
$$
Its image is $B$, so $A$ is infinite and converges to $x$. Whenever
$T_i\setminus B$ is finite, $S_i\setminus A$ lies over this finite
set and hence is finite. $\blacksquare$
