---
name: Agreement with the individual row limits
status: lean
lean: TopologyByExample.Alpha.RamseyGroup.selection
order: 4
---
## Statement

If $s_{i,j}\to y_i$ as $j\to\infty$ for each $i$, then there is an
infinite $M\subseteq\mathbb N$ such that for every $\chi\in\mathcal B$,
all sufficiently large $j\in M$ satisfy
$$
\chi(s_{i,j})=\chi(y_i)\qquad(i\in M,\ i<j).
$$

## Proof

Put $x_{i,j}=s_{i,j}-y_i$. For fixed $i$ and $\chi$ the values
$\chi(s_{i,j})$ are eventually $\chi(y_i)$, so $\chi(x_{i,j})$
is eventually zero. Apply condition 4 in the
[definition](../index.md) to $x$. $\blacksquare$
