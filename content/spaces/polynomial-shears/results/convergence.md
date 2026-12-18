---
name: A sequence with a line of limits
order: 2
status: lean
lean: TopologyByExample.PolynomialShears.tendsto_seq
---
## Statement

Let $e_i$ be the unit vectors of the [space](../index.md).
The sequence $x_n=n e_0+e_{2n+1}$ converges to $t e_0$ for every
real $t$.

## Proof

For an open neighbourhood $U$ of $t e_0$ take a polynomial $f$
supported in $U$ with $f(t e_0)=1$. Then $s\mapsto f(s e_0)$ is
a nonzero polynomial and so has only finitely many roots. Since $f$
uses only finitely many coordinates, eventually $f(x_n)=f(n e_0)$.
Thus $x_n\in U$ eventually. $\blacksquare$
