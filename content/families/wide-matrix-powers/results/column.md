---
name: A column no finite sample can distinguish
order: 9
status: lean
lean: TopologyByExample.PowerRows.exists_column
---
## Statement

Some column $x$ has the following property. For each finite set
$F\subseteq\omega_1$ there is a column $y\ne x$ with $u_i(y)=u_i(x)$
for all $i\in F$.

## Proof

A finite sample produces only finitely many bit patterns and can
therefore single out only finitely many columns. There are $\aleph_1$
finite samples and $2^{\aleph_1}$ columns. $\blacksquare$
