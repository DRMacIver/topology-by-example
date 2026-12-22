---
name: Four-universe separation of Cichoń’s category invariants and Luzin and Sierpiński sets
kind: general
status: lean
lean: TopologyByExample.Forcing.four_universes_cichon_separation
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5 and §11
- source: kunen-1980-independence-proofs
  locator: Chapter VII, §5–§6 and Chapter VIII, §6
---
## Statement

There exist four countable transitive models of $\mathrm{ZFC}$ realising all four Boolean combinations of the pairs $(\mathrm{cov}(\mathcal{M}) = \aleph_1,\; \mathrm{non}(\mathcal{M}) = \aleph_1)$ and $(\text{a Sierpiński set exists},\; \text{a Luzin set exists})$:

* a model in which $\mathrm{cov}(\mathcal{M}) = \aleph_1$, $\mathrm{non}(\mathcal{M}) = \aleph_1$, a Sierpiński set exists, and a Luzin set exists;
* a model in which $\mathrm{cov}(\mathcal{M}) > \aleph_1$, $\mathrm{non}(\mathcal{M}) = \aleph_1$, no Sierpiński set exists, and a Luzin set exists;
* a model in which $\mathrm{cov}(\mathcal{M}) = \aleph_1$, $\mathrm{non}(\mathcal{M}) > \aleph_1$, a Sierpiński set exists, and no Luzin set exists;
* a model in which $\mathrm{cov}(\mathcal{M}) > \aleph_1$, $\mathrm{non}(\mathcal{M}) > \aleph_1$, no Sierpiński set exists, and no Luzin set exists.

## Proof

*Constructible model ($V = L$).* In a countable transitive model of $\mathrm{ZFC} + \mathrm{CH}$, both [a Luzin set](ch-implies-exists-luzin-set.md) and [a Sierpiński set](ch-implies-exists-sierpinski-set.md) exist by transfinite recursion along $\omega_1$, and consequently [$\mathrm{non}(\mathcal{M}) = \aleph_1$](exists-luzin-set-implies-meagre-uniformity-aleph-one.md) and [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](exists-sierpinski-set-implies-meagre-covering-aleph-one.md).

*Cohen model ($L[\mathrm{Add}(\omega, \omega_2)]$).* Forcing over a countable transitive model of $\mathrm{CH}$ with $\mathrm{Add}(\omega, \omega_2)$ preserves cardinals by the countable chain condition. Any family of $\aleph_1$ Borel codes for meagre sets has support of size at most $\aleph_1$, so every Cohen real at a coordinate outside that support escapes all of them, giving $\mathrm{cov}(\mathcal{M}) > \aleph_1$ and hence no Sierpiński set. On the other hand, the first $\omega_1$ Cohen reals form a Luzin set in the extension because every single Borel code for a meagre set has countable support, so only countably many of those $\omega_1$ Cohen reals can lie in it; hence $\mathrm{non}(\mathcal{M}) = \aleph_1$.

*Random model ($L[\mathrm{Random}(\omega_2)]$).* Forcing over a countable transitive model of $\mathrm{CH}$ with the measure algebra $\mathrm{Random}(\omega_2)$ preserves cardinals by the countable chain condition. Any single Borel code for a Lebesgue-null set has countable support, so every random real outside that countable support avoids it; thus the first $\omega_1$ random reals form a Sierpiński set in the extension, which also forces $\mathrm{cov}(\mathcal{M}) = \aleph_1$. Conversely, any set of $\aleph_1$ reals in the extension has support of size at most $\aleph_1$, and picking a random real $r$ outside that support yields a Rothberger-type meagre set coded from $r$ covering all $\aleph_1$ reals, giving $\mathrm{non}(\mathcal{M}) > \aleph_1$ and hence no Luzin set.

*Martin’s axiom model ($\mathsf{MA}(\aleph_1)$).* In a countable transitive model of $\mathrm{ZFC} + \mathsf{MA}(\aleph_1)$ obtained by a length-$\omega_2$ finite-support ccc iteration, [$\mathsf{MA}(\aleph_1)$ implies $\mathrm{cov}(\mathcal{M}) > \aleph_1$](martins-axiom-aleph-one-implies-not-meagre-covering-aleph-one.md) and [$\mathfrak{b} > \aleph_1$](martins-axiom-aleph-one-implies-not-bounding-number-aleph-one.md); since $\mathrm{non}(\mathcal{M}) = \aleph_1$ implies $\mathfrak{b} = \aleph_1$, we also have $\mathrm{non}(\mathcal{M}) > \aleph_1$, ruling out both Luzin sets and Sierpiński sets. $\blacksquare$
