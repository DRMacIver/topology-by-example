---
name: Lipham spaces
ambient:
- nondegenerate
- t1
- biconnected
- dispersion-free
properties:
- t2
- regular
- completely-regular
- normal
- perfectly-normal
- first-countable
- separable
- second-countable
- metrizable
- completely-metrizable
- lindelof
- paracompact
- baire
- has-countable-dispersion-set
- compact
- sigma-compact
- locally-connected
- homogeneous
- countable-dense-homogeneous
order: 16
sparse:
  certificate: certificates/lipham-spaces/manifest.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: complete-metric-biconnected-space
    axioms:
    - ch
  - recipe: doubled-baire-miller-set
    axioms:
    - ch
  - recipe: asymmetric-baire-miller-set
    axioms:
    - ch
  - recipe: omega-one-point-miller-set
    axioms:
    - ch
  - recipe: metric-port-bouquet-ordinal
    axioms:
    - ch
lean:
  module: TopologyByExample.Slices.LiphamSpaces.StudyClassification
  correctness: TopologyByExample.Slices.LiphamSpaces.Classification.classify_correct
  coverage: TopologyByExample.Slices.LiphamSpaces.Classification.topology_cover
  bounds: TopologyByExample.Slices.LiphamSpaces.Classification.bounds
---
This work-in-progress collection investigates nineteen properties of **Lipham spaces** —
[nondegenerate](../properties/nondegenerate.md), [T₁](../properties/t1.md),
[biconnected](../properties/biconnected.md),
[dispersion-free](../properties/dispersion-free.md) spaces — organised into five groups tracking
the incremental path toward a Polish example:

- five separation properties:
  [Hausdorff](../properties/t2.md), [regular](../properties/regular.md),
  [completely regular](../properties/completely-regular.md), [normal](../properties/normal.md) and
  [perfectly normal](../properties/perfectly-normal.md);
- five countability and metrizability properties:
  [first countable](../properties/first-countable.md), [separable](../properties/separable.md),
  [second countable](../properties/second-countable.md), [metrizable](../properties/metrizable.md)
  and [completely metrizable](../properties/completely-metrizable.md);
- four covering, category, and dispersion properties:
  [Lindelöf](../properties/lindelof.md), [paracompact](../properties/paracompact.md),
  [Baire](../properties/baire.md) and
  [has a countable dispersion set](../properties/has-countable-dispersion-set.md);
- three compactness and local-structure properties:
  [compact](../properties/compact.md), [$\sigma$-compact](../properties/sigma-compact.md) and
  [locally connected](../properties/locally-connected.md);
- two symmetry properties:
  [homogeneous](../properties/homogeneous.md) and
  [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

Every Lipham space is already connected and totally path disconnected, and none can be path
connected, arc connected, contractible, scattered, discrete, finite, linearly orderable,
embeddable in the real line, zero-dimensional, totally disconnected, or ultraconnected. Every
Polish Lipham space would be simultaneously completely metrizable, separable, perfectly normal,
paracompact, Lindelöf, Baire, non-compact, non-$\sigma$-compact, not locally connected, and would
have a countable dispersion set; studying these properties over general Lipham spaces maps the
exact obstructions and constructions along the road toward (or ruling out) a Polish example.
Implications among the nineteen studied properties restrict every Lipham space to a cover of 871
candidate combinations.

## Examples in ZFC

In ZFC, 24 of the 871 candidate combinations are currently realised:

- seventeen non-Hausdorff ultrafilter and doubled constructions spanning compactness,
  paracompactness, local connectedness, separability, Lindelöfness, homogeneity, countable dense
  homogeneity, and countable dispersion sets: the
  [free ultrafilter topology](../spaces/free-ultrafilter-topology/index.md), the
  [compactified free ultrafilter topology on $\mathbb{N}$](../spaces/compact-ultrafilter-topology/index.md),
  the [compact ultrafilter doubled Cantor space](../spaces/compact-ultrafilter-doubled-cantor/index.md)
  (compact, not locally connected), the
  [ultrafilter Cantor chain](../spaces/ultrafilter-cantor-chain/index.md)
  (paracompact, $\sigma$-compact, separable, non-compact), the
  [doubled-point ultrafilter bridge tree](../spaces/doubled-bridge-point/index.md)
  (paracompact, non-separable, non-Lindelöf), the
  [ultrafilter-attached doubled rationals](../spaces/ultrafilter-doubled-rationals/index.md)
  (separable, $\sigma$-compact, non-paracompact, not locally connected), the
  [ultrafilter-attached doubled product of Rudin's Dowker space and the rationals](../spaces/ultrafilter-doubled-rudin-rationals/index.md)
  (non-separable, non-Lindelöf, non-paracompact, not locally connected), the
  [ultrafilter closed extension of Rudin's Dowker space](../spaces/ultrafilter-rudin-dowker/index.md)
  (locally connected, separable, non-Lindelöf, non-homogeneous), the
  [ultrafilter discrete extension by $\omega_1$](../spaces/ultrafilter-discrete-extension/index.md)
  (locally connected, separable, non-Lindelöf, homogeneous, countable dense homogeneous), the
  [ultrafilter Baire extension](../spaces/ultrafilter-baire-extension/index.md)
  (locally connected, separable, Lindelöf, non-$\sigma$-compact, non-homogeneous), the
  [ultrafilter half-compact extension](../spaces/ultrafilter-half-compact-extension/index.md)
  (locally connected, separable, $\sigma$-compact, non-compact, non-homogeneous), the
  [countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$](../spaces/uniform-ultrafilter-omega1/index.md)
  (homogeneous, locally connected, non-separable, with no countable dispersion set), the
  [compactified countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$](../spaces/compact-uniform-ultrafilter-omega1/index.md)
  (compact, locally connected, non-separable, non-homogeneous), the
  [Lindelöf countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$](../spaces/lindelof-uniform-ultrafilter-omega1/index.md)
  (Lindelöf, non-$\sigma$-compact, locally connected, non-separable, non-homogeneous), the
  [$\sigma$-compact countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$](../spaces/sigma-compact-uniform-ultrafilter-omega1/index.md)
  ($\sigma$-compact, non-compact, locally connected, non-separable, non-homogeneous), the
  [non-homogeneous countably incomplete uniform ultrafilter topology on $\omega_1 \times \mathbb{N}$](../spaces/non-homogeneous-uniform-ultrafilter-omega1/index.md)
  (locally connected, non-Lindelöf, non-separable, non-homogeneous), and the
  [uniform ultrafilter doubled Cantor space](../spaces/uniform-ultrafilter-doubled-cantor/index.md)
  (non-separable, non-Lindelöf, non-paracompact, not locally connected, non-homogeneous, with no
  countable dispersion set);
- one Hausdorff, non-regular construction: the
  [ultrafilter corkscrew tree over the non-Urysohn space](../spaces/ultrafilter-corkscrew-tree-non-urysohn/index.md);
- six non-separable, non-first-countable, non-Baire, non-homogeneous ultrafilter bridge trees
  spanning the separation and paracompactness hierarchy from regular to perfectly normal and
  paracompact: the
  [bridge tree over the Tychonoff corkscrew](../spaces/bridge-tree-corkscrew/index.md)
  ($T_3 \land \neg T_{3\frac{1}{2}}$), the
  [bridge tree over the deleted Tychonoff plank](../spaces/bridge-tree-deleted-plank/index.md)
  ($T_{3\frac{1}{2}} \land \neg T_4$), the
  [bridge tree over $\omega_1$](../spaces/bridge-tree-ordinal/index.md)
  ($T_4 \land \neg T_6 \land \neg\mathrm{Para}$), the
  [bridge tree over the compact Tychonoff plank](../spaces/bridge-tree-plank/index.md)
  ($T_4 \land \neg T_6 \land \mathrm{Para}$), the
  [bridge tree over Bing's Example H](../spaces/bridge-tree-bing-h/index.md)
  ($T_6 \land \neg\mathrm{Para}$), and the
  [bridge tree over a point](../spaces/bridge-tree-point/index.md)
  ($T_6 \land \mathrm{Para}$).

Under the [continuum hypothesis](../axioms/ch.md), 5 additional candidate combinations are realised:
the [complete metric dispersion-free biconnected space](../spaces/complete-metric-biconnected-space/index.md)
(completely metrizable, non-separable, Baire, non-homogeneous, with a countable dispersion set),
the [doubled-point Baire Miller biconnected set](../spaces/doubled-baire-miller-set/index.md)
(non-Hausdorff, second countable, paracompact, Baire, non-homogeneous, non-CDH, with a countable
dispersion set), the
[asymmetric Baire Miller biconnected set](../spaces/asymmetric-baire-miller-set/index.md)
(separable, metrizable, Baire, non-completely-metrizable, non-homogeneous, non-CDH, with a
countable dispersion set), the
[$\omega_1$-multiplied-point Baire Miller biconnected set](../spaces/omega-one-point-miller-set/index.md)
(non-Hausdorff, first countable, separable, non-Lindelöf, non-paracompact, Baire, non-homogeneous,
non-CDH, with a countable dispersion set), and the
[metric port bouquet over $\omega_1$](../spaces/metric-port-bouquet-ordinal/index.md)
(completely normal, not perfectly normal, non-first-countable, non-separable, non-paracompact,
Baire, non-homogeneous, with a countable dispersion set). Together, these twenty-nine witnesses
realise both truth values of all nineteen studied properties. In addition, under
[Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
(which holds in $V = L$), the
[Polish biconnected space without a dispersion point ($V = L$)](../spaces/polish-biconnected-vl/index.md)
provides a partial-profile Polish Lipham witness (completely metrizable, separable, Baire, with a
countable dispersion set; homogeneity and countable dense homogeneity remain unsettled).

## Status of the classification

This is a work-in-progress partial classification: 24 of the 871 candidate combinations are
realised in ZFC, 5 additional candidate combinations are realised under $\mathsf{CH}$, and 842
candidate combinations remain without a checked resolution. An unresolved candidate records only
the absence of an example or refutation here, not an open problem in the literature.
