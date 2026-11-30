---
name: The regular open sets are the Euclidean regular open sets
status: lean
lean: TopologyByExample.IndiscreteIrrationalExtension.isRegularOpen_preimage_iff
order: 2
---
## Statement

A set $R \subseteq \mathbb{R}$ is regular open in $X$ (equal to the interior of its closure) if
and only if it is regular open in the Euclidean line.

## Proof

Write $\overline{A}$ and $\operatorname{int} A$ for closure and interior in $X$, and
$\operatorname{cl}_E A$ and $\operatorname{int}_E A$ in the Euclidean line.

*Claim: if $C$ is Euclidean closed, then $\operatorname{int} C = \operatorname{int}_E C$.* Every
Euclidean open set is open in $X$, so $\operatorname{int}_E C \subseteq \operatorname{int} C$.
Conversely, if $x \in \operatorname{int} C$, then $C$ is a neighbourhood of $x$ in $X$, so it
contains $\mathbb{P} \cap U$ for some Euclidean open set $U$ containing $x$. As $\mathbb{P}$ is dense, every
point of $U$ is a Euclidean limit of points of $\mathbb{P} \cap U$, and $C$ is Euclidean closed, so
$U \subseteq C$ and $x \in \operatorname{int}_E C$.

Let $R$ be open in $X$. By the result that
[open sets have their Euclidean closures](closures-of-open-sets.md), $\overline{R} =
\operatorname{cl}_E R$, and by the claim
$\operatorname{int} \overline{R} = \operatorname{int}_E \operatorname{cl}_E R$.

If $R$ is regular open in $X$, it is open in $X$, so
$R = \operatorname{int} \overline{R} = \operatorname{int}_E \operatorname{cl}_E R$, and $R$ is
regular open in the Euclidean line. If $R$ is regular open in the Euclidean line, it is Euclidean
open, hence open in $X$, and
$\operatorname{int} \overline{R} = \operatorname{int}_E \operatorname{cl}_E R = R$. $\blacksquare$
