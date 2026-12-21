---
value: true
status: lean
lean: TopologyByExample.DoubleRay.Long.compactOpen
---
A homeomorphism preserves the base since it consists precisely of
the closed points. It permutes the pole pairs since these are the only
nonsingleton classes of indistinguishable points. Consequently it
permutes the caps by the same permutation $\sigma$. If its restriction
to the base is $h$, then
$$
w_i(x)\longmapsto w_{\sigma(i)}(h(x)).
$$
Indeed $w_i(x)$ is the unique point of $C_i$ specialising to $b(x)$.

Both $h$ and $\sigma$ depend continuously on the homeomorphism,
giving the permutation group the discrete topology. Restriction to
the base is continuous by testing compact subsets of the base against
bands. The permutation is detected by testing a pole in a cap.

Conversely, consider a compact-open condition $g(K)\subseteq V$.
One may replace $K$ by its saturation, which is compact since every
open set containing $K$ contains its saturation. A whole cap $C_i$ in
the saturation imposes only the condition $C_{\sigma(i)}\subseteq V$
on the permutation. Fix such a permutation. The remaining wing traces and the base trace are
[compact](coherent.md), so on these parts the condition is a finite
intersection of compact-open conditions on $h$. Thus continuity of
the group operations follows from continuity on the permutation
group and on the
[homeomorphism group of the long ray](../../theorems/locally-compact-locally-connected-t2-implies-compact-open-homeo-group.md),
since $L$ is locally compact, locally connected and Hausdorff. $\blacksquare$
