---
value: true
status: lean
lean: TopologyByExample.EarringTorus.FiniteBase.semiContractible
---
Use the [deformation of the pinched earring](../earring-torus/semilocally-contractible.md).
Rotate each sheet through the pinch while twisting the collar, then
shrink the collar and undo the twist. The formulas on the three
summands use only the attaching loop. They descend to continuous
homotopies since product with the compact interval preserves quotient
maps. The final map is $p$ followed by inclusion of $K$.

Each $p(x)$ has a [contractible open neighbourhood](../../theorems/alexandrov-implies-locally-contractible.md)
$U$ in $K$. The deformation on $p^{-1}(U)$ ends in $U$, so following
it by a contraction of $U$ contracts this neighbourhood of $x$ in
the whole space. $\blacksquare$
