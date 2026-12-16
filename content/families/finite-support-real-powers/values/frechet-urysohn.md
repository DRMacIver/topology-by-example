---
property: frechet-urysohn
value: true
status: lean
lean: instance
---
Suppose $x\in\overline A$. At step $n\ge 1$ choose $a_n\in A$ within
$1/n$ of $x$ in each coordinate belonging to the support of $x$ or of
any earlier $a_j$. There are only finitely many such coordinates.
Each coordinate is either eventually among those tested or constantly
zero, so $a_n$ converges to $x$ in the product topology. $\blacksquare$
