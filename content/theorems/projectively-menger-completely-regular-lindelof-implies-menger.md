---
name: Testing the Menger property on separable metrizable images
kind: implication
hypotheses: [completely-regular, lindelof, projectively-menger]
conclusion: menger
status: lean
lean: TopologyByExample.ProjectivelyMenger.menger
---
## Statement

Every [completely regular](../properties/completely-regular.md) [Lindelöf](../properties/lindelof.md)
space that is [projectively Menger](../properties/projectively-menger.md) is [Menger](../properties/menger.md).

## Proof

Suppose $X$ is nonempty and let $(\mathcal U_n)$ be a sequence of open
covers of $X$. For each $n$ and $x\in X$, take $U\in\mathcal U_n$ containing
$x$. By complete regularity there is a continuous function $f:X\to[0,1]$
with $f(x)=0$ and $f=1$ outside $U$. The sets $\{f\ne1\}$ cover $X$ for
each $n$. Use Lindelöfness to keep countably many, indexed by $k\in\mathbb N$
with repetitions if necessary. Write $f_{n,k}$ for these functions and
$U_{n,k}$ for the corresponding members of the original covers.

The diagonal map $e=(f_{n,k})_{n,k}$ has separable metrizable image $Y$
in the countable cube. For each $n$, the sets
$V_{n,k}=\{y\in Y:y_{n,k}\ne1\}$ cover $Y$. Apply the Menger property
of $Y$ to obtain finite selections covering $Y$ between them. Replace
each selected $V_{n,k}$ by $U_{n,k}$. This covers $X$ because
$e^{-1}(V_{n,k})\subseteq U_{n,k}$. The empty space is Menger directly. $\blacksquare$
