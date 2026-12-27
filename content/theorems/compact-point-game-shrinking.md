---
name: 'Thinning one countable batch of open sets'
kind: general
concerns: {properties: [metacompact, t2]}
status: lean
lean: TopologyByExample.CompactPoint.shrink_batch
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md), $O$ open and $D$
a countable subset of $X$. For each $x\in D$ suppose $V_x$ is
open and $C_x$ is compact with
$$
V_x\subseteq C_x\subseteq O\cup\bigcup_{z\in D}V_z.
$$
There are open sets $W_x\subseteq V_x$ forming a point-finite
indexed family such that
$$
\bigcup_{x\in D} V_x\subseteq O\cup\bigcup_{x\in D} W_x.
$$

## Proof

Number $D$ injectively by natural numbers, writing $r(x)$ for
the number of $x$. From $V_x$ delete all $C_z$ with $r(z)<r(x)$
for which
$$
C_z\subseteq O\cup\bigcup_{r(w)<r(x)}V_w.
$$
Only finitely many compact sets are deleted, so the result
$W_x$ is open. Any point in the original union outside $O$
survives in its first covering set, since deletion would put it
in an earlier set.

For any $y\in V_z$, finitely many of the $V_w$ together with $O$
cover $C_z$ by compactness. Therefore every $V_x$ numbered after
$z$ and all these $w$ loses $C_z$ and hence $y$. $\blacksquare$
