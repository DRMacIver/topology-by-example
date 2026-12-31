---
value: true
status: lean
lean: TopologyByExample.SeifertTorus.trivialFirst
---
By the [degree-one Hurewicz isomorphism](../../theorems/degree-one-hurewicz.md)
it suffices to show that every homomorphism from the
[fundamental group](results/fundamental-group.md) $L\rtimes_\rho\Gamma$
to an abelian group is trivial. It kills $\Gamma$ because the
[first homology of $M$ vanishes](../eighty-vertex-order-complex/trivial-first-homology.md).

Conjugation by $a$ shifts every coordinate one place. In additive
notation all differences $e_{i+1}-e_i$, with indices taken modulo
seven, therefore have the same image $d$. Conjugation by $a^2b$
takes $e_1-e_0$ to $e_2-e_0$, giving $d=2d$ and hence $d=0$.
Every $e_i-e_0$ is a sum of consecutive differences, and each
$\ell\in L$ equals $\sum_i\ell_i(e_i-e_0)$. Thus the map kills
$L$ as well. $\blacksquare$
