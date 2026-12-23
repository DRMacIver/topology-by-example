---
value: true
status: lean
lean: instance
---
The space is $T_1$. So it suffices to show that every infinite set $D$ has an accumulation point. The map $\alpha\mapsto e_\alpha$ from $\omega_1$ to the space is continuous, since the preimage of a set $N(\beta,\alpha,F)$ is the interval $(\beta,\alpha]$, the preimage of $\{e_0\}$ is $\{0\}$, and the preimages of the other basic open sets are empty. The space $\omega_1$ is [$\omega$-bounded](../omega-one/omega-bounded.md) and hence [countably compact](../../theorems/omega-bounded-implies-countably-compact.md), and so is [its image](../../theorems/continuous-image-countably-compact.md) $R=\{e_\alpha:\alpha<\omega_1\}$. So we may assume that $D\subseteq P$, and that $D$ is countable. There is a countable ordinal $\gamma$ with $\xi<\gamma$ for all $(\xi,n)\in D$. Then $D\subseteq A_\gamma\cup B_\gamma$.

If $D\cap B_\gamma$ is infinite, then $D$ has infinite intersection with every set $V(S)$, and $\infty$ is an accumulation point. Otherwise $D\cap A_\gamma$ is infinite. Let $\alpha$ be the least ordinal for which $D\cap A_\alpha$ is infinite. Then $\alpha>0$, since $A_0=\varnothing$. For $\beta<\alpha$ the set $D\cap A_\beta$ is finite, and so $D\cap(A_\alpha\setminus A_\beta)$ is infinite. So $D$ has infinite intersection with every set $N(\beta,\alpha,F)$, and $e_\alpha$ is an accumulation point. $\blacksquare$
