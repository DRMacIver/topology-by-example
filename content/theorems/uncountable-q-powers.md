---
name: 'An uncountable $Q$-set gives equality of two powers'
kind: general
status: lean
lean: TopologyByExample.GammaTowers.equal_powers_of_largeQ
axiom_implication:
  hypothesis: uncountable-q-set
  conclusion: continuum-power-aleph-one
---
## Statement

If [an uncountable $Q$-set exists](../axioms/uncountable-q-set.md),
then [$2^{\aleph_1}=\mathfrak c$](../axioms/continuum-power-aleph-one.md).

## Proof

Choose distinct branches $r_i$ for $i<\omega_1$ from the
$Q$-set. For every subset $A$ of $\omega_1$, its image and
the relative complement of that image are relative $G_\delta$
sets. Thus some [set of finite words](psi-branch-partitioners.md)
contains all sufficiently long prefixes of each $r_i$ with
$i\in A$ and only finitely many prefixes of every other $r_i$.
Different subsets require different sets of words.
There are countably many words, giving
$2^{\aleph_1}\le\mathfrak c$. The reverse inequality follows
from $\aleph_0\le\aleph_1$. $\blacksquare$
