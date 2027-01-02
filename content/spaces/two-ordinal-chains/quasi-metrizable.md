---
value: false
status: lean
lean: TopologyByExample.TwoOrdinalChains.not_quasiMetrizable
---
Suppose $d$ is a compatible quasi-metric. Since
$U_{\alpha+1,\alpha}$ omits $b_\alpha$, we have
$d(a_{\alpha+1},b_\alpha)>0$ for every $\alpha<\omega_1$.
For some $\varepsilon>0$ the set
$$S=\{\alpha<\omega_1:d(a_{\alpha+1},b_\alpha)\ge\varepsilon\}$$
is unbounded, since otherwise the bounds for
$\varepsilon=1/(n+1)$ would have a countable supremum.

Let $\lambda$ be the supremum of a strictly increasing sequence in $S$.
For each term $\alpha$ of the sequence, every neighbourhood of
$a_{\alpha+1}$ contains $a_\lambda$, so $d(a_{\alpha+1},a_\lambda)=0$.
By the triangle inequality $d(a_\lambda,b_\alpha)\ge\varepsilon$.
But every neighbourhood of $a_\lambda$ contains $b_\alpha$ for all
sufficiently late terms $\alpha$, contradicting the existence of the
forward ball of radius $\varepsilon$ as a neighbourhood. $\blacksquare$
