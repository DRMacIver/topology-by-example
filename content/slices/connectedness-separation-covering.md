---
name: Connectedness under separation and covering conditions
properties:
- t0
- t1
- t2
- urysohn
- functionally-hausdorff
- regular
- completely-regular
- normal
- completely-normal
- perfectly-normal
- connected
- path-connected
- arc-connected
- locally-connected
- locally-path-connected
- locally-arc-connected
- biconnected
- has-dispersion-point
- strongly-connected
- totally-path-disconnected
- totally-disconnected
- totally-separated
- zero-dimensional
- scattered
- discrete
- metrizable
- completely-metrizable
- countably-metacompact
- compact
- paracompact
order: 7
sparse:
  certificate: certificates/connectedness-separation-covering/manifest.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: compact-suslin-interval
    axioms:
    - binary-souslin-tree
  - recipe: complete-metric-biconnected-space
    axioms:
    - ch
  - recipe: diamond-scattered-interval-double-quotient
    axioms:
    - diamond
  - recipe: diamond-scattered-interval-quotient
    axioms:
    - diamond
  - recipe: filippov-disk
    axioms:
    - ch
  - recipe: indiscrete-loop-blowup(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(nyikos-arc-space)
    axioms:
    - diamond
  - recipe: indiscrete-loop-blowup(sum(compact-suslin-interval, unit-interval))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(compact-suslin-interval))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-tail-blowup(nyikos-arc-space)
    axioms:
    - diamond
  - recipe: indiscrete-tail-blowup(uniform-cone(compact-suslin-interval))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-tail-blowup(wedge(nyikos-arc-space, closed-long-ray))
    axioms:
    - diamond
  - recipe: indiscrete-tail-blowup(wedge(nyikos-arc-space, wedge(attached-dispersion-fan,
      arcless-hereditarily-decomposable-continuum)))
    axioms:
    - diamond
  - recipe: k-modified-miller-biconnected-set
    axioms:
    - ch
  - recipe: knaster-nyikos-bouquet
    axioms:
    - diamond
  - recipe: miller-arens-fort-attachment
    axioms:
    - ch
  - recipe: miller-arens-square-attachment
    axioms:
    - ch
  - recipe: miller-biconnected-set
    axioms:
    - ch
  - recipe: miller-deleted-rational-niemytzki-corkscrew-attachment
    axioms:
    - ch
  - recipe: miller-diamond-compact-attachment
    axioms:
    - diamond
  - recipe: miller-diamond-sum-attachment
    axioms:
    - diamond
  - recipe: miller-franklin-power-attachment
    axioms:
    - ch
  - recipe: miller-mad-psi-attachment
    axioms:
    - ch
  - recipe: miller-nyikos-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-cantor-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-corkscrew-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-deleted-corkscrew-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-non-urysohn-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-rational-k-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-sorgenfrey-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-two-limit-blowup
    axioms:
    - diamond
  - recipe: miller-nyikos-urysohn-blowup
    axioms:
    - diamond
  - recipe: miller-rational-niemytzki-corkscrew-attachment
    axioms:
    - ch
  - recipe: miller-scott-arens-attachment
    axioms:
    - ch
  - recipe: miller-stone-cech-naturals-attachment
    axioms:
    - ch
  - recipe: miller-todorcevic-strong-s-attachment
    axioms:
    - ch
  - recipe: miller-two-limit-attachment
    axioms:
    - ch
  - recipe: miller-two-limit-mad-psi
    axioms:
    - ch
  - recipe: nyikos-arc-space
    axioms:
    - diamond
  - recipe: nyikos-bernstein-space
    axioms:
    - diamond
  - recipe: nyikos-diamond-dowker
    axioms:
    - diamond
  - recipe: product(compact-suslin-interval, unit-interval)
    axioms:
    - binary-souslin-tree
  - recipe: product(nyikos-arc-space, discrete-naturals)
    axioms:
    - diamond
  - recipe: product(nyikos-arc-space, indiscrete-pair)
    axioms:
    - diamond
  - recipe: product(nyikos-bernstein-space, discrete-naturals)
    axioms:
    - diamond
  - recipe: sum(compact-suslin-interval, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: sum(compact-suslin-interval, unit-interval)
    axioms:
    - binary-souslin-tree
  - recipe: sum(diamond-scattered-interval-double-quotient, deleted-tychonoff-plank)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, mysior-space)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, omega-one)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, sum(deleted-tychonoff-plank,
      nyikos-diamond-dowker))
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, sum(mysior-space, nyikos-diamond-dowker))
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, sum(tychonoff-plank, nyikos-diamond-dowker))
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-double-quotient, tychonoff-plank)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-quotient, deleted-tychonoff-plank)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-quotient, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-quotient, omega-one)
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-quotient, sum(tychonoff-plank, nyikos-diamond-dowker))
    axioms:
    - diamond
  - recipe: sum(diamond-scattered-interval-quotient, tychonoff-plank)
    axioms:
    - diamond
  - recipe: sum(dieudonne-plank, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(double-pointed-reals, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(erdos-norm-extension, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(erdos-space, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(filippov-disk, unit-interval)
    axioms:
    - ch
  - recipe: sum(mysior-plane, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(nyikos-arc-space, product(closed-long-ray, discrete-naturals))
    axioms:
    - diamond
  - recipe: sum(nyikos-arc-space, sum(closed-long-ray, indiscrete-naturals))
    axioms:
    - diamond
  - recipe: sum(nyikos-arc-space, sum(indiscrete-naturals, long-line))
    axioms:
    - diamond
  - recipe: sum(nyikos-arc-space, sum(indiscrete-reals, long-line))
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, odd-even)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, plane)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, pseudo-arc)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, rationals)
    axioms:
    - diamond
  - recipe: sum(suslin-line, suslin-line)
    axioms:
    - binary-souslin-tree
  - recipe: suslin-cantor-cone
    axioms:
    - binary-souslin-tree
  - recipe: suslin-line
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: wedge(knaster-nyikos-bouquet, rationals-open-extension)
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, closed-long-ray)
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-loop-blowup(closed-ray-bounded-rationals))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-loop-blowup(open-extension(product(closed-infinite-broom,
      indiscrete-reals))))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-loop-blowup(open-extension(product(long-circle,
      indiscrete-naturals))))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-loop-blowup(rationals-open-extension))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-loop-blowup(right-order-unit-interval))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-tail-blowup(long-circle))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, indiscrete-tail-blowup(open-extension(product(long-circle,
      indiscrete-naturals))))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, long-circle)
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, uniform-cone(product(bernstein-connected-set,
      indiscrete-naturals)))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(attached-dispersion-fan, arcless-hereditarily-decomposable-continuum))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(closed-extension(closed-ray-bounded-rationals),
      long-circle))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(closed-extension(closed-ray-bounded-rationals),
      long-line))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(closed-long-ray, arcless-hereditarily-decomposable-continuum))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(closed-ray-bounded-rationals, bernstein-connected-set))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(indiscrete-loop-blowup(closed-long-ray),
      arcless-hereditarily-decomposable-continuum))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(indiscrete-loop-blowup(long-circle), uniform-cone(sum(double-arrow,
      arcless-hereditarily-decomposable-continuum))))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(indiscrete-pair-open-extension, bernstein-connected-set))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(indiscrete-tail-blowup(long-circle), indiscrete-tail-blowup(closed-infinite-broom)))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(long-circle, uniform-cone(sum(double-arrow,
      arcless-hereditarily-decomposable-continuum))))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(open-extension(butterfly-space), long-line))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(open-extension(closed-infinite-broom), long-circle))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(open-extension(countable-power(double-pointed-reals)),
      long-line))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(open-extension(long-circle), long-circle))
    axioms:
    - diamond
  - recipe: wedge(nyikos-arc-space, wedge(open-extension(rationals-open-extension),
      long-circle))
    axioms:
    - diamond
  - recipe: wedge(nyikos-bernstein-space, wedge(lexicographic-hilbert-cube, arcless-hereditarily-decomposable-continuum))
    axioms:
    - diamond
  - recipe: wedge(sierpinski-circle, nyikos-arc-space)
    axioms:
    - diamond
  - recipe: wedge(suslin-line, arcless-hereditarily-decomposable-continuum)
    axioms:
    - binary-souslin-tree
lean:
  module: TopologyByExample.Slices.ConnectednessSeparationCovering.StudyClassification
  correctness: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.classify_correct
  coverage: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.topology_cover
  bounds: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.bounds
---
This study considers thirty properties together, organised into five groups:

- ten separation properties: [T₀](../properties/t0.md), [T₁](../properties/t1.md),
  [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md),
  [functionally Hausdorff](../properties/functionally-hausdorff.md),
  [regular](../properties/regular.md), [completely regular](../properties/completely-regular.md),
  [normal](../properties/normal.md), [completely normal](../properties/completely-normal.md) and
  [perfectly normal](../properties/perfectly-normal.md);
- six global and local connectedness properties: [connected](../properties/connected.md),
  [path connected](../properties/path-connected.md), [arc connected](../properties/arc-connected.md),
  [locally connected](../properties/locally-connected.md),
  [locally path connected](../properties/locally-path-connected.md) and
  [locally arc connected](../properties/locally-arc-connected.md);
- three stronger forms of connectedness: [biconnected](../properties/biconnected.md),
  [having a dispersion point](../properties/has-dispersion-point.md) and
  [strongly connected](../properties/strongly-connected.md);
- six disconnectedness and discreteness properties:
  [totally path disconnected](../properties/totally-path-disconnected.md),
  [totally disconnected](../properties/totally-disconnected.md),
  [totally separated](../properties/totally-separated.md),
  [zero-dimensional](../properties/zero-dimensional.md), [scattered](../properties/scattered.md)
  and [discrete](../properties/discrete.md);
- five metrizability, compactness and covering properties: [metrizable](../properties/metrizable.md),
  [completely metrizable](../properties/completely-metrizable.md),
  [countably metacompact](../properties/countably-metacompact.md),
  [compact](../properties/compact.md) and [paracompact](../properties/paracompact.md).

Connectedness and disconnectedness can behave very differently even under strong separation,
compactness or covering hypotheses. The study investigates which of the
$2^{30} = 1\,073\,741\,824$ combinations of these thirty properties occur in a topological space.

## Implications and the candidate cover

Beyond the hierarchies within each group, many theorems link properties across groups.
Separation axioms sharpen connectedness and constrain biconnected spaces:
[Hausdorff path connected spaces are arc connected](../theorems/hausdorff-path-connected-implies-arc-connected.md),
[Hausdorff locally path connected spaces are locally arc connected](../theorems/hausdorff-locally-path-connected-implies-locally-arc-connected.md),
[T₁ biconnected spaces are totally path disconnected](../theorems/t1-biconnected-implies-totally-path-disconnected.md),
[non-T₁ dispersion-free biconnected spaces are finite](../theorems/not-t1-biconnected-not-dispersion-implies-finite.md)
and
[T₁ spaces with a dispersion point are totally path disconnected](../theorems/t1-dispersion-point-implies-totally-path-disconnected.md).
Local structure also interacts strongly with biconnectedness and disconnectedness:
[locally connected biconnected spaces are strongly connected](../theorems/biconnected-locally-connected-implies-strongly-connected.md),
[path connected biconnected spaces are strongly connected](../theorems/biconnected-path-connected-implies-strongly-connected.md),
[locally arc connected biconnected spaces are discrete](../theorems/biconnected-locally-arc-connected-implies-discrete.md)
and
[T₁ locally connected biconnected spaces are hyperconnected](../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md);
likewise,
[connected, totally disconnected spaces are discrete](../theorems/connected-totally-disconnected-implies-discrete.md),
[locally connected, totally disconnected spaces are discrete](../theorems/locally-connected-totally-disconnected-implies-discrete.md)
and
[totally path disconnected, locally path connected spaces are discrete](../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).
Metrizability, compactness and covering conditions impose further constraints:
[compact spaces are paracompact](../theorems/compact-implies-paracompact.md),
[paracompact Hausdorff spaces are normal](../theorems/paracompact-t2-implies-normal.md),
[paracompact Hausdorff scattered spaces are zero-dimensional](../theorems/paracompact-t2-scattered-implies-zero-dimensional.md),
[normal paracompact connected scattered spaces are strongly connected](../theorems/normal-paracompact-connected-scattered-implies-strongly-connected.md),
[compact connected scattered spaces are strongly connected](../theorems/compact-connected-scattered-implies-strongly-connected.md),
[compact normal biconnected spaces are strongly connected](../theorems/compact-normal-biconnected-implies-strongly-connected.md),
[paracompact scattered spaces with a dispersion point are compact](../theorems/paracompact-scattered-dispersion-point-implies-compact.md),
[completely metrizable locally connected spaces are locally path connected](../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md),
[scattered metrizable spaces are completely metrizable](../theorems/scattered-metrizable-implies-completely-metrizable.md)
and [zero-dimensional](../theorems/scattered-metrizable-implies-zero-dimensional.md),
and every perfectly normal space is countably metacompact, since
[perfectly normal spaces are countably paracompact](../theorems/perfectly-normal-implies-countably-paracompact.md)
and
[countably paracompact spaces are countably metacompact](../theorems/countably-paracompact-implies-countably-metacompact.md).
Since [metrizable spaces are perfectly normal](../theorems/metrizable-implies-perfectly-normal.md),
every metrizable space is paracompact and countably metacompact as well.

Together, the implications among these properties rule out 1,073,740,357 of the 1,073,741,824
combinations, leaving a cover of 1,467 candidate combinations. Every topological space has one of
these 1,467 combinations. Belonging to this candidate cover is necessary for a combination to occur,
but not by itself sufficient: a candidate combination may still be impossible, or may require
axioms beyond ZFC.

## Examples and conditional results

Unlike the smaller studies, no single binary operation preserves all thirty properties:
for example, a [disjoint sum](../operators/sum.md) of two nonempty spaces is
[never connected](../theorems/sum-not-connected.md). The examples below are therefore built from
individual spaces by several constructions, including [disjoint sums](../operators/sum.md),
[binary products](../operators/product.md), [open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md),
[countable powers](../operators/countable-power.md),
[one-point compactifications](../operators/one-point-compactification.md),
[uniform-height cones](../operators/uniform-cone.md),
[pathless cones](../operators/pathless-cone.md),
[closed-point wedge sums](../operators/wedge.md),
[indiscrete tail blow-ups](../operators/indiscrete-tail-blowup.md) and
[indiscrete loop blow-ups](../operators/indiscrete-loop-blowup.md). Each example realises its indicated
combination exactly, including every stated failure.

In ZFC, 1,362 of the 1,467 candidate combinations are realised by the examples listed below. The
number of combinations occurring in ZFC therefore lies between 1,362 and 1,467.

Two of these non-paracompact, non-Hausdorff biconnected combinations differ only in countable
metacompactness: the ultrafilter attachment of the punctured Knaster–Kuratowski fan
[with a point](../spaces/ultrafilter-attachment-punctured-fan-point/index.md) is countably
metacompact, whereas the attachment
[with a power of the natural numbers](../spaces/ultrafilter-attachment-punctured-fan-naturals-power/index.md)
fails countable metacompactness.

One hundred and five further candidate combinations are realised under additional set-theoretic
assumptions:

- seventy-seven under [the diamond principle](../axioms/diamond.md) $\diamondsuit$, built from
  [Nyikos's diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md),
  [Nyikos's arc space](../spaces/nyikos-arc-space/index.md),
  [Nyikos's Bernstein space](../spaces/nyikos-bernstein-space/index.md),
  [the Knaster–Nyikos bouquet](../spaces/knaster-nyikos-bouquet/index.md), the
  [diamond scattered interval single-fibre](../spaces/diamond-scattered-interval-quotient/index.md)
  and [double-fibre](../spaces/diamond-scattered-interval-double-quotient/index.md) quotients, and
  separable-fibre attachments and cone blow-ups of
  [Miller's biconnected set](../spaces/miller-biconnected-set/index.md), together with disjoint
  sums, binary products, closed-point wedge sums and indiscrete blow-ups formed with ZFC spaces;
- fifteen under [the continuum hypothesis](../axioms/ch.md), built from
  [Miller's biconnected set](../spaces/miller-biconnected-set/index.md), its
  [K-modification](../spaces/k-modified-miller-biconnected-set/index.md), separable-fibre point
  attachments of Miller's set (including
  [the Miller attachment of the Stone–Čech compactification of the natural numbers](../spaces/miller-stone-cech-naturals-attachment/index.md)
  and [the Miller attachment of Todorčević's strong S-space](../spaces/miller-todorcevic-strong-s-attachment/index.md)),
  [the complete metric dispersion-free biconnected space](../spaces/complete-metric-biconnected-space/index.md),
  and [Filippov's disk](../spaces/filippov-disk/index.md);
- thirteen under [the existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md),
  built from [a nowhere-separable Suslin line](../spaces/suslin-line/index.md),
  [the compact Suslin interval](../spaces/compact-suslin-interval/index.md) and
  [the Cantor cone with Suslin height](../spaces/suslin-cantor-cone/index.md), together with
  disjoint sums, binary products, closed-point wedge sums, uniform-height cones and indiscrete
  blow-ups formed with ZFC spaces.

Each conditional example below states the additional assumption it uses. Such examples do not
establish existence in ZFC or independence from ZFC.

## Status of the classification

Every one of the 1,467 candidate combinations is realised either in ZFC (1,362 combinations) or
under an explicit set-theoretic assumption beyond ZFC (105 combinations). No candidate combination
remains unresolved, though removing the additional set-theoretic assumptions for the 105
conditional combinations — or establishing their independence from ZFC — remains open.
