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
  witnesses: certificates/lipham-spaces/witnesses.json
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
  - recipe: polish-lipham-cone
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: rational-sheet-lipham-space
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(double-novak)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(double-novak)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(compact-leaf-limit)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(compact-leaf-limit)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(cofinite-left-ray-omega-one)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(tight-novak)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(tight-novak)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(refined-rigid-tree)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(refined-rigid-tree)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(rational-extension-plane, sorgenfrey-line))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(rational-extension-plane, sorgenfrey-line))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(strong-parallel-line)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(strong-parallel-line)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(deleted-rational-bernstein-niemytzki-corkscrew, branch-fan))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(deleted-rational-bernstein-niemytzki-corkscrew, branch-fan))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(deleted-rational-bernstein-niemytzki-corkscrew)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(deleted-rational-bernstein-niemytzki-corkscrew)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(naturals-continuum-power)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(naturals-continuum-power)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sorgenfrey-plane)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sorgenfrey-plane)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(franklin-rajagopalan-plus-compactification)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(franklin-rajagopalan-plus-compactification)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(cofinal-flips)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(cofinal-flips)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(franklin-rajagopalan-initial, sorgenfrey-line))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(franklin-rajagopalan-initial, sorgenfrey-line))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(double-arrow-square)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(double-arrow-square)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(scattered-plane-line-quotient)
    axioms: [vidnyanszky-coanalytic-induction, ch]
  - recipe: nonbaire-lipham-cone(scattered-plane-line-quotient)
    axioms: [vidnyanszky-coanalytic-induction, ch]
  - recipe: baire-lipham-cone(branch-fan)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(branch-fan)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(todorcevic-strong-s-space, sorgenfrey-line))
    axioms: [vidnyanszky-coanalytic-induction, ch]
  - recipe: nonbaire-lipham-cone(sum(todorcevic-strong-s-space, sorgenfrey-line))
    axioms: [vidnyanszky-coanalytic-induction, ch]
  - recipe: baire-lipham-cone(sorgenfrey-line)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sorgenfrey-line)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(countable-power(k-topology-on-the-rationals))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(countable-power(k-topology-on-the-rationals))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(countable-power(k-topology-on-the-rationals), two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(countable-power(k-topology-on-the-rationals), two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(countable-power(two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(two-limit-sequence, strong-parallel-line))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(two-limit-sequence, strong-parallel-line))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(two-limit-sequence, double-arrow))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(two-limit-sequence, double-arrow))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: baire-lipham-cone(sum(two-limit-sequence, cantor-cube-omega-one))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: nonbaire-lipham-cone(sum(two-limit-sequence, cantor-cube-omega-one))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-arens-port-product(alexandroff-duplicate-cantor)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-arens-port-product(sum(alexandroff-duplicate-cantor, cantor-cube-omega-one))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-arens-port-product(sum(alexandroff-duplicate-cantor, two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-arens-port-product(sum(alexandroff-duplicate-cantor, sum(cantor-cube-omega-one, two-limit-sequence)))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-lipham-port-product(sum(suslin-double-arrow, one-point-space))
    axioms: [binary-souslin-tree, vidnyanszky-coanalytic-induction]
  - recipe: polish-lipham-port-product(alexandroff-duplicate-cantor)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-lipham-port-product(sum(alexandroff-duplicate-cantor, cantor-cube-omega-one))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-lipham-port-product(sum(alexandroff-duplicate-cantor, two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-lipham-port-product(sum(alexandroff-duplicate-cantor, sum(cantor-cube-omega-one, two-limit-sequence)))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: sheet-arens-port-product(alexandroff-duplicate-cantor)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: sheet-arens-port-product(sum(alexandroff-duplicate-cantor, two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: sheet-lipham-port-product(sum(suslin-double-arrow, one-point-space))
    axioms: [binary-souslin-tree, vidnyanszky-coanalytic-induction]
  - recipe: sheet-lipham-port-product(alexandroff-duplicate-cantor)
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: sheet-lipham-port-product(sum(alexandroff-duplicate-cantor, cantor-cube-omega-one))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: sheet-lipham-port-product(sum(alexandroff-duplicate-cantor, two-limit-sequence))
    axioms: [vidnyanszky-coanalytic-induction]
  - recipe: polish-lipham-port-product(sum(suslin-double-arrow, discrete-naturals))
    axioms: [binary-souslin-tree, vidnyanszky-coanalytic-induction]
  - recipe: sheet-lipham-port-product(sum(suslin-double-arrow, discrete-naturals))
    axioms: [binary-souslin-tree, vidnyanszky-coanalytic-induction]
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
connected, injectively path connected, contractible, scattered, discrete, finite, linearly orderable,
embeddable in the real line, zero-dimensional, totally disconnected, or ultraconnected. Every
Polish Lipham space is completely metrizable, separable, perfectly normal, paracompact,
Lindelöf and Baire. It has a countable dispersion set and is neither $\sigma$-compact
nor locally connected. This leaves three possibilities for its symmetry properties.

Every [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space has [open homeomorphism orbits](../theorems/separable-cdh-implies-open-orbits.md), and a [connected space with open orbits is homogeneous](../theorems/open-orbits-connected-implies-homogeneous.md). So a separable countable dense homogeneous Lipham space is homogeneous. In fact, since [a biconnected space cannot be a cut-point space](../theorems/biconnected-implies-not-cut-point-space.md), it is [strongly $2$-homogeneous](../theorems/connected-separable-cdh-not-cut-point-space-implies-strongly-2-homogeneous.md).
If it is also first countable and Hausdorff, it is
[regular](../theorems/first-countable-separable-t2-cdh-implies-regular.md).

## Examples in ZFC

The examples below realise 98 distinct combinations in ZFC. The individual lists give exactly the properties each example has. Every property takes both truth values.

### Ultrafilter topologies

These spaces are built from free ultrafilters. None is Hausdorff.

- [Free ultrafilter topology](../spaces/free-ultrafilter-topology/index.md): separable, Lindelöf, countable dispersion set, σ-compact, locally connected, homogeneous.
- [Compactified free ultrafilter topology on $\mathbb N$](../spaces/compact-ultrafilter-topology/index.md): separable, Lindelöf, paracompact, countable dispersion set, compact, σ-compact, locally connected.
- [Half-compactified free ultrafilter topology on $\mathbb N$](../spaces/ultrafilter-half-compact-extension/index.md): separable, Lindelöf, countable dispersion set, σ-compact, locally connected.
- [Ultrafilter extension by Baire space](../spaces/ultrafilter-baire-extension/index.md): separable, Lindelöf, countable dispersion set, locally connected.
- [Ultrafilter discrete extension by $\omega_1$](../spaces/ultrafilter-discrete-extension/index.md): separable, countable dispersion set, locally connected, homogeneous, countable dense homogeneous.
- [Ultrafilter closed extension of Rudin's Dowker space](../spaces/ultrafilter-rudin-dowker/index.md): separable, countable dispersion set, locally connected.
- [Ultrafilter Cantor chain](../spaces/ultrafilter-cantor-chain/index.md): separable, Lindelöf, paracompact, countable dispersion set, σ-compact.
- [Compactified ultrafilter space with a doubled Cantor set](../spaces/compact-ultrafilter-doubled-cantor/index.md): separable, Lindelöf, paracompact, countable dispersion set, compact, σ-compact.
- [Ultrafilter-attached doubled rationals](../spaces/ultrafilter-doubled-rationals/index.md): separable, Lindelöf, countable dispersion set, σ-compact.
- [Ultrafilter-attached doubled product of Rudin's Dowker space and the rationals](../spaces/ultrafilter-doubled-rudin-rationals/index.md): countable dispersion set, countable dense homogeneous.
- [Idempotent ultrafilter integer copies](../spaces/idempotent-ultrafilter-integer-copies/index.md): separable, countable dispersion set, locally connected, homogeneous.
- [Uniform ultrafilter attachment to punctured fans](../spaces/uniform-fan-attachment/index.md): countable dense homogeneous.

### Uniform ultrafilter topologies on $\omega_1\times\mathbb N$

These use countably incomplete uniform ultrafilters. None is Hausdorff.

- [Uniform ultrafilter topology](../spaces/uniform-ultrafilter-omega1/index.md): locally connected, homogeneous, countable dense homogeneous.
- [Compactified uniform ultrafilter topology](../spaces/compact-uniform-ultrafilter-omega1/index.md): Lindelöf, paracompact, compact, σ-compact, locally connected, countable dense homogeneous.
- [Lindelöf uniform ultrafilter topology](../spaces/lindelof-uniform-ultrafilter-omega1/index.md): Lindelöf, locally connected, countable dense homogeneous.
- [σ-compact uniform ultrafilter topology](../spaces/sigma-compact-uniform-ultrafilter-omega1/index.md): Lindelöf, σ-compact, locally connected, countable dense homogeneous.
- [Non-homogeneous uniform ultrafilter topology](../spaces/non-homogeneous-uniform-ultrafilter-omega1/index.md): locally connected, countable dense homogeneous.

### Doubled and multiplied points

A point of a biconnected space is replaced by two or by countably many copies. None of the results is Hausdorff.

- [Ultrafilter bridge tree with a doubled point](../spaces/doubled-bridge-point/index.md): paracompact, countable dispersion set, countable dense homogeneous.
- [Doubled uniform bridge tree](../spaces/doubled-uniform-bridge-tree/index.md): paracompact, countable dense homogeneous.
- [Doubled countable metric bridge tree](../spaces/doubled-countable-metric-bridge-tree/index.md): first countable, paracompact, countable dispersion set, countable dense homogeneous.
- [Doubled uniform metric bridge tree](../spaces/doubled-uniform-metric-bridge-tree/index.md): first countable, paracompact, countable dense homogeneous.
- [Doubled Cantor tree metric amalgam](../spaces/doubled-cantor-tree-metric-amalgam/index.md): first countable, paracompact, Baire, countable dispersion set, countable dense homogeneous.
- [Doubled thin bridge product over $\sigma(2^{\mathbb R})$](../spaces/doubled-thin-bridge-product-sigma-reals/index.md): Lindelöf, paracompact, countable dispersion set, countable dense homogeneous.
- [Doubled amalgam port bouquet over $\omega_1$](../spaces/doubled-amalgam-port-bouquet-omega-one/index.md): Baire, countable dispersion set, countable dense homogeneous.
- [Doubled amalgam port bouquet over the discrete natural numbers](../spaces/doubled-amalgam-port-bouquet-discrete-naturals/index.md): paracompact, Baire, countable dispersion set, countable dense homogeneous.
- [Multiplied countable metric bridge tree](../spaces/multiplied-countable-metric-bridge-tree/index.md): first countable, countable dispersion set, countable dense homogeneous.
- [Multiplied uniform metric bridge tree](../spaces/multiplied-uniform-metric-bridge-tree/index.md): first countable, countable dense homogeneous.
- [Multiplied Cantor tree metric amalgam](../spaces/multiplied-cantor-tree-metric-amalgam/index.md): first countable, Baire, countable dispersion set, countable dense homogeneous.
- [Multiplied thin bridge product over $\sigma(2^{\mathbb R})$](../spaces/multiplied-thin-bridge-product-sigma-reals/index.md): Lindelöf, countable dispersion set, countable dense homogeneous.

### Modifications of the planar Cantor tree set

The [Cantor tree biconnected set](../spaces/cantor-tree-biconnected-set/index.md) is a separable metrizable [Baire](../spaces/cantor-tree-biconnected-set/baire.md) Lipham space with a countable dispersion set. It is not completely metrizable, and whether it is homogeneous is left open here. Changing it at a single point gives the following nineteen nonhomogeneous examples, all separable Baire spaces with a countable dispersion set. In the last eleven the point is replaced by a separable space using a cone.

- [Doubled Cantor tree biconnected set](../spaces/doubled-cantor-tree-biconnected-set/index.md): first countable, separable, second countable, Lindelöf, paracompact, Baire, countable dispersion set.
- [Multiplied Cantor tree biconnected set](../spaces/multiplied-cantor-tree-biconnected-set/index.md): first countable, separable, second countable, Lindelöf, Baire, countable dispersion set.
- [Uncountably multiplied Cantor tree biconnected set](../spaces/uncountably-multiplied-cantor-tree-biconnected-set/index.md): first countable, separable, Baire, countable dispersion set.
- [Blow-up by the Sorgenfrey line](../spaces/cantor-tree-biconnected-set-sorgenfrey-line-blowup/index.md): first countable, separable, Lindelöf, Baire, countable dispersion set.
- [Blow-up by the double arrow space](../spaces/cantor-tree-biconnected-set-double-arrow-blowup/index.md): first countable, separable, Lindelöf, paracompact, Baire, countable dispersion set.
- [Blow-up by the Cantor cube of weight $\aleph_1$](../spaces/cantor-tree-biconnected-set-cantor-cube-omega-one-blowup/index.md): separable, Lindelöf, paracompact, Baire, countable dispersion set.
- [Sequential refinement](../spaces/cantor-tree-biconnected-set-sequential-refinement/index.md): Hausdorff, first countable, separable, second countable, Lindelöf, Baire, countable dispersion set.
- [Ultrafilter refinement](../spaces/cantor-tree-biconnected-set-ultrafilter-refinement/index.md): Hausdorff, separable, Lindelöf, Baire, countable dispersion set.
- [Cone blow-up by the Sorgenfrey line](../spaces/cantor-tree-biconnected-set-sorgenfrey-line-cone-blowup/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, first countable, separable, Lindelöf, paracompact, Baire, countable dispersion set.
- [Cone blow-up by the Sorgenfrey plane](../spaces/cantor-tree-biconnected-set-sorgenfrey-plane-cone-blowup/index.md): Hausdorff, regular, completely regular, first countable, separable, Baire, countable dispersion set.
- [Cone blow-up by the double arrow square](../spaces/cantor-tree-biconnected-set-double-arrow-square-cone-blowup/index.md): Hausdorff, regular, completely regular, normal, first countable, separable, Lindelöf, paracompact, Baire, countable dispersion set.
- [Cone blow-up by $\mathbb N^{\mathfrak c}$](../spaces/cantor-tree-biconnected-set-naturals-continuum-power-cone-blowup/index.md): Hausdorff, regular, completely regular, separable, Baire, countable dispersion set.
- [Cone blow-up by the sum of the Arens square and the Sorgenfrey line](../spaces/cantor-tree-biconnected-set-arens-square-plus-sorgenfrey-line-cone-blowup/index.md): Hausdorff, first countable, separable, Lindelöf, Baire, countable dispersion set.
- [Cone blow-up by the sum of the Arens square and the Sorgenfrey plane](../spaces/cantor-tree-biconnected-set-arens-square-plus-sorgenfrey-plane-cone-blowup/index.md): Hausdorff, first countable, separable, Baire, countable dispersion set.
- [Cone blow-up by the sum of the Arens square and $\mathbb N^{\mathfrak c}$](../spaces/cantor-tree-biconnected-set-arens-square-plus-naturals-continuum-power-cone-blowup/index.md): Hausdorff, separable, Baire, countable dispersion set.
- [Cone blow-up by the sum of the initial Franklin–Rajagopalan space and the Sorgenfrey line](../spaces/cantor-tree-biconnected-set-franklin-rajagopalan-initial-plus-sorgenfrey-line-cone-blowup/index.md): Hausdorff, regular, completely regular, normal, first countable, separable, Baire, countable dispersion set.
- [Cone blow-up by the sum of the Franklin–Rajagopalan space and the compactified rational sequence topology](../spaces/cantor-tree-biconnected-set-franklin-rajagopalan-plus-compactification-cone-blowup/index.md): Hausdorff, regular, completely regular, normal, separable, Baire, countable dispersion set.
- [Cone blow-up by the deleted rational Bernstein–Niemytzki corkscrew](../spaces/cantor-tree-biconnected-set-deleted-rational-bernstein-niemytzki-corkscrew-cone-blowup/index.md): Hausdorff, regular, first countable, separable, Baire, countable dispersion set.
- [Cone blow-up by the sum of the deleted rational Bernstein–Niemytzki corkscrew and $\mathbb N^{\mathfrak c}$](../spaces/cantor-tree-biconnected-set-deleted-rational-bernstein-niemytzki-corkscrew-plus-naturals-continuum-power-cone-blowup/index.md): Hausdorff, regular, separable, Baire, countable dispersion set.

### Trees and test bouquets

All of these are Hausdorff.

- [Ultrafilter corkscrew tree over the countable non-Urysohn space](../spaces/ultrafilter-corkscrew-tree-non-urysohn/index.md): Hausdorff, countable dispersion set, countable dense homogeneous.
- [Ultrafilter bridge tree over the Tychonoff corkscrew](../spaces/bridge-tree-corkscrew/index.md): Hausdorff, regular, countable dispersion set, countable dense homogeneous.
- [Ultrafilter bridge tree over the deleted Tychonoff plank](../spaces/bridge-tree-deleted-plank/index.md): Hausdorff, regular, completely regular, countable dispersion set, countable dense homogeneous.
- [Ultrafilter bridge tree over the countable ordinals](../spaces/bridge-tree-ordinal/index.md): Hausdorff, regular, completely regular, normal, countable dispersion set, countable dense homogeneous.
- [Ultrafilter bridge tree over the Tychonoff plank](../spaces/bridge-tree-plank/index.md): Hausdorff, regular, completely regular, normal, paracompact, countable dispersion set, countable dense homogeneous.
- [Ultrafilter bridge tree over Bing's Example H](../spaces/bridge-tree-bing-h/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, countable dispersion set, countable dense homogeneous.
- [Ultrafilter bridge tree over a point](../spaces/bridge-tree-point/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, paracompact, countable dispersion set, countable dense homogeneous.
- [Fan test bouquet](../operators/fan-test-bouquet.md) over the [single ultrafilter space](../spaces/single-ultrafilter/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, paracompact, countable dense homogeneous.
- [Fan test bouquet](../operators/fan-test-bouquet.md) over the topological sum of the single ultrafilter space and the [Alexandroff duplicate of the Cantor set](../spaces/alexandroff-duplicate-cantor/index.md): Hausdorff, regular, completely regular, normal, paracompact, countable dense homogeneous.

### The complete metric amalgam

This is the only completely metrizable example here. It is not separable.

- [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, first countable, metrizable, completely metrizable, paracompact, Baire, countable dispersion set, countable dense homogeneous.

### Bouquets of the complete metric amalgam

Copies of the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md) are attached to the points of a second space; in the last example a single amalgam has one point replaced by the rationals. All are Hausdorff Baire spaces.

- [Amalgam port bouquet over the Arens square](../spaces/amalgam-port-bouquet-arens-square/index.md): Hausdorff, Baire, countable dispersion set, countable dense homogeneous.
- [Amalgam port bouquet over the Tychonoff corkscrew](../spaces/amalgam-port-bouquet-tychonoff-corkscrew/index.md): Hausdorff, regular, Baire, countable dispersion set, countable dense homogeneous.
- [Amalgam port bouquet over the deleted Tychonoff plank](../spaces/amalgam-port-bouquet-deleted-tychonoff-plank/index.md): Hausdorff, regular, completely regular, Baire, countable dispersion set, countable dense homogeneous.
- [Amalgam port bouquet over $\omega_1$](../spaces/amalgam-port-bouquet-omega-one/index.md): Hausdorff, regular, completely regular, normal, Baire, countable dispersion set, countable dense homogeneous.
- [Amalgam port bouquet over $\omega_1+1$](../spaces/amalgam-port-bouquet-omega-one-plus-one/index.md): Hausdorff, regular, completely regular, normal, paracompact, Baire, countable dispersion set, countable dense homogeneous.
- [Amalgam port bouquet over Bing's Example H](../spaces/amalgam-port-bouquet-bing-example-h/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, Baire, countable dispersion set, countable dense homogeneous.
- [Amalgam port bouquet over the discrete natural numbers](../spaces/amalgam-port-bouquet-discrete-naturals/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, paracompact, Baire, countable dispersion set, countable dense homogeneous.
- [Sharp amalgam bouquet over the Arens square](../spaces/sharp-amalgam-bouquet-arens-square/index.md): Hausdorff, first countable, Baire, countable dispersion set, countable dense homogeneous.
- [Sharp amalgam bouquet over the deleted rational Bernstein–Niemytzki corkscrew](../spaces/sharp-amalgam-bouquet-deleted-rational-bernstein-niemytzki-corkscrew/index.md): Hausdorff, regular, first countable, Baire, countable dispersion set, countable dense homogeneous.
- [Sharp amalgam bouquet over the Michael line](../spaces/sharp-amalgam-bouquet-michael-line/index.md): Hausdorff, regular, completely regular, normal, first countable, paracompact, Baire, countable dispersion set, countable dense homogeneous.
- [Sharp amalgam bouquet over the Sorgenfrey line](../spaces/sharp-amalgam-bouquet-sorgenfrey-line/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, first countable, paracompact, Baire, countable dispersion set, countable dense homogeneous.
- [Cantor tree metric amalgam with a point replaced by the rationals](../spaces/cantor-tree-metric-amalgam-rationals-cone-blowup/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, first countable, metrizable, paracompact, Baire, countable dispersion set, countable dense homogeneous.

### Bouquets of the metric bridge trees

Copies of a metric bridge tree are attached to the points of a second space. All are Hausdorff, and none is Baire.

- [Uniform port bouquet over the Arens square](../spaces/uniform-metric-bridge-port-bouquet-arens-square/index.md): Hausdorff, countable dense homogeneous.
- [Uniform port bouquet over the Tychonoff corkscrew](../spaces/uniform-metric-bridge-port-bouquet-tychonoff-corkscrew/index.md): Hausdorff, regular, countable dense homogeneous.
- [Uniform port bouquet over the deleted Tychonoff plank](../spaces/uniform-metric-bridge-port-bouquet-deleted-tychonoff-plank/index.md): Hausdorff, regular, completely regular, countable dense homogeneous.
- [Uniform port bouquet over $\omega_1$](../spaces/uniform-metric-bridge-port-bouquet-omega-one/index.md): Hausdorff, regular, completely regular, normal, countable dense homogeneous.
- [Uniform port bouquet over Bing's Example H](../spaces/uniform-metric-bridge-port-bouquet-bing-example-h/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, countable dense homogeneous.
- [Sharp countable bouquet over the Arens square](../spaces/sharp-countable-metric-bridge-bouquet-arens-square/index.md): Hausdorff, first countable, countable dispersion set, countable dense homogeneous.
- [Sharp countable bouquet over the deleted rational Bernstein–Niemytzki corkscrew](../spaces/sharp-countable-metric-bridge-bouquet-deleted-rational-bernstein-niemytzki-corkscrew/index.md): Hausdorff, regular, first countable, countable dispersion set, countable dense homogeneous.
- [Sharp countable bouquet over the Michael line](../spaces/sharp-countable-metric-bridge-bouquet-michael-line/index.md): Hausdorff, regular, completely regular, normal, first countable, paracompact, countable dispersion set, countable dense homogeneous.
- [Sharp countable bouquet over the Sorgenfrey line](../spaces/sharp-countable-metric-bridge-bouquet-sorgenfrey-line/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, first countable, paracompact, countable dispersion set, countable dense homogeneous.
- [Sharp uniform bouquet over the Arens square](../spaces/sharp-uniform-metric-bridge-bouquet-arens-square/index.md): Hausdorff, first countable, countable dense homogeneous.
- [Sharp uniform bouquet over the deleted rational Bernstein–Niemytzki corkscrew](../spaces/sharp-uniform-metric-bridge-bouquet-deleted-rational-bernstein-niemytzki-corkscrew/index.md): Hausdorff, regular, first countable, countable dense homogeneous.
- [Sharp uniform bouquet over the Michael line](../spaces/sharp-uniform-metric-bridge-bouquet-michael-line/index.md): Hausdorff, regular, completely regular, normal, first countable, paracompact, countable dense homogeneous.
- [Sharp uniform bouquet over the Sorgenfrey line](../spaces/sharp-uniform-metric-bridge-bouquet-sorgenfrey-line/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, first countable, paracompact, countable dense homogeneous.

### Varying the index space of a sharp bouquet

Consider the sharp bouquets of the [complete metric amalgam](../operators/sharp-amalgam-bouquet.md),
the [countable bridge tree](../operators/sharp-countable-metric-bridge-bouquet.md)
and the [uniform bridge tree](../operators/sharp-uniform-metric-bridge-bouquet.md).
For each of the following three index spaces the bouquets are first countable,
nonseparable and nonmetrizable. None is paracompact, Lindelöf, locally connected
or homogeneous. Countable dense homogeneity holds vacuously.

- The [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) gives completely regular nonnormal bouquets.
- The sum of [$\omega_1$](../spaces/omega-one/index.md) and the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) gives normal bouquets that are not perfectly normal.
- The sum of [Pol's space](../spaces/pol-space/index.md) and the Sorgenfrey line gives perfectly normal bouquets.

Only the amalgam bouquets are Baire. The amalgam and countable bridge bouquets
have countable dispersion sets, while the uniform bridge bouquets have none.
Using the [discrete double power set of the reals](../spaces/discrete-supercontinuum/index.md)
for the two bridge trees gives two more examples. These retain the properties of
the perfectly normal bridge bouquets above except that both are now metrizable
and paracompact.

### Two Lindelöf products

Both are Hausdorff, and only the first is regular.

- [Sequentially discrete thin bridge product over the one-point Lindelöfisation of $\omega_1$](../spaces/seq-thin-bridge-product-fortissimo-omega-one/index.md): Hausdorff, regular, completely regular, normal, Lindelöf, paracompact, countable dispersion set, countable dense homogeneous.
- [Sequential refinement of the thin bridge product](../spaces/thin-bridge-product-sigma-reals-sequential-refinement/index.md): Hausdorff, Lindelöf, countable dispersion set, countable dense homogeneous.

### Two spaces of second category

Both are Lindelöf and of [second category](../properties/second-category.md), but contain a nonempty open meagre set. So neither is a Baire space, and [neither is homogeneous](../spaces/thin-rim-product-peng-wu/homogeneous.md).

- [Thin bridge tree on the rim of a punctured fan](../spaces/thin-rim-tree/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, separable, Lindelöf, paracompact, countable dispersion set.
- [Thin rim product over the Peng–Wu group plus an isolated point](../spaces/thin-rim-product-peng-wu/index.md): Hausdorff, regular, completely regular, normal, perfectly normal, Lindelöf, paracompact, countable dispersion set, countable dense homogeneous.

## Examples beyond ZFC

Under the [continuum hypothesis](../axioms/ch.md), one further combination is realised, by the [asymmetric Baire Miller biconnected set](../spaces/asymmetric-baire-miller-set/index.md). It is Hausdorff, regular, completely regular, normal, perfectly normal, first countable, separable, second countable, metrizable, Lindelöf, paracompact and Baire, and has a countable dispersion set. It has none of the other six properties.

Four other constructions under the continuum hypothesis repeat combinations found above:

- The [doubled-point Baire Miller biconnected set](../spaces/doubled-baire-miller-set/index.md) has the same combination as the [doubled Cantor tree biconnected set](../spaces/doubled-cantor-tree-biconnected-set/index.md).
- The [$\omega_1$-multiplied-point Baire Miller biconnected set](../spaces/omega-one-point-miller-set/index.md) has the same one as the [uncountably multiplied Cantor tree biconnected set](../spaces/uncountably-multiplied-cantor-tree-biconnected-set/index.md).
- The [complete metric dispersion-free biconnected space](../spaces/complete-metric-biconnected-space/index.md) has the same one as the Cantor tree metric amalgam.
- The [metric port bouquet over $\omega_1$](../spaces/metric-port-bouquet-ordinal/index.md) has the same one as the amalgam port bouquet over $\omega_1$.

### Examples from coanalytic induction

[Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
holds in $V=L$. It gives a [Polish Lipham space](../spaces/polish-biconnected-vl/index.md)
with a countable closed set of marked points. Two modifications of this space
are separable, metrizable and nonhomogeneous.

- The [Polish Lipham cone](../spaces/polish-lipham-cone/index.md) is completely
  metrizable. Every neighbourhood of a point in the exceptional fibre contains
  a copy of the Rubin–Schori–Walsh space, while a nonempty open part of the
  graph has dimension at most one.
- The [rational sheets](../spaces/rational-sheet-lipham-space/index.md) share
  only the marked points. They give a non-Baire example with a nonempty
  open Baire subspace.

These two modifications do not decide homogeneity of the original space.
The [Baire](../theorems/baire-lipham-cone-properties.md) and
[non-Baire](../theorems/nonbaire-lipham-cone-properties.md) cone constructions
give 30 further combinations under $V=L$, 24 of them not Baire. For example, the
[Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) as fibre gives two
separable first-countable completely regular nonnormal spaces which differ
only in the Baire property among the nineteen properties. The countable power
of the [rational line with the $K$-topology](../spaces/k-topology-on-the-rationals/index.md)
gives two second-countable Hausdorff examples that fail regularity. In both
cases the Baire example repeats a combination found in ZFC above, and the other
does not. The examples using the [scattered plane with a line collapsed](../spaces/scattered-plane-line-quotient/index.md)
and [Todorčević's strong S-space](../spaces/todorcevic-strong-s-space/index.md)
also use the continuum hypothesis.

### Nonseparable Lindelöf examples

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Take the product of a marked space with a nonempty totally disconnected
space $X$ of labels. Over each
mark identify the whole fibre to one point. In the port products of the
[Polish space](../operators/polish-lipham-port-product.md) and of the
[rational sheets](../operators/sheet-lipham-port-product.md), the marks
still meet the intersection of any two nondegenerate connected sets.
Off the marks, the product retains a copy of $X$ over each point.

For example, the [Alexandroff duplicate of the Cantor set](../spaces/alexandroff-duplicate-cantor/index.md)
gives nonseparable first-countable Lindelöf spaces, one Baire and one
non-Baire. First replacing an unmarked point by the Arens square gives
[Baire](../operators/polish-arens-port-product.md) and
[non-Baire](../operators/sheet-arens-port-product.md) Hausdorff examples
which fail regularity.

Under $V=L$ there is also a [normal binary Souslin tree](../axioms/binary-souslin-tree.md).
Take the sum of the [Suslin double arrow](../spaces/suslin-double-arrow/index.md)
with a single point or with a countably infinite discrete space as label
space. All four resulting port products are perfectly normal. The first pair
is first countable. The second pair fails first countability because a
countable neighbourhood base at a mark would force the label space to be
countably compact, both for the [Polish space](../theorems/polish-lipham-port-product-hereditarily-lindelof.md)
and for the [rational sheets](../theorems/sheet-lipham-port-product-hereditarily-lindelof.md).

## Countable dispersion under CH

Under the continuum hypothesis, every
[second-countable](../theorems/ch-second-countable-biconnected-implies-countable-dispersion-set.md)
Lipham space has a countable dispersion set. So does every
[separable homogeneous Lindelöf](../theorems/ch-biconnected-homogeneous-dispersion.md)
Lipham space. In the separable case,
[countable dense homogeneity](../theorems/ch-separable-cdh-biconnected-dispersion.md)
alone suffices, since homeomorphisms fixing a point can move a countable set
missing it into a given countable dense set. For perfectly normal Lindelöf Lipham spaces it suffices to assume
either [separability](../theorems/ch-separable-perfectly-normal-lindelof-biconnected-dispersion.md)
or [first countability](../theorems/ch-first-countable-perfectly-normal-lindelof-biconnected-dispersion.md).

## Locally connected spaces

Every locally connected Lipham space is
[hyperconnected](../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md).
Its dense subsets are connected and no two are disjoint. Under $V=L$ there
are [no measurable cardinals](../axioms/no-measurable-cardinals.md), so
[none of these spaces is Baire](../theorems/no-measurable-cardinals-locally-connected-biconnected-not-baire.md).

In ZFC, such a space cannot be
[both compact and homogeneous](../theorems/compact-locally-connected-t1-nondegenerate-biconnected-implies-not-homogeneous.md).
If it is [homogeneous and $\sigma$-compact](../theorems/sigma-compact-homogeneous-locally-connected-t1-nondegenerate-biconnected-implies-countable.md),
it is countable. Under the generalized continuum hypothesis the same is true
if it is [homogeneous and Lindelöf](../theorems/gch-lindelof-homogeneous-locally-connected-biconnected-implies-countable.md).

## Status of the classification

Of the 668 combinations left by the ZFC obstructions, 98 are realised in
ZFC. Under $V=L$, 48 further combinations are realised and 110 are
excluded. This settles the locally connected case, with twelve distinct
combinations, all realised in ZFC.

The other 412 combinations remain unresolved here. A combination left unresolved may still
have a known example or obstruction in the literature.
