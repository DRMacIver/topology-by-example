---
name: 'A closed discrete subset of size $\aleph_1$'
order: 5
status: lean
lean: TopologyByExample.WideDiscrete.discrete_aleph_one
---
## Statement

The power contains a closed discrete subset of size $\aleph_1$.

## Proof

For each $i<\omega_1$ fix an injection $e_i:i+1\to\mathbb N$.
In $\mathbb N^{\omega_1\times\{0,1\}}$ form the rows
$$
(r_\alpha(i,0),r_\alpha(i,1))=
\begin{cases}
(e_\alpha(i)+1,0)&i<\alpha,\\
(0,e_i(\alpha))&i\ge\alpha.
\end{cases}
$$
The first zero in column zero determines $\alpha$, so the rows
are distinct. A point of their closure must have a zero in that
column. Otherwise all its values there would be distinct by
agreement with a row at any two positions, giving an injection
of $\omega_1$ into $\mathbb N$.

Given such a zero at $i$, fixing both entries at $i$ admits at
most one row, since $\alpha\le i$ and $e_i$ is injective. This
proves that the set of rows is closed and discrete. Embed it
into $X^I$ by taking a closed discrete copy of $\mathbb N$ in
the factor and fixing all unused coordinates.
$\blacksquare$
