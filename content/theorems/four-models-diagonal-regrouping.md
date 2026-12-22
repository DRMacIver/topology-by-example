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

There are four countable transitive models of $\mathrm{ZFC}$ with the same values of the [continuum](../axioms/continuum-aleph-two.md), the [power of $\aleph_1$](../axioms/continuum-power-aleph-one.md), and the [bounding](../axioms/bounding-number-aleph-one.md), [splitting](../axioms/splitting-number-aleph-one.md) and [tower](../axioms/tower-number-aleph-one.md) numbers,
$$
2^{\aleph_1}=\mathfrak c=\aleph_2,\qquad
\mathfrak b=\mathfrak s=\mathfrak t=\aleph_1.
$$
In each, the [continuum hypothesis](../axioms/ch.md) fails, [$2^{\mathfrak c}<\aleph_\omega$](../axioms/power-continuum-at-least-aleph-omega.md), and a [normal binary Souslin tree](../axioms/binary-souslin-tree.md) exists.

The four models realise the following combinations of the [covering](../axioms/meagre-covering-aleph-one.md) and [uniformity](../axioms/meagre-uniformity-aleph-one.md) numbers for the meagre ideal, the [dominating number](../axioms/dominating-number-aleph-one.md), and the existence of [Luzin](../axioms/exists-luzin-set.md) and [Sierpiński](../axioms/exists-sierpinski-set.md) sets.

| Model | $\mathrm{cov}(\mathcal M)$ | $\mathrm{non}(\mathcal M)$ | $\mathfrak d$ | Luzin set | Sierpiński set |
|---|---|---|---|---|---|
| Cohen | $\aleph_2$ | $\aleph_1$ | $\aleph_2$ | Yes | No |
| Random | $\aleph_1$ | $\aleph_2$ | $\aleph_1$ | No | Yes |
| Finite-support iterated random | $\aleph_2$ | $\aleph_2$ | $\aleph_2$ | No | No |
| Iterated Sacks | $\aleph_1$ | $\aleph_1$ | $\aleph_1$ | Yes | Yes |

## Proof

All three cardinal characteristics in the table lie between $\aleph_1$ and $\mathfrak c$, so when $\mathfrak c=\aleph_2$ it suffices to decide which equal $\aleph_1$.

Work over a countable transitive model of $\mathrm{ZFC}+\mathrm{GCH}+\diamondsuit$. It contains a [normal binary Souslin tree](diamond-implies-binary-souslin-tree.md).

For the first two models add $\aleph_2$ Cohen reals or $\aleph_2$ random reals as in the [four-universe separation theorem](four-universes-cichon-separation.md). This gives the two category invariants and the assertions about Luzin and Sierpiński sets. Both forcings have the countable chain condition even in product with the Souslin tree, so preserve the tree. Both have presentations of size $\aleph_2$. Counting nice names gives at most $\aleph_2$ subsets of $\omega_1$ and at most $\aleph_3$ subsets of $\omega_2$. The new reals therefore give $2^{\aleph_1}=\mathfrak c=\aleph_2$ and $2^{\mathfrak c}<\aleph_\omega$.

*In the Cohen extension*, $\mathrm{cov}(\mathcal M)\le\mathfrak d$ gives $\mathfrak d=\aleph_2$. Every name for a real can be taken to use only countably many coordinates. The forcing on these coordinates is countable. For a name for a function, enumerate all pairs of a condition and a lower bound on the input. For each pair choose a fresh input above the bound and an extension deciding the value there. A ground-model function exceeding each chosen value at its input escapes eventual domination by the named function. For a name for an infinite subset of $\mathbb N$, instead choose two fresh integers above the bound forced into the subset by a common extension. Put one in a ground-model set and leave the other out. Density gives a splitting set. Thus the old functions remain unbounded and the old infinite subsets of $\mathbb N$ form a splitting family.

*In the random extension*, the old functions remain dominating. Indeed, for a name for a function choose a ground-model bound at input $n$ exceeded with probability at most $2^{-n-1}$. Almost surely only finitely many bounds are exceeded, so $\mathfrak d=\aleph_1$. Hence [$\mathfrak b=\aleph_1$](dominating-number-aleph-one-implies-bounding-number-aleph-one.md) and [$\mathfrak s=\aleph_1$](dominating-number-aleph-one-implies-splitting-number-aleph-one.md). In both extensions $\aleph_1\le\mathfrak t\le\mathfrak b$ gives $\mathfrak t=\aleph_1$.

The [finite-support iteration of random forcing](fs-iterated-random-model.md) and the [countable-support iteration of Sacks forcing](sacks-model.md), each of length $\omega_2$, give the last two models with all the stated properties. $\blacksquare$
