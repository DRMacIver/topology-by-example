---
name: Four-model diagonal regrouping of category invariants
kind: general
status: lean
lean: TopologyByExample.Forcing.four_models_diagonal_regrouping
references:
  - source: blass-2003-combinatorial-cardinal
    locator: '§11.1, §11.3–§11.5, and §11.10, Table 4, pp. 80–92'
    note: 'Cohen, random, finite-support iterated, and iterated Sacks models for the four corners of $(\mathrm{cov}(\mathcal{M}),\, \mathrm{non}(\mathcal{M}))$.'
  - source: kunen-1980-independence-proofs
    locator: 'Chapter VII, §5 and Exercise H10; Chapter VIII, §2 and §5'
    note: 'Cohen extensions, cardinal arithmetic, finite-support ccc iterations, and preservation of Souslin trees.'
---
## Statement

There exist four countable transitive models of $\mathrm{ZFC}$, all satisfying the negation of the [continuum hypothesis](../axioms/ch.md), [$\mathfrak{c} = \aleph_2$](../axioms/continuum-aleph-two.md), [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md), [$\mathfrak{t} = \aleph_1$](../axioms/tower-number-aleph-one.md), and the existence of a [normal binary Souslin tree](../axioms/binary-souslin-tree.md), that realise all four Boolean combinations of [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](../axioms/meagre-covering-aleph-one.md) and [$\mathrm{non}(\mathcal{M}) = \aleph_1$](../axioms/meagre-uniformity-aleph-one.md) paired with the matching existence patterns of [Luzin](../axioms/exists-luzin-set.md) and [Sierpiński](../axioms/exists-sierpinski-set.md) sets:

* a model in which $\mathrm{cov}(\mathcal{M}) > \aleph_1$, $\mathrm{non}(\mathcal{M}) = \aleph_1$, a Luzin set exists, and no Sierpiński set exists;
* a model in which $\mathrm{cov}(\mathcal{M}) = \aleph_1$, $\mathrm{non}(\mathcal{M}) > \aleph_1$, no Luzin set exists, and a Sierpiński set exists;
* a model in which $\mathrm{cov}(\mathcal{M}) > \aleph_1$, $\mathrm{non}(\mathcal{M}) > \aleph_1$, no Luzin set exists, and no Sierpiński set exists;
* a model in which $\mathrm{cov}(\mathcal{M}) = \aleph_1$, $\mathrm{non}(\mathcal{M}) = \aleph_1$, a Luzin set exists, and a Sierpiński set exists.

## Proof

We combine four forcing extensions over a countable transitive model of $\mathrm{ZFC} + \mathrm{GCH} + \diamondsuit$ (which contains a normal binary Souslin tree $T$ by [$\diamondsuit$ implies a binary Souslin tree exists](diamond-implies-binary-souslin-tree.md)):

1. *Cohen model ($L[\mathrm{Add}(\omega, \omega_2)]$).* Adding $\aleph_2$ Cohen reals has the ccc (indeed $\mathrm{Add}(\omega, \omega_2)$ is productively ccc with every ccc poset, preserving $T$), sets $\mathfrak{c} = \aleph_2$ (hence $\neg\mathrm{CH}$), keeps $\mathbb{N}^{\mathbb{N}} \cap L$ unbounded by countable support of real names (giving $\mathfrak{b} = \aleph_1$ and hence $\mathfrak{t} = \aleph_1$ via $\aleph_1 \le \mathfrak{t} \le \mathfrak{b}$), and as in the [four-universe separation theorem](four-universes-cichon-separation.md) yields $\mathrm{cov}(\mathcal{M}) > \aleph_1$, $\mathrm{non}(\mathcal{M}) = \aleph_1$, a Luzin set, and no Sierpiński set.
2. *Random model ($L[\mathrm{Random}(\omega_2)]$).* Adding $\aleph_2$ random reals via the measure algebra is productively ccc with every ccc poset (preserving cardinals and $T$), sets $\mathfrak{c} = \aleph_2$ (hence $\neg\mathrm{CH}$), is $\omega^\omega$-bounding so $\mathbb{N}^{\mathbb{N}} \cap L$ remains dominating (giving $\mathfrak{b} = \aleph_1$ and hence $\mathfrak{t} = \aleph_1$), and as in the [four-universe separation theorem](four-universes-cichon-separation.md) yields $\mathrm{cov}(\mathcal{M}) = \aleph_1$, $\mathrm{non}(\mathcal{M}) > \aleph_1$, no Luzin set, and a Sierpiński set.
3. *Finite-support iterated random forcing model.* The [finite-support iterated random forcing model](fs-iterated-random-model.md) retains $\neg\mathrm{CH}$, $\mathfrak{c} = \aleph_2$, $\mathfrak{b} = \aleph_1$, $\mathfrak{t} = \aleph_1$, and a normal binary Souslin tree, while achieving $\mathrm{cov}(\mathcal{M}) > \aleph_1$, $\mathrm{non}(\mathcal{M}) > \aleph_1$, no Luzin set, and no Sierpiński set.
4. *Iterated Sacks forcing model.* The [iterated Sacks forcing model](sacks-model.md) retains $\neg\mathrm{CH}$, $\mathfrak{c} = \aleph_2$, $\mathfrak{b} = \aleph_1$, $\mathfrak{t} = \aleph_1$, and a normal binary Souslin tree, while achieving $\mathrm{cov}(\mathcal{M}) = \aleph_1$, $\mathrm{non}(\mathcal{M}) = \aleph_1$, a Luzin set, and a Sierpiński set. $\blacksquare$
