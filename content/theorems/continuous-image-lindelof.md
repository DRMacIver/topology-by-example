---
name: Continuous images of Lindelöf spaces are Lindelöf
kind: general
status: lean
lean: LindelofSpace.of_continuous_surjective
concerns:
  properties: [lindelof]
---
## Statement

If $f : X \to Y$ is a continuous surjection and $X$ is
[Lindelöf](../properties/lindelof.md), then $Y$ is Lindelöf.

## Proof

Let $\mathcal{V}$ be an open cover of $Y$. The sets $f^{-1}(V)$, $V \in \mathcal{V}$,
form an open cover of $X$, so countably many of them, $f^{-1}(V_n)$ for
$V_n$ in a countable subfamily $\mathcal{V}_0 \subseteq \mathcal{V}$, cover $X$.
Since $f$ is surjective, $\mathcal{V}_0$ covers $Y$. $\blacksquare$
