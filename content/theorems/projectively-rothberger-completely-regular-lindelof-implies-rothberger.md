---
name: Testing the Rothberger property on separable metrizable images
kind: implication
hypotheses: [completely-regular, lindelof, projectively-rothberger]
conclusion: rothberger
status: lean
lean: TopologyByExample.ProjectivelyRothberger.rothberger
---
## Statement

Every [completely regular](../properties/completely-regular.md) [Lindelöf](../properties/lindelof.md)
space that is [projectively Rothberger](../properties/projectively-rothberger.md) is [Rothberger](../properties/rothberger.md).

## Proof

For nonempty $X$, use the [countable family of functions](projectively-menger-completely-regular-lindelof-implies-menger.md)
constructed from a sequence $(\mathcal U_n)$ of open covers. It gives a
continuous map $e:X\to Y$ onto a separable metrizable space and open
covers $(V_{n,k})_k$ of $Y$ such that $e^{-1}(V_{n,k})$ lies in a
designated $U_{n,k}\in\mathcal U_n$. As $Y$ is Rothberger, choose
$k(n)$ so the sets $V_{n,k(n)}$ cover $Y$. The sets $U_{n,k(n)}$ then
cover $X$. If $X$ is empty, any choice from each nonempty cover suffices. $\blacksquare$
