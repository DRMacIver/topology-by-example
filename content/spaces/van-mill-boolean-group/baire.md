---
value: true
status: lean
lean: instance
---
Let $U_n$ be dense open subsets of $H$, indexed by $n\in\mathbb N$, and let
$W$ be a nonempty open subset of the ambient square. Write $U_n=H\cap V_n$
with $V_n$ open in the square. Each $V_n$ is dense there because
[$H$ is dense](locally-connected.md). The square is
[Baire by complete metrizability](../../theorems/completely-metrizable-implies-baire.md),
so $W\cap\bigcap_n V_n$ is dense in $W$.

This intersection has no isolated points since $W$ has none. It is
[completely metrizable as a $G_\delta$ set](../../theorems/g-delta-completely-metrizable.md),
so it [contains a compact copy of Cantor space](../../theorems/perfect-complete-metric-cantor-injection.md).
This copy is uncountable and closed in the square, hence meets $H$. Thus
$W$ meets $\bigcap_n U_n$. $\blacksquare$

In particular $H$ is [of second category](../../theorems/baire-nonempty-implies-second-category.md).
