---
name: Countable quotients of the fundamental group
order: 3
status: lean
lean: TopologyByExample.CofiniteLineSums.countableQuotient
---
## Statement

Let $Y$ be a sum of infinitely many lines with two cofinite points $p,q$.
At any ordinary point $b$ of $Y$, every countable group is a quotient of
$\pi_1(Y,b)$.

## Proof

Write $U=Y\setminus\{q\}$ and $V=Y\setminus\{p\}$. These are
[path connected open sets](first-homology.md) covering $Y$. Label the
lines in $U\cap V$ by the elements of a countable group $G$, using every
element and labelling the line of $b$ by $1$. The label function $f$ on
$U\cap V$ is locally constant.

Give $G$ the discrete topology. Glue $U\times G$ to $V\times G$ by
identifying $(x,g)$ in the first copy with $(x,f(x)g)$ in the second,
for $x\in U\cap V$. This gives a covering of $Y$ with fibre $G$.
Right multiplication on both copies commutes with the gluing.
Hence transport around a loop based at $b$ acts on the fibre by
left multiplication. With loop multiplication in composition order
this gives a homomorphism $\pi_1(Y,b)\to G$.

For each $x\in U\cap V$, travel from $b$ to $x$ inside $U$ and return
inside $V$. Lifting the first path keeps the $U$-coordinate in the
fibre equal to $1$. At $x$ its $V$-coordinate is therefore $f(x)$.
This coordinate stays constant on the return path. The coordinates
agree at $b$, so the loop maps to $f(x)$. All labels occur. $\blacksquare$
