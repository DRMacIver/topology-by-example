---
value: true
status: lean
lean: instance
---
*Each cylinder $C_s$ is open.* If $a \in C_s$ and $m$ is the length of $s$, then every ordinal whose code agrees with $c(a)$ in the first $m$ places has code extending $s$, and $b_k(a)$ extends $s$ for $k \ge m$.

*Each cylinder $C_s$ is closed.* Its complement is the union of the cylinders $C_{s'}$ over the strings $s' \ne s$ of the same length as $s$, together with the finitely many nodes shorter than $s$, which are isolated. This union is open.

*Points are separated by clopen sets.* A node $t$ is isolated, and $\{t\}$ is closed: an ordinal $a$ has the neighbourhood consisting of the ordinals $\le a$ and the nodes $b_k(a)$ with $k$ greater than the length of $t$, which misses $t$. So $\{t\}$ is clopen. Two distinct ordinals $a$ and $b$ have distinct codes, which differ at some place $m$; with $s$ the first $m + 1$ places of $c(a)$, the clopen set $C_s$ contains $a$ but not $b$. $\blacksquare$
