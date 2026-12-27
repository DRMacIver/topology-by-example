---
name: 'A countable group of multipliers'
order: 1
status: lean
lean: TopologyByExample.PengWuPowers.dense_stage
---
## Statement

There is a countable dense additive subgroup $D$ of $\mathbb R^{\omega_1}$
containing the constant one such that every coordinate projection is
one-to-one on $D$.

## Proof

First choose a countable dense family in $\mathbb R^{\omega_1}$.
For example, assign distinct binary sequences to the rows, which is
possible since $2^{\aleph_0}\geq\aleph_1$. Take all rational-valued
functions of finite initial segments of the assigned sequences. A
finite set of rows is distinguished by some common length.

Start with the integer constants. Given the current countable group $E$,
a prescribed function $u$ and $\varepsilon>0$, choose $v(a)$ within
$\varepsilon$ of $u(a)$ independently at each row $a$, avoiding all
$-e(a)/j$ for $e\in E$ and nonzero $j\in\mathbb Z$. The enlarged
group $E+\mathbb Z v$ is still countable. If $e+jv$ vanishes at
one row then $j=0$, whence $e=0$ by the previous injectivity.

Run through the countable dense family at all positive reciprocal
integer tolerances. The union is dense and retains the required
injectivity. $\blacksquare$
