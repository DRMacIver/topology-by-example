---
value: true
status: lean
lean: TopologyByExample.AlexandroffPlank.baireSpace
---
The product $P$ is compact and Hausdorff, so it is a Baire space, by the Baire category theorem.
The identity map from $X$ to $P$ is continuous and surjective. Every nonempty open set $W$ of $X$
contains a nonempty open set of $P$: if $W$ contains a point $z \ne c$, it is a neighbourhood of
$z$ in $P$, so its interior in $P$ is nonempty; if $W$ contains $c$, it contains some
$U(\alpha, n)$, and so the open set $\{(s, y) : \alpha < s \le \omega_1,\ 0 < y < 1/n\}$ of $P$,
which is nonempty. So $X$ is a Baire space, by the theorem on
[spaces mapping onto a Baire space so that nonempty open sets contain preimages of nonempty open sets](../../theorems/baire-continuous-surjection.md).
$\blacksquare$
