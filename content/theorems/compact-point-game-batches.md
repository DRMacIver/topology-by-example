---
name: 'Choosing countable batches of centres'
kind: general
concerns: {properties: [compact, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.Bounds.order
---
## Statement

Let $X$ be a well-ordered set with any topology. Assign to each
$x\in X$ an open neighbourhood $V_x$ and compact sets $R_n(x)$
for $n\in\mathbb N$. There are countable sets $D_i\subseteq X$,
one batch for each $i\in X$, with these properties.

- The sets $V_x$ for $x\in\bigcup_i D_i$ cover $X$.
- If $x\in D_i$, each $R_n(x)$ lies in
  $\bigcup_{j\le i}\bigcup_{z\in D_j}V_z$.
- If $x\in D_i$ and $y\in D_j$ with $i<j$, then $y\notin R_n(x)$
  for every $n$.

## Proof

Proceed by recursion on $i$. Write $O$ for the union of all
neighbourhoods chosen in earlier batches. Always choose centres
in $Y=X\setminus O$, starting with $i$ if $i\in Y$.

For each centre $x$ added to this batch and each $n$, the compact
set $R_n(x)\cap Y$ has a finite cover by sets $V_z$ centred in
$Y$. Add all the centres of each finite cover to this batch.
Repeat through countably many rounds. The batch remains
countable and the required coverage of all $R_n(x)$ now holds.

Every point $i$ is covered by the end of its own stage. All later
centres avoid the region already covered, proving the last
condition. $\blacksquare$
