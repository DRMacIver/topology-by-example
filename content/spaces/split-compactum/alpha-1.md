---
value: true
status: lean
lean: TopologyByExample.SplitCompactum.alphaOne
---
Let $(S_n)$ be countably infinite sets converging to $x$.
Each $S_n$ meets $N$ in only finitely many points. Otherwise an injective
enumeration of $S_n\cap N$ would converge to $x$, although
[one coordinate takes both values infinitely often](pseudoradial.md).

The countable set $D=\bigcup_n(S_n\setminus N)$ has
[second-countable closure](results/second-countable-closure.md).
Each $S_n\setminus N$ is infinite and converges to $x$, so $x$ belongs
to this closure. Apply [$\alpha_1$ for first-countable spaces](../../theorems/first-countable-implies-alpha-1.md)
there to the sets $S_n\setminus N$. The resulting subset of $D$ converges
to $x$ in $K$ and misses only finitely many points of each original $S_n$.
$\blacksquare$

In particular $K$ has [property $\alpha_{1.5}$](../../theorems/alpha-1-implies-alpha-1-5.md).
