---
value: true
status: lean
lean: TopologyByExample.SorgenfreyLine.baireSpace
---
The identity map $\iota$ from $\mathbb{S}$ to the Euclidean line is continuous,
since [the topology of $\mathbb{S}$ is finer than the Euclidean topology](results/finer-than-euclidean.md),
and surjective. A nonempty open set $U$ of $\mathbb{S}$ contains a basic set
$[a, b)$ with $a < b$, and so the nonempty Euclidean open interval $(a, b)$, which
is its own preimage under $\iota$. The Euclidean line is a Baire space, since it
is completely metrizable (its usual metric is complete) and
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md).
So $\mathbb{S}$ is a Baire space, by the theorem that
[a space mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets is Baire](../../theorems/baire-continuous-surjection.md).
$\blacksquare$

Since $\mathbb{S}$ is nonempty, it is of second category, by the theorem that
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
