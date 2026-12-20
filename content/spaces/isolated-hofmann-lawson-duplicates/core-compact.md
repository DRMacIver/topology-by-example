---
value: true
status: lean
lean: instance
---
For an open neighbourhood $A$ of a base point $x$, take
$x\in B(U,F)\subseteq A$. By
[core-compactness of the Hofmann–Lawson space](../hofmann-lawson-space/core-compact.md),
choose an open $V$ with $x\in V\ll U$.

Given an open cover of $A$, choose for each $y\in U$ a basic
neighbourhood $B(U_y,F_y)$ inside some cover member. Finitely
many $U_y$ cover $V$. Their corresponding cover members cover
$B(V,F)$ except possibly for some isolated points whose indices
belong to the union of the finitely many chosen $F_y$. Cover these
remaining points individually to obtain $B(V,F)\ll A$.

At an isolated point the singleton itself is way below every open
neighbourhood. $\blacksquare$
