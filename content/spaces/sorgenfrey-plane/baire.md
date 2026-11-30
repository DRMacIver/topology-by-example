---
value: true
status: lean
lean: TopologyByExample.SorgenfreyLine.baireSpace_prod
---
Let $\iota$ be the identity map from $\mathbb{S} \times \mathbb{S}$ to the
Euclidean plane $\mathbb{R}^2$. It is surjective, and continuous, since it is the
product of two copies of the identity map from $\mathbb{S}$ to the Euclidean line,
which is continuous because
[the topology of $\mathbb{S}$ is finer than the Euclidean topology](../sorgenfrey-line/results/finer-than-euclidean.md).
A nonempty open set $U$ of the plane contains a half-open square
$[a, b) \times [c, d)$ with $a < b$ and $c < d$, and so the nonempty Euclidean open
set $(a, b) \times (c, d)$, which is its own preimage under $\iota$. The Euclidean
plane is a Baire space, since it is completely metrizable (its usual metric is
complete) and
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
So the Sorgenfrey plane is a Baire space, by the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](../../theorems/baire-continuous-surjection.md).
$\blacksquare$

Since the plane is nonempty, it is of second category, by the theorem that
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
