---
name: A metrizable γ-space of size $\mathfrak p$ under CH
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.GammaPair.exists_gerlitsNagy_cardinal_p
concerns:
  spaces: [cantor-set]
  properties: [metrizable]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Some subspace
of [Cantor space](../spaces/cantor-set/index.md) has cardinality
[$\mathfrak p$](../axioms/pseudo-intersection-number-continuum.md)
and satisfies [$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md).

## Proof

Every countable space satisfies $S_1(\Omega,\Gamma)$. Exhaust the space
by increasing finite subsets $F_n$. Given a sequence of open
[$\omega$-covers](gamma-and-omega-covers.md), choose from the $n$th
cover a member containing $F_n$. Each point lies in every sufficiently
late choice. A proper subset omits a point, so no one member can recur
infinitely often. The choices therefore give a $\gamma$-cover.

Now take [two $\gamma$-subspaces of Cantor space whose sum fails the
property](gamma-pair-under-ch.md). At least one of them is uncountable,
since otherwise their sum would be countable. Its cardinality lies
between $\aleph_1$ and $\mathfrak c$, both equal to $\mathfrak p$
under CH. $\blacksquare$
