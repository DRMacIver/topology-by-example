---
name: 'Every $W$-space that is a $k_3$-space is sober'
kind: implication
hypotheses: [k3-space, w-space]
conclusion: sober
status: lean
lean: TopologyByExample.CompactTests.KThree.sober_of_wSpace
---
## Statement

A [$k_3$-space](../properties/k3-space.md) that is a
[$W$-space](../properties/w-space.md) is [sober](../properties/sober.md).

## Proof

Take two points $a,b$ of an irreducible closed set $F$.
There is a [sequence in $F$](w-space-irreducible-simultaneous-limits.md)
which converges to both points and to every one of its terms.

Its range is Noetherian. Given a relatively open cover of a nonempty
subset $A$ of the range, choose a member containing some $x\in A$.
Write that member as $A\cap U$ with $U$ open in the ambient space.
Convergence to $x$ leaves only finitely many terms outside $U$, so
only finitely many points of $A$ remain to be covered.

The [range is therefore finite](k3-space-noetherian-subspaces.md).
Since the space is [$T_1$](k3-space-implies-t1.md), a convergent
sequence with finite range is eventually equal to its limit. Thus
$a=b$, so $F$ is a singleton and has a unique generic point.
$\blacksquare$
