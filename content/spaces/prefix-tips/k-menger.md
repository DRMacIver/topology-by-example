---
value: true
status: lean
lean: TopologyByExample.PrefixTips.kMenger
---
Let $\mathcal U_m$ be a sequence of $k$-covers and let $q$ be the
[projection](results/compact-images.md) onto the coloured ladder fan.
For $U\in\mathcal U_m$ put
$$
U^*=\{z:q^{-1}(\{z\})\subseteq U\}.
$$
Each $U^*$ is [open](results/compact-preimages.md), and it is proper
since $U$ is proper. These sets form a $k$-cover for each $m$.
Indeed, if $L$ is compact in the coloured ladder fan then its
[compact inverse image](results/compact-preimages.md) is contained
in some $U\in\mathcal U_m$, so $L\subseteq U^*$.

Apply the [$k$-Menger property of the coloured ladder fan](../coloured-ladder-fan/k-menger.md)
and for each selected set $U^*$ choose one corresponding original
member $U$. This selects finitely many members of each $\mathcal U_m$.
For each compact $K$ the [compact image](results/compact-images.md)
$q(K)$ lies in a selected $U^*$, so $K$ lies in the corresponding
$U$. $\blacksquare$
