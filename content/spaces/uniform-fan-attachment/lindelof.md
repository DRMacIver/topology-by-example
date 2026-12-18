---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_lindelofSpace
---
Fix $a_0\in A$ and let $\pi\colon X\to A$ be the identity on $A$ and the constant map with value $a_0$ on $D$.
The open subsets of the subspace $A$ are the empty set and the members of $\mathcal F$. The map $\pi$ is continuous:
if $V\subseteq A$ is open and nonempty then $\pi^{-1}(V)$ is $V$ or $V\cup D$, whose trace on $D$ is open in $D$ and
whose trace on $A$ is $V\in\mathcal F$. So $\pi$ is a continuous surjection of $X$ onto $A$.

The space $A$ is not Lindelöf. Write points of $A=\omega_1\times\mathbb N$ as $x=(\alpha,n)$ and put
$U_x=\{x\}\cup\{(\beta,m):m>n\}$. Each $U_x$ contains a tail $\omega_1\times\{m:m\ge n+1\}$, so it belongs to
$\mathcal F$ and is open, and the sets $U_x$ cover $A$. A point $(\beta,0)$ lies in $U_x$ only for $x=(\beta,0)$,
so a countable subfamily cannot cover the uncountably many points $(\beta,0)$. Since a
[continuous image of a Lindelöf space is Lindelöf](../../theorems/continuous-image-lindelof.md), $X$ is not
Lindelöf. $\blacksquare$
