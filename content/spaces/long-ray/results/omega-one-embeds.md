---
name: The space contains a copy of $\omega_1$
status: lean
lean: TopologyByExample.LongRay.isInducing_ofOmegaOne
order: 5
---
## Statement

Let $f : \omega_1 \to L$ be the map $f(\alpha) = (\alpha, 0)$. Then the open sets of $\omega_1$ are
exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $L$.

## Proof

The map $f$ is strictly increasing. It is continuous: it suffices to check preimages of open rays. For
$q = (\beta, t)$, the point $(\alpha, 0)$ lies above $q$ exactly when $\alpha > \beta$, so
$f^{-1}(\{x : x > q\}) = \{\alpha : \alpha > \beta\}$, which is open. The point $(\alpha, 0)$ lies below
$q$ exactly when $\alpha < \beta$, or $\alpha = \beta$ and $t > 0$; so $f^{-1}(\{x : x < q\})$ is
$\{\alpha : \alpha < \beta\}$ if $t = 0$, and $[0, \beta]$ if $t > 0$, which
[is open in $\omega_1$](../../omega-one/results/closed-initial-segments-open.md). The statement now
follows from the theorem that
[a continuous strictly increasing map between linearly ordered spaces is an embedding](../../../theorems/strictly-increasing-continuous-embedding.md).
$\blacksquare$
