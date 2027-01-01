---
value: false
status: lean
lean: TopologyByExample.RightOrderTopologies.not_quasiMetrizable_omegaOne
---
Suppose $d$ is a compatible quasi-metric on the example $\omega_1$.
For $\alpha\le\beta$ we have $d(\alpha,\beta)=0$, since every
neighbourhood of $\alpha$ contains $\beta$. Hence
$d(\alpha+1,\alpha)>0$. For some $\varepsilon>0$ the set of
$\alpha$ with $d(\alpha+1,\alpha)\ge\varepsilon$ is unbounded.
Otherwise taking $\varepsilon=1/(n+1)$ would cover $\omega_1$ by
countably many bounded and hence countable sets.

Choose a strictly increasing sequence $(\alpha_n)$ in that set.
Its countable supremum $\beta$ is a limit of the sequence in the
right order topology, since any open ray containing $\beta$ contains
a tail. But $\alpha_n+1\le\beta$, so
$$
\varepsilon\le d(\alpha_n+1,\alpha_n)
\le d(\alpha_n+1,\beta)+d(\beta,\alpha_n)
=d(\beta,\alpha_n)\longrightarrow 0.
$$
This is impossible. $\blacksquare$
