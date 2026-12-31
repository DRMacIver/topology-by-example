---
name: 'Adding a triangle of vectors in the compact cube'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.Free.thin
order: 3
---
## Statement

For $x:D\to K$ and $M\subseteq\mathbb N$ put
$$
 \Delta(x,M)=\{x_{ij}: i,j\in M,\ i<j\}.
$$
Let $P\subseteq K$ be [free](masks.md). Suppose that for each
neighbourhood of zero, only finitely many pairs $(i,j)\in D$ have
$x_{ij}$ outside it. Every infinite $S\subseteq\mathbb N$ has an
infinite subset $M$ such that $P\cup\Delta(x,M)$ is free.

## Proof

Take $R,\lambda$ witnessing freeness. We use the
[column interpolation argument for the countable Boolean group](../../ramsey-boolean-group/results/thinning.md).
To apply that argument to vectors of possibly infinite support,
introduce an auxiliary free Boolean group $V$ on two disjoint lists
of generators $a_t,b_{ij}$, each indexed by $D$. Map $V$ to $K$
by sending $a_t$ to $e_t$ and $b_{ij}$ to $x_{ij}$.

Pull each $\lambda_t$ back along this map to a character $L_t$ of
$V$. Each $L_t$ is nonzero on just finitely many generators.
Indeed, the $e_t$ converge cofinitely to zero, as do the $x_{ij}$,
and $\lambda_t$ is continuous. Thus each $L_t$ is a mask on $V$.

Apply the column argument to the readings $L_t$ and the array
$b_{ij}$. Each row converges coordinatewise to zero, as its terms
are distinct generators. The argument gives an infinite $M\subseteq S$,
a smaller $R'\in\mathcal U$ contained in $R$, and for every
$t\in R'\times\mathbb N$ a character $d_t$ determined by finitely
many of the $L_s$. It vanishes on $\Delta(b,M)$ and agrees with
$L_t$ on $a_s$ for $s\in R'\times\mathbb N$. Indeed the corrections
use only labels from rows outside $R'$, and these labels give zero
on all retained $a_s$.

For a finite list $J$ of readings determining $d_t$, define
$$
 \mu_t(z)=d_t\left(\sum_{s\in J}\lambda_s(z)a_s\right).
$$
This is a continuous character of $K$ vanishing on $P$. For $z$ the
image of $v\in V$, the sum inside has the same $L_s$ readings as $v$
on $J$, since $L_s(a_u)=\delta_{su}$ there. Hence $\mu_t(z)=d_t(v)$.
In particular the new masks vanish on $\Delta(x,M)$ and have the
required values on the retained $e_s$. $\blacksquare$
