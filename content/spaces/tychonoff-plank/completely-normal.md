---
value: false
status: lean
lean: TopologyByExample.TychonoffPlank.not_completelyNormalSpace
---
The deleted plank $T \setminus \{(\omega_1, \omega)\}$ is a subspace of $T$, and
[it is not normal](results/deleted-plank-not-normal.md). If $T$ were completely normal,
the deleted plank would be completely normal, since
[subspaces of completely normal spaces are completely normal](../../theorems/subspace-completely-normal.md),
and therefore normal, since
[completely normal spaces are normal](../../theorems/completely-normal-implies-normal.md).
So $T$ is not completely normal. $\blacksquare$

Alternatively, $[0, \omega_1]$ is
[not perfectly normal](../../theorems/one-point-compactification-perfectly-normal.md),
because [the first uncountable ordinal is not perfectly normal](../omega-one/perfectly-normal.md),
and in $[0, \omega]$ the natural numbers form a sequence converging to $\omega$ with no
term equal to $\omega$. So $T$ is not completely normal by the theorem that
[the product of a space that is not perfectly normal with a space with a nontrivial convergent sequence is not completely normal](../../theorems/katetov-product-not-completely-normal.md).
