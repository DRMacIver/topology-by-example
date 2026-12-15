# What happened to the other candidates?

The [collection](triples.csv) counts only triples with complete exclusions
and pair proofs. Here are the main changes of direction in the search.

## Two instructive examples

**Homogeneous, not T₁, every homeomorphism has a fixed point.** Give the
[open long ray the upper set topology](../../content/spaces/open-long-ray-upper/index.md).
The smallest neighbourhoods recover the order. The order automorphisms act
transitively, but any one of them fixes the supremum of each of its
two-sided orbits. Those orbits are countable, hence bounded. The
[Lean proof](../../lean/TopologyByExample/Spaces/OpenLongRayUpper.lean)
transfers the order argument from the usual open long ray.
T043 uses a closed point as the extra hypothesis to recover T₁ in a
homogeneous space. T044 deals with fixed points in the cofinite topology.

**Metrizable, Menger, not ω-Menger.** Under CH the
[special Luzin set](../../content/spaces/special-luzin-set/index.md)
of integer sequences has full sumset and is Rothberger. Bounding one
coordinate per round gives [ω-covers defeating every finite selection](../../content/spaces/special-luzin-set/omega-menger.md).
The same sumset makes [the square](../../content/spaces/special-luzin-square/index.md)
[non-Menger](../../content/spaces/special-luzin-square/menger.md). The
[embedding argument](../../content/theorems/ch-rothberger-real-non-menger-square.md)
and [catalogue proof](../../lean/TopologyByExample/OpenProblems/Solutions/TbeOp0145.lean)
also give a subset of the real line with this behaviour.

This example leaves room for a consistent exclusion. Indeed
[Zdomskyy, Theorem 1.1](https://arxiv.org/pdf/1806.10385#page=2)
gives the exclusion in the Miller model by productivity. The Lean work
here proves only the CH counterexample, so this triple is outside the
collection. The negative consistency direction for the underlying product
assertion is recorded at [TBE-OP-0145](../../data/open-problems/solutions/TBE-OP-0145.yaml).
T016–T018 retain several different Menger arguments.

The [question under $\mathfrak u<\mathfrak g$](../../content/problems/menger-powers-under-u-less-than-g.md)
asks whether that inequality alone suffices. The linked page gives the
equivalent product formulation. The search on 2026-12-15 included
[Zdomskyy, Question 1.2](https://arxiv.org/pdf/1806.10385#page=2),
[Szewczak, Tsaban and Zdomskyy, Problem 4.3](https://arxiv.org/pdf/1903.03170#page=13)
and searches for semifilter trichotomy, near coherence of filters and
finite powers. I found no general resolution.

## Existing spaces that ruled out first guesses

| Signed properties | Realizing space |
| --- | --- |
| Separable, σ-locally finite network, no countable network | [Everywhere doubled line](../../content/spaces/everywhere-doubled-line/index.md) |
| Separable, σ-locally finite k-network, no countable k-network | [Line with many origins](../../content/spaces/line-power-set-many-origins/index.md) |
| Pseudoradial, countable tightness, nonsequential | [Reals with a cocountable point](../../content/spaces/reals-cocountable-point/index.md) |

For the last question T013 and T021 give sufficient hypotheses for
sequentiality by bounding the cofinality of a convergent transfinite
sequence. T019 gives a countability result using a dense set and local
π-bases.

The [catalogue applications](../../lean/TopologyByExample/OpenProblems/Solutions/ForbiddenTriples.lean)
give eleven ZFC proofs. The two exclusions are TBE-OP-8860 and
TBE-OP-9483. The [biconnected group](../../content/spaces/biconnected-plane-power-group/index.md)
realizes TBE-OP-7343.

For the other eight problems Evgenii Pavlov's
[solutions using integer levels and integer sequences](../../lean/TopologyByExample/OpenProblems/Solutions/Levels.lean)
landed during the search. The awards remain with those solutions. Here are
alternative examples. The [right order topology on the integers](../../content/spaces/right-order-integers/index.md)
realizes TBE-OP-9519, 9817, 9847, 10077, 10306 and 10382. The upper set
topology on the open long ray realizes TBE-OP-10471 and 10856.

## Four further candidates

These results came after the selection. They do not contribute to the
count of 878 or its graph.

* [Simply connected aspherical spaces are weakly contractible](../../content/theorems/simply-connected-aspherical-implies-weakly-contractible.md).
  The proof deals separately with maps from the zero-sphere and the circle.
* [A CW-complex of countable extent has a countable k-network](../../content/theorems/cw-complex-countable-extent-implies-countable-k-network.md).
  [Hemicompactness](../../content/theorems/cw-complex-sigma-compact-implies-hemicompact.md)
  and [submetrizability](../../content/theorems/hemicompact-submetrizable-implies-countable-k-network.md)
  let us use countable bases on compact subspaces.
* [Compact homogeneous spaces have no cut points](../../content/theorems/compact-homogeneous-implies-no-cut-point.md).
  The proof works without an initial separation assumption.
* [Fundamental groups of Hausdorff locally orderable spaces](../../content/problems/locally-orderable-fundamental-group.md)
  are abelian by applying Pikul's classification to the union of two loop images.
  This is a literature resolution with a written argument. The first three
  results have Lean proofs.

The CW argument has [three catalogue consequences](../../lean/TopologyByExample/OpenProblems/Solutions/TripleCW.lean).
Paracompactness and the countable chain condition together give Lindelöfness,
hence countable extent. A countable k-network gives a countable network and
therefore hereditary separability. This rules out
[TBE-OP-8274](../../data/open-problems/solutions/TBE-OP-8274.yaml).
The [countable direct sum of lines](../../content/spaces/real-direct-sum/index.md)
is a hereditarily separable CW-complex which fails both the Fréchet–Urysohn
property and the Baire property, realizing
[TBE-OP-10841](../../data/open-problems/solutions/TBE-OP-10841.yaml) and
[TBE-OP-11133](../../data/open-problems/solutions/TBE-OP-11133.yaml).
The records for 8274 and 10841 waive points. Deklan Webster's solution
to 11133 landed during integration and retains its credit. Both proofs
use the same space. The proof here obtains hereditary separability from
a countable k-network and uses homogeneity to rule out the Baire property.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
