---
value: true
status: lean
lean: TopologyByExample.LuzinBoolean.sequentiallyDiscrete
lean_proof: TopologyByExample.LuzinBoolean.sequentiallyDiscrete required_pos_ch
---
Suppose $x_n\to x$ in $G$. Write $x_n$ and $x$ as finite sums on
sets $F_n$ and $F$ of row indices. For a finite set $A$ consider the
continuous homomorphism
$$
\chi_A:K\to\mathbb Z/2\mathbb Z,\qquad
\chi_A(z)=\sum_{\alpha\in A}z(\alpha).
$$
Given $z\in K$, a [single column](results/tests.md) agrees with $z$
on the countable set $F\cup\bigcup_nF_n$. Convergence at that column
says exactly that $\chi_{F_n}(z)\to\chi_F(z)$.

These characters converge pointwise on a compact group and have a
discrete target. They therefore
[eventually equal the limit character](../../theorems/compact-group-discrete-target-sequentially-discrete.md).
Evaluating on every column of the matrix gives $x_n=x$ eventually.
$\blacksquare$
