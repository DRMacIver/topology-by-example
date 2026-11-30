---
value: false
status: lean
lean: TopologyByExample.LongCircle.not_locallyPathConnectedSpace
---
Fix $p \in M$, and suppose that $M^*$ is locally path connected. Then the open neighbourhood
$W = M^* \setminus \{p\}$ of $\infty$ contains a neighbourhood $V$ of $\infty$ any two of whose points
are joined by a path in $V$. The set $V$ contains a basic neighbourhood $N(a, b)$, and so it contains
a point $q > \max(b, p)$. So some path $\gamma$ in $W$ joins $q$ to $\infty$.

Give $W$ the subspace topology of $M^*$, and let $R = \{x \in M : x > p\} \subseteq W$. It is open in
$W$, being open in $M$. It is sequentially closed in $W$: let $(x_n)$ be a sequence in $R$ converging
to a point $w \in W$. As on the page proving that $M^*$ is [not sequential](sequential.md), the terms
lie in a closed interval $[p, c]$ of $M$, which is closed in $M^*$, so $w \in [p, c]$; since $w \ne p$,
$w > p$ and $w \in R$. By the theorem that
[a path cannot leave an open sequentially closed set](../../theorems/open-sequentially-closed-set-traps-paths.md),
the path $\gamma$ in $W$, which starts at $q \in R$, ends in $R$. But it ends at $\infty \notin R$.
So $M^*$ is not locally path connected. $\blacksquare$
