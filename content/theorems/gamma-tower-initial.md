---
name: 'The chain for the initial Franklin–Rajagopalan space'
kind: general
status: lean
lean: TopologyByExample.GammaTowers.canonical_recovery
---
## Statement

For the [Franklin–Rajagopalan tower](../spaces/franklin-rajagopalan-space/index.md)
$T$, put $C_i=\mathbb N\setminus T_{i+1}$ for $i<\omega_1$.
Then [$X(C)$](../families/gamma-towers/index.md) is homeomorphic
to the [initial Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md)
by the map that preserves the ordinal and integer labels.

## Proof

Strict decrease of the tower modulo finite sets gives
strict increase of the complements, with $C_i$ infinite
since it contains $T_i\setminus T_{i+1}$. The initial segments
have lifts $D_i=[0,i]\cup C_i$ in the initial space.
The [reconstruction](gamma-tower-reconstruction.md) with
these compact clopen lifts yields the given chain. Equivalently,
its interval neighbourhoods use integer cutoffs in place of
deleting arbitrary finite sets, which gives the same local bases. $\blacksquare$
