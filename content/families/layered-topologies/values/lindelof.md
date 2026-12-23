---
property: lindelof
when: [minimal]
value: false
status: lean
lean: TopologyByExample.Layered.value_not_lindelof
---
Let $p$ be a minimal element of $P$. The layer $X_p$ is closed in $X_\ell$, because no point of another layer has $p$ above its value. An infinite subset of $X_p$ has an accumulation point $x$ in $X$ with $\ell(x)=p$, and $x$ is an accumulation point in $X_\ell$
as well. So $X_p$ is countably compact. It is infinite, and [compact sets are finite](anticompact.md), so $X_p$ is not compact. Closed subspaces of Lindelöf spaces are Lindelöf, and countably compact Lindelöf spaces are compact. So $X_\ell$ is not Lindelöf. $\blacksquare$
