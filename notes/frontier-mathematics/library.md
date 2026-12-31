# Library guide

[Mathematical notes](README.md) · [Spaces](#spaces) · [Additional properties](#additional-properties) · [Theorems](#theorems) · [Definitions](#definitions)

These are the contributions to the library from this investigation. The sections follow the Lean modules. Each module link opens the source, and each mathematical link opens the corresponding article or property proof. The entries are a record of this work, so they may cover only part of a space's known properties.

## Spaces

The following six modules introduce 26 spaces. “Fails” refers to a proof of the negated property, with the same conventions on separation as the linked definition.

### [Bridged real lines (alternating lines)](../../lean/TopologyByExample/Spaces/BridgedRealLines.lean)

#### [Dense bridged real line](../../content/spaces/dense-bridged-real-line/index.md)

- Holds · [Cardinality equal to $2^{\mathfrak c}$](../../content/spaces/dense-bridged-real-line/cardinality-2-to-c.md) · [Has countable $\pi$-weight](../../content/spaces/dense-bridged-real-line/countable-pi-weight.md) · [Locally 1-Euclidean](../../content/spaces/dense-bridged-real-line/locally-one-euclidean.md) · [Separable](../../content/spaces/dense-bridged-real-line/separable.md) · [Strongly connected](../../content/spaces/dense-bridged-real-line/strongly-connected.md) · [T₁](../../content/spaces/dense-bridged-real-line/t1.md)
- Fails · [Hausdorff](../../content/spaces/dense-bridged-real-line/t2.md)

#### [Huge bridged real lines](../../content/spaces/huge-bridged-real-lines/index.md)

- Holds · [Locally 1-Euclidean](../../content/spaces/huge-bridged-real-lines/locally-one-euclidean.md) · [Path connected](../../content/spaces/huge-bridged-real-lines/path-connected.md) · [Strongly connected](../../content/spaces/huge-bridged-real-lines/strongly-connected.md) · [T₁](../../content/spaces/huge-bridged-real-lines/t1.md)
- Fails · [Cardinality at most $2^{\mathfrak{c}}$](../../content/spaces/huge-bridged-real-lines/cardinality-at-most-2-to-c.md) · [Countable chain condition](../../content/spaces/huge-bridged-real-lines/countable-chain-condition.md) · [Hausdorff](../../content/spaces/huge-bridged-real-lines/t2.md)

#### [Uncountable sum of bridged real lines](../../content/spaces/uncountable-sum-bridged-real-lines/index.md)

- Holds · [Locally 1-Euclidean](../../content/spaces/uncountable-sum-bridged-real-lines/locally-one-euclidean.md) · [Meta-Lindelöf](../../content/spaces/uncountable-sum-bridged-real-lines/meta-lindelof.md) · [Strongly zero-dimensional](../../content/spaces/uncountable-sum-bridged-real-lines/strongly-zero-dimensional.md) · [T₁](../../content/spaces/uncountable-sum-bridged-real-lines/t1.md)
- Fails · [Hausdorff](../../content/spaces/uncountable-sum-bridged-real-lines/t2.md) · [Separable](../../content/spaces/uncountable-sum-bridged-real-lines/separable.md)

### [Large Cantor cubes, interval cubes and sums of spheres](../../lean/TopologyByExample/Spaces/FrontierSpaces.lean)

#### [Giant Cantor cube](../../content/spaces/giant-cantor-cube/index.md)

- Holds · [Admits a topological group structure](../../content/spaces/giant-cantor-cube/admits-topological-group-structure.md) · [Bihomogeneous](../../content/spaces/giant-cantor-cube/bihomogeneous.md) · [Compact](../../content/spaces/giant-cantor-cube/compact.md) · [Countable chain condition](../../content/spaces/giant-cantor-cube/countable-chain-condition.md) · [Hausdorff](../../content/spaces/giant-cantor-cube/t2.md) · [Zero-dimensional](../../content/spaces/giant-cantor-cube/zero-dimensional.md)
- Fails · [Cardinality at most $2^{\mathfrak{c}}$](../../content/spaces/giant-cantor-cube/cardinality-at-most-2-to-c.md) · [Countable tightness](../../content/spaces/giant-cantor-cube/countable-tightness.md) · [Has density at most continuum](../../content/spaces/giant-cantor-cube/density-at-most-c.md) · [Sequential](../../content/spaces/giant-cantor-cube/sequential.md)

#### [Supercontinuum many two-spheres](../../content/spaces/supercontinuum-two-spheres/index.md)

- Holds · [Locally n-Euclidean](../../content/spaces/supercontinuum-two-spheres/locally-n-euclidean.md) · [Metrizable](../../content/spaces/supercontinuum-two-spheres/metrizable.md)
- Fails · [Aspherical](../../content/spaces/supercontinuum-two-spheres/aspherical.md) · [Cardinality at most $2^{\mathfrak{c}}$](../../content/spaces/supercontinuum-two-spheres/cardinality-at-most-2-to-c.md) · [Weight at most $\mathfrak{c}$](../../content/spaces/supercontinuum-two-spheres/weight-at-most-c.md) · [ω-bounded](../../content/spaces/supercontinuum-two-spheres/omega-bounded.md)

### [Left rays, Fortissimo points, cofinite extensions and half-lines](../../lean/TopologyByExample/Spaces/FrontierSpaces2.lean)

#### [Double-pointed Fortissimo space](../../content/spaces/double-pointed-fortissimo/index.md)

- Holds · [Countable sets are closed](../../content/spaces/double-pointed-fortissimo/countable-sets-closed.md) · [Strongly paracompact](../../content/spaces/double-pointed-fortissimo/strongly-paracompact.md) · [T₁](../../content/spaces/double-pointed-fortissimo/t1.md)
- Fails · [Connected quasicomponents](../../content/spaces/double-pointed-fortissimo/connected-quasicomponents.md) · [Hausdorff](../../content/spaces/double-pointed-fortissimo/t2.md)

#### [Half-line with countably many origins](../../content/spaces/half-line-countable-origins/index.md)

- Holds · [Contractible](../../content/spaces/half-line-countable-origins/contractible.md) · [Locally a Euclidean half-line](../../content/spaces/half-line-countable-origins/locally-half-line.md) · [T₁](../../content/spaces/half-line-countable-origins/t1.md)
- Fails · [Hausdorff](../../content/spaces/half-line-countable-origins/t2.md) · [Paracompact](../../content/spaces/half-line-countable-origins/paracompact.md)

#### [Left ray topology on $2^{\mathfrak{c}}$](../../content/spaces/left-ray-two-to-c/index.md)

- Holds · [Alexandrov](../../content/spaces/left-ray-two-to-c/alexandrov.md) · [Cardinality equal to $2^{\mathfrak c}$](../../content/spaces/left-ray-two-to-c/cardinality-2-to-c.md) · [Hereditarily separable](../../content/spaces/left-ray-two-to-c/hereditarily-separable.md) · [Hyperconnected](../../content/spaces/left-ray-two-to-c/hyperconnected.md) · [T₀](../../content/spaces/left-ray-two-to-c/t0.md)
- Fails · [Nontrivial point stabilizers](../../content/spaces/left-ray-two-to-c/nontrivial-point-stabilizers.md) · [T₁](../../content/spaces/left-ray-two-to-c/t1.md)

#### [Natural numbers with a supercontinuum of cofinite limit points](../../content/spaces/nat-plus-supercontinuum-cofinite/index.md)

- Holds · [Has countable $\pi$-weight](../../content/spaces/nat-plus-supercontinuum-cofinite/countable-pi-weight.md) · [Totally disconnected](../../content/spaces/nat-plus-supercontinuum-cofinite/totally-disconnected.md) · [T₁](../../content/spaces/nat-plus-supercontinuum-cofinite/t1.md)
- Fails · [Cardinality at most $2^{\mathfrak{c}}$](../../content/spaces/nat-plus-supercontinuum-cofinite/cardinality-at-most-2-to-c.md)

#### [Two-sphere with a cofinite copy of $\mathbb{N}$](../../content/spaces/cofinite-nat-two-sphere/index.md)

- Holds · [Extremally disconnected](../../content/spaces/cofinite-nat-two-sphere/extremally-disconnected.md) · [Hyperconnected](../../content/spaces/cofinite-nat-two-sphere/hyperconnected.md) · [Symmetrizable](../../content/spaces/cofinite-nat-two-sphere/symmetrizable.md) · [T₁](../../content/spaces/cofinite-nat-two-sphere/t1.md)
- Fails · [Aspherical](../../content/spaces/cofinite-nat-two-sphere/aspherical.md)

### [Branching lines, a plane with two origins and dispersion sets](../../lean/TopologyByExample/Spaces/FrontierSpaces3.lean)

#### [Plane with two origins](../../content/spaces/plane-two-origins/index.md)

- Holds · [Locally n-Euclidean](../../content/spaces/plane-two-origins/locally-n-euclidean.md) · [Path connected](../../content/spaces/plane-two-origins/path-connected.md) · [Second countable](../../content/spaces/plane-two-origins/second-countable.md) · [T₁](../../content/spaces/plane-two-origins/t1.md)
- Fails · [Hausdorff](../../content/spaces/plane-two-origins/t2.md) · [Weakly infinite-dimensional](../../content/spaces/plane-two-origins/weakly-infinite-dimensional.md)

#### [Real-branching line](../../content/spaces/real-branching-line/index.md)

- Holds · [Connected](../../content/spaces/real-branching-line/connected.md) · [Cut-point space](../../content/spaces/real-branching-line/cut-point-space.md) · [Locally a Euclidean half-line](../../content/spaces/real-branching-line/locally-half-line.md) · [T₁](../../content/spaces/real-branching-line/t1.md)
- Fails · [Countable extent](../../content/spaces/real-branching-line/countable-extent.md) · [Hausdorff](../../content/spaces/real-branching-line/t2.md)

#### [Two-branch line](../../content/spaces/two-branch-line/index.md)

- Holds · [Connected](../../content/spaces/two-branch-line/connected.md) · [Cut-point space](../../content/spaces/two-branch-line/cut-point-space.md) · [Locally a Euclidean half-line](../../content/spaces/two-branch-line/locally-half-line.md) · [Path connected](../../content/spaces/two-branch-line/path-connected.md) · [Second countable](../../content/spaces/two-branch-line/second-countable.md) · [T₁](../../content/spaces/two-branch-line/t1.md)
- Fails · [Arc connected](../../content/spaces/two-branch-line/arc-connected.md) · [Countable dense homogeneous](../../content/spaces/two-branch-line/countable-dense-homogeneous.md) · [Hausdorff](../../content/spaces/two-branch-line/t2.md)

### [Punctured continua, finite fibres, ordered spaces and a Niemytzki fan](../../lean/TopologyByExample/Spaces/FrontierSpaces4.lean)

#### [Discrete line times closed middle-thirds intervals](../../content/spaces/disc-real-prod-cantor-intervals/index.md)

- Holds · [GO-space](../../content/spaces/disc-real-prod-cantor-intervals/go-space.md) · [Has a separable metrizable compression](../../content/spaces/disc-real-prod-cantor-intervals/separable-compression.md)
- Fails · [Admits an H-space structure](../../content/spaces/disc-real-prod-cantor-intervals/h-space.md) · [Lindelöf](../../content/spaces/disc-real-prod-cantor-intervals/lindelof.md)

#### [Isolated points with finite indiscrete fibres](../../content/spaces/isolated-plus-finite-fibers/index.md)

- Holds · [$B$-space](../../content/spaces/isolated-plus-finite-fibers/b-space.md) · [Regular](../../content/spaces/isolated-plus-finite-fibers/regular.md)
- Fails · [Finitely many homeomorphism orbits](../../content/spaces/isolated-plus-finite-fibers/finitely-many-orbits.md) · [Limit point compact](../../content/spaces/isolated-plus-finite-fibers/limit-point-compact.md)

#### [Knaster–Kuratowski fan with Cantor axis in the Niemytzki plane](../../content/spaces/niemytzki-fan-cantor/index.md)

- Holds · [Locally pseudometrizable](../../content/spaces/niemytzki-fan-cantor/locally-pseudometrizable.md) · [Separable](../../content/spaces/niemytzki-fan-cantor/separable.md) · [Tychonoff](../../content/spaces/niemytzki-fan-cantor/tychonoff-space.md)
- Fails · [Cosmic](../../content/spaces/niemytzki-fan-cantor/cosmic.md) · [Dispersion-free](../../content/spaces/niemytzki-fan-cantor/dispersion-free.md)

#### [Large discrete set lexicographically times the long line](../../content/spaces/large-discrete-lex-long-line/index.md)

- Holds · [Bihomogeneous](../../content/spaces/large-discrete-lex-long-line/bihomogeneous.md) · [Linearly orderable](../../content/spaces/large-discrete-lex-long-line/linearly-orderable.md)
- Fails · [Para-Lindelöf](../../content/spaces/large-discrete-lex-long-line/para-lindelof.md) · [Weight at most $\mathfrak{c}$](../../content/spaces/large-discrete-lex-long-line/weight-at-most-c.md)

#### [Punctured gated continuum](../../content/spaces/gated-continuum-punctured/index.md)

- Holds · [Locally connected](../../content/spaces/gated-continuum-punctured/locally-connected.md) · [Separable](../../content/spaces/gated-continuum-punctured/separable.md) · [Tychonoff](../../content/spaces/gated-continuum-punctured/tychonoff-space.md)
- Fails · [Countable extent](../../content/spaces/gated-continuum-punctured/countable-extent.md) · [Has a nontrivial convergent sequence](../../content/spaces/gated-continuum-punctured/has-nontrivial-convergent-sequence.md)

### [Products, cones and a sum with an isolated point](../../lean/TopologyByExample/Spaces/FrontierSpaces5.lean)

#### [$\Sigma$-power of the pseudo-arc over $\mathbb{R}$](../../content/spaces/sigma-pseudo-arc/index.md)

- Holds · [Connected](../../content/spaces/sigma-pseudo-arc/connected.md) · [Hausdorff](../../content/spaces/sigma-pseudo-arc/t2.md) · [Normal](../../content/spaces/sigma-pseudo-arc/normal.md) · [Totally path disconnected](../../content/spaces/sigma-pseudo-arc/totally-path-disconnected.md) · [ω-bounded](../../content/spaces/sigma-pseudo-arc/omega-bounded.md)
- Fails · [Locally compact](../../content/spaces/sigma-pseudo-arc/locally-compact.md)

#### [$\Sigma$-product of the lexicographically ordered Hilbert cube over $\mathbb{R}$](../../content/spaces/sigma-lex-hilbert-cube/index.md)

- Holds · [Connected](../../content/spaces/sigma-lex-hilbert-cube/connected.md) · [Fréchet–Urysohn](../../content/spaces/sigma-lex-hilbert-cube/frechet-urysohn.md) · [Pseudocompact](../../content/spaces/sigma-lex-hilbert-cube/pseudocompact.md) · [Sequential](../../content/spaces/sigma-lex-hilbert-cube/sequential.md) · [Sequentially compact](../../content/spaces/sigma-lex-hilbert-cube/sequentially-compact.md) · [Totally path disconnected](../../content/spaces/sigma-lex-hilbert-cube/totally-path-disconnected.md) · [Tychonoff](../../content/spaces/sigma-lex-hilbert-cube/tychonoff-space.md)
- Fails · [Has countable $\pi$-character](../../content/spaces/sigma-lex-hilbert-cube/countable-pi-character.md)

#### [Complete arc space over Rudin's Dowker space plus an isolated point](../../content/spaces/rudin-arc-plus-isolated/index.md)

- Holds · [Has an isolated point](../../content/spaces/rudin-arc-plus-isolated/has-isolated-point.md) · [Hausdorff](../../content/spaces/rudin-arc-plus-isolated/t2.md) · [Locally injectively path connected](../../content/spaces/rudin-arc-plus-isolated/locally-injectively-path-connected.md) · [Normal](../../content/spaces/rudin-arc-plus-isolated/normal.md)
- Fails · [Countably metacompact](../../content/spaces/rudin-arc-plus-isolated/countably-metacompact.md)

#### [Double arrow space times the discrete reals](../../content/spaces/double-arrow-prod-disc-real/index.md)

- Holds · [$G_\delta$ space](../../content/spaces/double-arrow-prod-disc-real/gdelta-space.md) · [Has a closed discrete subset of cardinality $\mathfrak{c}$](../../content/spaces/double-arrow-prod-disc-real/closed-discrete-continuum.md) · [Hausdorff](../../content/spaces/double-arrow-prod-disc-real/t2.md) · [Homogeneous](../../content/spaces/double-arrow-prod-disc-real/homogeneous.md) · [Locally compact](../../content/spaces/double-arrow-prod-disc-real/locally-compact.md)
- Fails · [Embeds in a topological $W$-group](../../content/spaces/double-arrow-prod-disc-real/embeds-in-w-group.md) · [Proximal](../../content/spaces/double-arrow-prod-disc-real/proximal.md)

#### [Punctured $\Sigma$-product of $[0, 1]^{\mathfrak{c}}$](../../content/spaces/punctured-sigma-cube/index.md)

- Holds · [Countable strong fan tightness](../../content/spaces/punctured-sigma-cube/countable-strong-fan-tightness.md) · [Locally path connected](../../content/spaces/punctured-sigma-cube/locally-path-connected.md) · [Pseudocompact](../../content/spaces/punctured-sigma-cube/pseudocompact.md) · [Tychonoff](../../content/spaces/punctured-sigma-cube/tychonoff-space.md)
- Fails · [Countably paracompact](../../content/spaces/punctured-sigma-cube/countably-paracompact.md)

#### [The MAD $\Psi$-space times the rationals](../../content/spaces/mad-psi-prod-rat/index.md)

- Holds · [Has countable $\pi$-weight](../../content/spaces/mad-psi-prod-rat/countable-pi-weight.md) · [Homogeneous](../../content/spaces/mad-psi-prod-rat/homogeneous.md) · [Locally countable](../../content/spaces/mad-psi-prod-rat/locally-countable.md) · [Tychonoff](../../content/spaces/mad-psi-prod-rat/tychonoff-space.md)
- Fails · [Perfectly normal](../../content/spaces/mad-psi-prod-rat/perfectly-normal.md)

#### [Uniform cone with lexicographic height over Vaughan's space](../../content/spaces/pathless-cone-vaughan/index.md)

- Holds · [Connected](../../content/spaces/pathless-cone-vaughan/connected.md) · [First countable](../../content/spaces/pathless-cone-vaughan/first-countable.md) · [Totally path disconnected](../../content/spaces/pathless-cone-vaughan/totally-path-disconnected.md) · [Tychonoff](../../content/spaces/pathless-cone-vaughan/tychonoff-space.md) · [ω-bounded](../../content/spaces/pathless-cone-vaughan/omega-bounded.md)
- Fails · [Collectionwise normal](../../content/spaces/pathless-cone-vaughan/collectionwise-normal.md)

#### [Uniform-height cone over a generalised Mrówka $\Psi$-space of size $2^{\mathfrak{c}}$](../../content/spaces/uniform-cone-large-psi/index.md)

- Holds · [Contractible](../../content/spaces/uniform-cone-large-psi/contractible.md) · [First countable](../../content/spaces/uniform-cone-large-psi/first-countable.md) · [Pseudocompact](../../content/spaces/uniform-cone-large-psi/pseudocompact.md) · [Tychonoff](../../content/spaces/uniform-cone-large-psi/tychonoff-space.md) · [Unique path class](../../content/spaces/uniform-cone-large-psi/unique-path-class.md) · [Well-based](../../content/spaces/uniform-cone-large-psi/well-based.md)
- Fails · [Cardinality less than $2^{\mathfrak c}$](../../content/spaces/uniform-cone-large-psi/cardinality-less-than-2-to-c.md)

## Additional properties

The following ten spaces were already in the library.

#### [Countable complement extension topology](../../content/spaces/countable-complement-extension/index.md)

- Holds · [Cut-point space](../../content/spaces/countable-complement-extension/cut-point-space.md) · [Strongly 2-homogeneous](../../content/spaces/countable-complement-extension/strongly-2-homogeneous.md)
- Fails · [Has a nontrivial convergent sequence](../../content/spaces/countable-complement-extension/has-nontrivial-convergent-sequence.md)

#### [Golomb fan](../../content/spaces/golomb-fan/index.md)

- Fails · [$\alpha_{4}$](../../content/spaces/golomb-fan/alpha-4.md)

#### [Knaster–Kuratowski fan](../../content/spaces/knaster-kuratowski-fan/index.md)

- Holds · [σ-connected](../../content/spaces/knaster-kuratowski-fan/sigma-connected.md)

#### [Knaster–Kuratowski fan with an attached open point](../../content/spaces/attached-dispersion-fan/index.md)

- Holds · [σ-connected](../../content/spaces/attached-dispersion-fan/sigma-connected.md)
- Fails · [Cozero complemented](../../content/spaces/attached-dispersion-fan/cozero-complemented.md)

#### [Partition into finite blocks of every positive size](../../content/spaces/finite-block-partition/index.md)

- Holds · [Homeomorphism fixed-point property](../../content/spaces/finite-block-partition/homeomorphism-fixed-point-property.md)

#### [Space of a labelled almost-disjoint family](../../content/spaces/labelled-almost-disjoint-space/index.md)

- Holds · [Hausdorff](../../content/spaces/labelled-almost-disjoint-space/t2.md) · [Regular](../../content/spaces/labelled-almost-disjoint-space/regular.md) · [σ-space](../../content/spaces/labelled-almost-disjoint-space/sigma-space.md)

#### [Topology of complements of row-finite sets on $\aleph_\omega$](../../content/spaces/toronto-rows/index.md)

- Fails · [Compact-open topological homeomorphism group](../../content/spaces/toronto-rows/compact-open-homeo-group.md) · [Weak Hausdorff](../../content/spaces/toronto-rows/weak-hausdorff.md)

#### [Topology of small complements on $\aleph_\omega$](../../content/spaces/singular-toronto/index.md)

- Fails · [Baire](../../content/spaces/singular-toronto/baire.md)

#### [Tree of increasing words](../../content/spaces/increasing-word-tree/index.md)

- Holds · [Has a separable metrizable compression](../../content/spaces/increasing-word-tree/separable-compression.md)

#### [Tychonoff cube of weight $\aleph_1$](../../content/spaces/tychonoff-cube-omega-one/index.md)

- Holds · [Contractible](../../content/spaces/tychonoff-cube-omega-one/contractible.md) · [Locally contractible](../../content/spaces/tychonoff-cube-omega-one/locally-contractible.md)
- Fails · [$G_\delta$ space](../../content/spaces/tychonoff-cube-omega-one/gdelta-space.md) · [Countable tightness](../../content/spaces/tychonoff-cube-omega-one/countable-tightness.md) · [Finite-dimensional](../../content/spaces/tychonoff-cube-omega-one/finite-dimensional.md)

## Theorems

There are 111 implications, two transfer theorems and a result about a symmetric square. They are grouped by the module containing the principal declaration. Some articles use further results in the same development.

### [Failure of the fixed point property on a symmetric square](../../lean/TopologyByExample/Theorems/SymmetricSquareFixedPoints.lean)

- [The fixed-point property can fail on the symmetric square of a finite space](../../content/theorems/symmetric-square-fixed-point-property.md)

### [Order, convergence and the structure of open sets](../../lean/TopologyByExample/Theorems/FrontierTheorems1.lean)

- [Homogeneous B-spaces are first-countable](../../content/theorems/b-space-homogeneous-implies-first-countable.md)
- [Spaces with a generic point and countably many endomorphisms are second-countable](../../content/theorems/has-generic-point-countable-endomorphisms-implies-second-countable.md)
- [Zero-dimensional spaces with open components have a partition topology](../../content/theorems/zero-dimensional-open-components-implies-partition-topology.md)
- [Extremally disconnected locally pseudometrizable spaces have a partition topology](../../content/theorems/extremally-disconnected-locally-pseudometrizable-implies-partition-topology.md)
- [Sequential completely regular F-spaces have a partition topology](../../content/theorems/sequential-completely-regular-f-space-implies-partition-topology.md)
- [F-spaces embedding in W-groups have a partition topology](../../content/theorems/embeds-in-w-group-f-space-implies-partition-topology.md)
- [Separable door spaces have a countable dispersion set](../../content/theorems/door-separable-implies-has-countable-dispersion-set.md)
- [Noetherian arc-connected spaces have finitely many open sets](../../content/theorems/noetherian-arc-connected-implies-finitely-many-open-sets.md)
- [Noetherian locally arc-connected spaces are discrete](../../content/theorems/noetherian-locally-arc-connected-implies-discrete.md)
- [Countable-sets-closed σ-relatively compact spaces are discrete](../../content/theorems/countable-sets-closed-sigma-relatively-compact-implies-discrete.md)
- [C-spaces without nontrivial convergent sequences are B-spaces](../../content/theorems/c-space-not-has-nontrivial-convergent-sequence-implies-b-space.md)

### [Cardinality, local half-space charts and covering dimension](../../lean/TopologyByExample/Theorems/FrontierTheorems2.lean)

- [Separable ω-bounded spaces are compact](../../content/theorems/omega-bounded-separable-implies-compact.md)
- [Compact locally Hausdorff separable spaces have cardinality at most 2ᶜ](../../content/theorems/compact-locally-hausdorff-separable-implies-cardinality-at-most-2-to-c.md)
- [Locally orderable ω-bounded separable spaces have cardinality at most 2ᶜ](../../content/theorems/locally-orderable-omega-bounded-separable-implies-cardinality-at-most-2-to-c.md)
- [Zero-dimensional spaces with finitely generated homology have finitely many open sets](../../content/theorems/zero-dimensional-finitely-generated-homology-implies-finitely-many-open-sets.md)
- [Lindelöf locally metrizable spaces have cardinality at most continuum](../../content/theorems/lindelof-locally-metrizable-implies-cardinality-at-most-c.md)
- [Connected Hausdorff locally Euclidean (possibly with boundary) spaces have cardinality at most continuum](../../content/theorems/connected-locally-euclidean-half-space-t2-implies-cardinality-at-most-c.md)
- [Pseudocompact Hausdorff locally Euclidean (possibly with boundary) spaces have cardinality at most continuum](../../content/theorems/pseudocompact-locally-euclidean-half-space-t2-implies-cardinality-at-most-c.md)
- [Metacompact strongly connected locally Euclidean spaces with boundary are discrete](../../content/theorems/metacompact-locally-euclidean-half-space-strongly-connected-implies-discrete.md)
- [Metacompact basically disconnected locally Euclidean spaces with boundary are discrete](../../content/theorems/metacompact-locally-euclidean-half-space-basically-disconnected-implies-discrete.md)
- [Metacompact F-spaces that are locally Euclidean with boundary are discrete](../../content/theorems/metacompact-locally-euclidean-half-space-f-space-implies-discrete.md)
- [Metacompact strongly zero-dimensional locally Euclidean spaces with boundary are discrete](../../content/theorems/metacompact-locally-euclidean-half-space-strongly-zero-dimensional-implies-discrete.md)
- [Non-discrete fixed-dimension half-space manifolds with countable dispersion set are locally half-lines](../../content/theorems/countable-dispersion-locally-euclidean-half-space-implies-locally-half-line.md)
- [Metrizable spaces with a compact open basis have dimension at most one](../../content/theorems/compact-open-basis-metrizable-implies-finite-dimensional.md)

### [GO-spaces and locally orderable spaces with path-connected neighbourhoods](../../lean/TopologyByExample/Theorems/FrontierTheorems3.lean)

- [GO-spaces that are weakly locally contractible are locally metrizable](../../content/theorems/go-space-weakly-locally-contractible-implies-locally-metrizable.md)
- [GO-spaces that are weakly locally contractible are first countable](../../content/theorems/go-space-weakly-locally-contractible-implies-first-countable.md)
- [GO-spaces that are weakly locally contractible are k₂-spaces](../../content/theorems/go-space-weakly-locally-contractible-implies-k2-space.md)
- [Locally orderable locally path-connected spaces are locally metrizable](../../content/theorems/locally-orderable-locally-path-connected-implies-locally-metrizable.md)
- [Hausdorff locally half-line spaces are countable-dimensional](../../content/theorems/locally-half-line-t2-implies-countable-dimensional.md)
- [Completely regular F-spaces are α₁](../../content/theorems/completely-regular-f-space-implies-alpha-1.md)

### [Local finiteness, separated quotients and covering properties](../../lean/TopologyByExample/Theorems/FrontierTheorems4.lean)

- [Anticompact normal spaces are semilocally simply connected](../../content/theorems/anticompact-normal-implies-semilocally-simply-connected.md)
- [Completely normal locally finite spaces are meta-Lindelöf](../../content/theorems/completely-normal-locally-finite-implies-meta-lindelof.md)
- [Spaces with a compact open basis and local half-line charts are empty](../../content/theorems/compact-open-basis-locally-half-line-implies-empty.md)
- [Spaces with a compact open basis and local half-line charts are finite](../../content/theorems/compact-open-basis-locally-half-line-implies-finite.md)
- [Spaces with a dispersion point that are not $T_D$ are finite](../../content/theorems/has-dispersion-point-not-t-d-implies-finite.md)
- [$C$-spaces with no nontrivial convergent sequence carry the Scott topology](../../content/theorems/c-space-not-has-nontrivial-convergent-sequence-implies-scott.md)
- [Scott spaces with no nontrivial convergent sequence are Alexandrov](../../content/theorems/scott-not-has-nontrivial-convergent-sequence-implies-alexandrov.md)
- [Lindelöf locally pseudometrizable spaces have weight at most $\mathfrak{c}$](../../content/theorems/lindelof-locally-pseudometrizable-implies-weight-at-most-c.md)
- [Lindelöf locally pseudometrizable spaces have density at most $\mathfrak{c}$](../../content/theorems/lindelof-locally-pseudometrizable-implies-density-at-most-c.md)
- [Locally countable $R_0$ spaces are aspherical](../../content/theorems/locally-countable-r0-implies-aspherical.md)
- [Locally countable $R_0$ spaces have abelian fundamental groups](../../content/theorems/locally-countable-r0-implies-abelian-fundamental-group.md)
- [Locally countable $R_0$ spaces have finite fundamental groups](../../content/theorems/locally-countable-r0-implies-finite-fundamental-group.md)
- [Locally countable $R_0$ spaces have torsion-free fundamental groups](../../content/theorems/locally-countable-r0-implies-torsion-free-fundamental-group.md)
- [Locally countable $R_0$ spaces have trivial first homology](../../content/theorems/locally-countable-r0-implies-trivial-first-homology.md)
- [Locally countable $R_0$ spaces have torsion-free homology](../../content/theorems/locally-countable-r0-implies-torsion-free-homology.md)
- [Locally countable $R_0$ spaces are semilocally simply connected](../../content/theorems/locally-countable-r0-implies-semilocally-simply-connected.md)
- [Noetherian spaces with a countable $k$-network are Markov Rothberger](../../content/theorems/noetherian-countable-k-network-implies-markov-rothberger.md)
- [Noetherian spaces with a countable $k$-network are countable-dimensional](../../content/theorems/noetherian-countable-k-network-implies-countable-dimensional.md)
- [Countably compact $G_\delta$-spaces have countable spread](../../content/theorems/countably-compact-gdelta-space-implies-countable-spread.md)
- [Disjoint union of a discrete space and a space without isolated points](../../content/theorems/sum-discrete-no-isolated-point.md)
- [Knaster–Kuratowski quotient over countable discrete spaces is an $\aleph_0$-space](../../content/theorems/knaster-quotient-countable-discrete-aleph-zero.md)

### [Compactness, rigidity, homogeneity and finite rank](../../lean/TopologyByExample/Theorems/FrontierTheorems5.lean)

- [Sequentially compact weakly infinite-dimensional spaces are collectionwise normal](../../content/theorems/sequentially-compact-weakly-infinite-dimensional-implies-collectionwise-normal.md)
- [Markov Rothberger spaces without countable tightness have a nontrivial convergent sequence](../../content/theorems/markov-rothberger-not-countable-tightness-implies-has-nontrivial-convergent-sequence.md)
- [Strongly locally homogeneous spaces locally homeomorphic to a half-line are locally 1-Euclidean](../../content/theorems/locally-half-line-strongly-locally-homogeneous-implies-locally-n-euclidean.md)
- [Omega-bounded B-spaces are compact](../../content/theorems/omega-bounded-b-space-implies-compact.md)
- [Spaces with countably many continuous self-maps that are not Fréchet–Urysohn are aspherical](../../content/theorems/countable-endomorphisms-not-frechet-urysohn-implies-aspherical.md)
- [Locally countable uniquely homogeneous spaces are countable](../../content/theorems/locally-countable-uniquely-homogeneous-implies-countable.md)
- [Weakly locally contractible spaces with countably many continuous self-maps are radial](../../content/theorems/countable-endomorphisms-weakly-locally-contractible-implies-radial.md)
- [Rigid GO-spaces are totally path disconnected](../../content/theorems/go-space-rigid-implies-totally-path-disconnected.md)
- [Strongly locally homogeneous spaces with an abelian homeomorphism group have trivial first homology](../../content/theorems/abelian-homeomorphism-group-strongly-locally-homogeneous-implies-trivial-first-homology.md)
- [Extremally disconnected pseudoradial spaces have connected quasicomponents](../../content/theorems/extremally-disconnected-pseudoradial-implies-connected-quasicomponents.md)
- [Prespectral spaces locally homeomorphic to an n-dimensional Euclidean half-space are discrete](../../content/theorems/compact-open-basis-locally-n-euclidean-half-space-implies-discrete.md)
- [Collectionwise Hausdorff spaces of finite Cantor–Bendixson rank are metacompact](../../content/theorems/collectionwise-hausdorff-finite-cantor-bendixson-rank-implies-metacompact.md)

### [Local paths in topological groups, ordered spaces and scattered spaces](../../lean/TopologyByExample/Theorems/FrontierTheorems6.lean)

- [Locally path-connected topological groups without local injective paths are paracompact](../../content/theorems/admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-paracompact.md)
- [Locally path-connected topological groups without local injective paths are extremally disconnected](../../content/theorems/admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-extremally-disconnected.md)
- [Locally path-connected topological groups without local injective paths are pseudometrizable](../../content/theorems/admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-pseudometrizable.md)
- [Locally path-connected topological groups without local injective paths are Alexandrov](../../content/theorems/admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-alexandrov.md)
- [Locally path-connected topological groups without local injective paths are ultranormal](../../content/theorems/admits-topological-group-structure-locally-path-connected-not-locally-injectively-path-connected-implies-ultranormal.md)
- [Locally finite paracompact pseudocompact spaces are countable](../../content/theorems/locally-finite-paracompact-pseudocompact-implies-countable.md)
- [Locally simply connected GO-spaces with torsion homeomorphism group are finite](../../content/theorems/go-space-locally-simply-connected-torsion-homeomorphism-group-implies-finite.md)
- [Sigma-connected locally pseudometrizable GO-spaces have density at most the continuum](../../content/theorems/go-space-sigma-connected-locally-pseudometrizable-implies-density-at-most-c.md)
- [Countable GO-spaces without isolated points are strongly locally homogeneous](../../content/theorems/countable-go-space-not-has-isolated-point-implies-strongly-locally-homogeneous.md)
- [Sigma-compact extremally disconnected spaces with countable pi-character have the countable chain condition](../../content/theorems/sigma-compact-extremally-disconnected-countable-pi-character-implies-countable-chain-condition.md)
- [Sigma-compact extremally disconnected Hausdorff spaces with countable pi-character have cardinality at most 2^c](../../content/theorems/sigma-compact-extremally-disconnected-t2-countable-pi-character-implies-cardinality-at-most-2-to-c.md)
- [Locally compact Hausdorff hereditarily paracompact spaces of finite Cantor–Bendixson rank are proximal](../../content/theorems/finite-cantor-bendixson-rank-hereditarily-paracompact-locally-compact-t2-implies-proximal.md)
- [Normal spaces of finite Cantor–Bendixson rank are ultranormal](../../content/theorems/normal-finite-cantor-bendixson-rank-implies-ultranormal.md)
- [Normal ccc spaces of finite Cantor–Bendixson rank with open path components are k-Rothberger](../../content/theorems/normal-finite-cantor-bendixson-rank-open-path-components-countable-chain-condition-implies-k-rothberger.md)

### [F-spaces, pseudocompact groups and fan tightness](../../lean/TopologyByExample/Theorems/FrontierTheorems7.lean)

- [Completely regular countably tight F-spaces are extremally disconnected](../../content/theorems/completely-regular-countable-tightness-f-space-implies-extremally-disconnected.md)
- [Tychonoff pseudocompact countably tight F-spaces are finite](../../content/theorems/completely-regular-t2-pseudocompact-countable-tightness-f-space-implies-finite.md)
- [Completely regular pseudocompact zero-set F-spaces with $G_\delta$ points are discrete](../../content/theorems/completely-regular-pseudocompact-gdelta-points-zero-set-f-space-implies-discrete.md)
- [Well-based punctiform pseudocompact topological groups are second countable](../../content/theorems/admits-topological-group-structure-well-based-punctiform-pseudocompact-implies-second-countable.md)
- [Well-based punctiform pseudocompact topological groups are compact](../../content/theorems/admits-topological-group-structure-well-based-punctiform-pseudocompact-implies-compact.md)
- [Well-based punctiform pseudocompact topological groups have cardinality at most $2^{\mathfrak{c}}$](../../content/theorems/admits-topological-group-structure-well-based-punctiform-pseudocompact-implies-cardinality-at-most-2-to-c.md)
- [Countably compact regular countably tight spaces have countable fan tightness](../../content/theorems/countably-compact-regular-countable-tightness-implies-countable-fan-tightness.md)
- [Contractible hereditarily collectionwise normal pseudocompact T₁ spaces have countable fan tightness](../../content/theorems/contractible-hereditarily-collectionwise-normal-pseudocompact-t1-implies-countable-fan-tightness.md)
- [Regular sequentially compact countably tight spaces have countable strong fan tightness](../../content/theorems/regular-sequentially-compact-countable-tightness-implies-countable-strong-fan-tightness.md)
- [Contractible completely normal sequentially compact regular spaces have countable strong fan tightness](../../content/theorems/contractible-completely-normal-sequentially-compact-regular-implies-countable-strong-fan-tightness.md)

### [Local order, dispersion sets and symmetries of half-space charts](../../lean/TopologyByExample/Theorems/FrontierTheorems8.lean)

- [Basically disconnected completely normal Hausdorff ω-bounded spaces are finite](../../content/theorems/basically-disconnected-completely-normal-t2-omega-bounded-implies-finite.md)
- [Contractible ω-bounded locally compact locally metrizable spaces are compact](../../content/theorems/contractible-omega-bounded-locally-compact-locally-metrizable-implies-compact.md)
- [Compact Hausdorff first countable locally orderable weakly locally simply connected spaces are second countable](../../content/theorems/compact-t2-first-countable-locally-orderable-weakly-locally-simply-connected-implies-second-countable.md)
- [Locally connected locally orderable separable regular spaces are second countable](../../content/theorems/locally-connected-locally-orderable-separable-regular-implies-second-countable.md)
- [Normal T₁ locally connected spaces with a countable dispersion set are cozero complemented](../../content/theorems/normal-t1-locally-connected-has-countable-dispersion-set-implies-cozero-complemented.md)
- [Locally connected $k_{\omega,3}$-spaces with a countable dispersion set have countable spread](../../content/theorems/locally-connected-k-omega-3-space-has-countable-dispersion-set-implies-countable-spread.md)
- [Regular spaces that are locally a Euclidean half-space with an abelian homeomorphism group are discrete](../../content/theorems/regular-locally-euclidean-half-space-abelian-homeomorphism-group-implies-discrete.md)
- [Normal spaces that are locally an $n$-dimensional Euclidean half-space with a countable homeomorphism group are discrete](../../content/theorems/normal-locally-n-euclidean-half-space-countable-homeomorphism-group-implies-discrete.md)

### [Cardinal bounds, symmetries of CW-complexes and local homogeneity](../../lean/TopologyByExample/Theorems/FrontierTheorems9.lean)

- [Well-based countably compact T₁ topological groups have cardinality at most 𝔠](../../content/theorems/admits-topological-group-structure-well-based-countably-compact-t1-implies-cardinality-at-most-c.md)
- [Basically disconnected well-based σ-compact strongly Choquet Hausdorff spaces are countable](../../content/theorems/basically-disconnected-well-based-sigma-compact-strongly-choquet-t2-implies-countable.md)
- [Basically disconnected well-based σ-compact strongly Choquet Hausdorff spaces are discrete](../../content/theorems/basically-disconnected-well-based-sigma-compact-strongly-choquet-t2-implies-discrete.md)
- [Nontrivial basically disconnected connected Hausdorff spaces are nowhere locally compact](../../content/theorems/basically-disconnected-connected-t2-not-subsingleton-implies-nowhere-locally-compact.md)
- [Alexandrov spaces of covering dimension at most 1 with the fixed-point property and a σ-locally finite k-network are countable](../../content/theorems/alexandrov-fixed-point-property-dim-at-most-one-sigma-locally-finite-k-network-implies-countable.md)
- [CW-complexes of covering dimension at most 1 with finite fundamental group and open orbits are generalised ordered spaces](../../content/theorems/cw-complex-dim-at-most-one-finite-fundamental-group-open-orbits-implies-go-space.md)
- [CW-complexes with a countable dispersion set, countable homeomorphism group, and the homeomorphism fixed-point property are subsingletons](../../content/theorems/cw-complex-has-countable-dispersion-set-countable-homeomorphism-group-homeomorphism-fixed-point-property-implies-subsingleton.md)
- [Connected strongly 2-homogeneous CW-complexes with countable π-character are topological manifolds with boundary](../../content/theorems/connected-strongly-2-homogeneous-cw-complex-countable-pi-character-implies-topological-manifold-with-boundary.md)
- [Strongly Choquet strongly locally homogeneous spaces with a countable dispersion set and unique sequential limits have closed retracts](../../content/theorems/strongly-choquet-strongly-locally-homogeneous-has-countable-dispersion-set-unique-sequential-limits-implies-closed-retracts.md)
- [Anticompact T₀ strongly locally homogeneous spaces with countable π-character have closed retracts](../../content/theorems/anticompact-t0-strongly-locally-homogeneous-countable-pi-character-implies-closed-retracts.md)
- [Prespectral locally metrizable weakly locally contractible spaces with the homeomorphism fixed-point property are contractible](../../content/theorems/compact-open-basis-locally-metrizable-weakly-locally-contractible-homeomorphism-fixed-point-property-implies-contractible.md)
- [T₀ strongly locally homogeneous k-Lindelöf spaces without closed points are strategically k-Rothberger](../../content/theorems/t0-strongly-locally-homogeneous-k-lindelof-not-has-closed-point-implies-strategically-k-rothberger.md)
- [Sober strategically Rothberger countable dense homogeneous spaces with a countable network are locally arc-connected](../../content/theorems/countable-dense-homogeneous-countable-network-strategically-rothberger-sober-implies-locally-arc-connected.md)

### [Networks, local compactness and countable dense homogeneity](../../lean/TopologyByExample/Theorems/FrontierTheorems10.lean)

- [Prespectral spaces with a countable k-network are second countable](../../content/theorems/compact-open-basis-countable-k-network-implies-second-countable.md)
- [Connected core-compact hereditarily paracompact spaces with a σ-locally finite k-network are second countable](../../content/theorems/connected-core-compact-hereditarily-paracompact-sigma-locally-finite-k-network-implies-second-countable.md)
- [Connected T₁ locally countable pseudonormal spaces are subsingletons](../../content/theorems/connected-t1-locally-countable-pseudonormal-implies-subsingleton.md)
- [Compact connected separable countable dense homogeneous spaces with a countable dispersion set are Hausdorff](../../content/theorems/compact-connected-separable-countable-dense-homogeneous-has-countable-dispersion-set-implies-t2.md)
- [Compact locally connected totally path disconnected countable dense homogeneous spaces with a countable dispersion set are semiregular](../../content/theorems/compact-locally-connected-totally-path-disconnected-countable-dense-homogeneous-has-countable-dispersion-set-implies-semiregular.md)

## Definitions

The following articles clarify the conventions used here.

- [Countable-dimensional](../../content/properties/countable-dimensional.md)
- [Cut-point space](../../content/properties/cut-point-space.md)
- [Meta-Lindelöf](../../content/properties/meta-lindelof.md)
- [Para-Lindelöf](../../content/properties/para-lindelof.md)
- [Radial](../../content/properties/radial.md)
- [Sober](../../content/properties/sober.md)
- [Strongly paracompact](../../content/properties/strongly-paracompact.md)
- [Ultraparacompact](../../content/properties/ultraparacompact.md)

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
