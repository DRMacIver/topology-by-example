# Further arguments and counterexamples

[Mathematical notes](../README.md) · [Illustrated notes](illustrated/README.md) · [Finite calculations](checks/README.md)

These working notes record what came out of investigating how much structure a construction preserves. Much of this part of the investigation ranged beyond the properties studied in the library. The notes are kept here for the arguments and examples. They make no claim to identify open problems.

## Some routes through the mathematics

* **From a finite space to a quotient.** [A ten-point poset](arguments/102.md#102-retract) has the fixed point property and loses it on passing to unordered pairs. The [proof in Lean](../../../lean/TopologyByExample/Theorems/SymmetricSquareFixedPoints.lean) settles existence without any search. The [small cases](arguments/102.md#102-search) explain why the example uses three levels. Compare [a simplicial complex whose double collapses](arguments/153.md#153-certificate), where the sequence of free faces is recorded in full.
* **Probability on a compact space.** The [coupling argument](arguments/108.md#108a) has a long [check of its set-theoretic assumptions](arguments/108.md#108-measures). A much shorter [side argument](arguments/108.md#108-141-side) uses Hahn–Banach to obtain a discrete family of probabilities. See also the [finite power argument for typical sequences](arguments/210.md#210-hulls).
* **Recognizing a product.** Try the [Helly compactum](arguments/201.md#201a) and the [extension to a cone and to countable powers](arguments/201.md#201-powers). For a dynamical version see the [triangle argument](arguments/143.md#143-triangle) for recognizing the diagonal in a symmetric square. The [separate check](arguments/143.md#143-triangle-review) and the [limit argument](arguments/143.md#143-limits) describe how little is needed from an asymptotic class.
* **The role of a shared fixed point.** In a group of sphere rotations one can compare meridians if [two poles are fixed](arguments/211.md#211-meridian). With just one pole, compare [escaping fixed points](arguments/211.md#211-escape) and the extra leverage of [an invariant probability](arguments/211.md#211-recurrence). Another use of common coordinates occurs in the [Cantor centralizer construction](arguments/tree-actions.md).
* **Sampling and reconstruction.** Even complete distance data from small samples can fail to distinguish [two metric trees](illustrated/branches.tex). For the length of a minimum spanning tree, [exact transfer across an edge](arguments/350.md#350-transfer) and a [weighted subtree calculation](arguments/350.md#350-subtree-review) give complementary tests. The [example with the same subtree count](arguments/350.md#350-twins) explains the value of keeping more than one test. Compare the [three-dimensional reconstruction](arguments/240.md#240-three) and the [higher-dimensional obstruction](arguments/240.md#240-switch-review) for flat tori.
* **Choice of coordinates.** The [area comparison on marked surfaces](illustrated/surface.tex) uses control of [twists](arguments/311.md#311-twist-review) and [areas](arguments/311.md#311-rectangles-review). A separate [heat flow argument](arguments/343.md#343-heat) proposes simultaneous transport for doubling measures on a manifold. The [review](arguments/343.md#343-manifold-review) treats the estimates in higher dimensions.
* **Finite obstructions.** The [marked annulus](arguments/337.md#337-six) has a small integer drawing. Its [exact checks](checks/337-replay.py) and the [rescaling argument](arguments/337.md#337-corner-review) go together. In another direction the [Menger sponge argument](arguments/145.md#145c) exhibits a problem with testing a putative extension one finite graph at a time.

## How to read the entries

A number identifies a line of investigation. The setting fixes the meanings of the hypotheses. The first observations explain possible approaches, including ones that failed. Capital letters on observations and lower-case suffixes on longer arguments distinguish contributions to the same calculation. Internal references to A and B often refer to the first two long arguments. References to numbered lines in reviews use the original lineation, before mathematical displays were reset.

Each argument should be read with the accompanying review and any later repairs. “Proposed solution” reflects an informal assessment of that particular argument. A partial result may be strengthened or superseded further down the same page. A failed approach carries no implication about the status of the question. References with links record the scope of the source check. Other names, possible references and catalogue comparisons in the working text are leads to check.

The [illustrated accounts](illustrated/README.md) collect longer developments, including some that supersede early arguments below. The [finite checks](checks/README.md) reproduce specific computations. This material is outside the published catalogue.

## Subject index

[General topology and selections](#general-topology-and-selections) · [Continua and manifolds](#continua-and-manifolds) · [Finite spaces and complexes](#finite-spaces-and-complexes) · [Measure and probability](#measure-and-probability) · [Dynamics](#dynamics) · [Group actions](#group-actions) · [Metric geometry](#metric-geometry) · [Analysis and fractals](#analysis-and-fractals) · [Surfaces and knots](#surfaces-and-knots)

### General topology and selections

- [A connected waist of the cube](arguments/235.md)
- [A square that loses a dimension](arguments/160.md)
- [Efficient covers at selected scales](arguments/230.md)
- [Weak dimension and the fixed point property](arguments/226.md)
- [A Cantor surjection with precisely countably infinite fibres](arguments/306.md)
- [A countable π-base in a Baire space](arguments/138.md)
- [Are dendrites determined by their squares?](arguments/349.md)
- [Clopen neighbourhoods in homogeneous P-spaces](arguments/134.md)
- [Clopen tests off the diagonal](arguments/125.md)
- [Continuous real images without nontrivial convergent sequences](arguments/139.md)
- [Contractibility and monotone normality](arguments/152.md)
- [Disjoint layers of a base and separation of families](arguments/120.md)
- [Is the space of monotone functions its own square?](arguments/201.md)
- [Local countability without separation](arguments/124.md)
- [Local separability without converging sequences](arguments/113.md)
- [Matching two colours at once](arguments/140.md)
- [Simultaneous sequential approximation from a dense set](arguments/144.md)
- [Subsequences of closed sets](arguments/105.md)
- [Testing sequential compactness on finite sets](arguments/256.md)
- [Typical sequences under arbitrary compact restrictions of positive measure](arguments/348.md)
- [What punctures can tell us about a square root of the Hilbert cube](arguments/121.md)
- [A large Hurewicz space with only finite compact sets](arguments/146.md)
- [When two Menger hyperspaces disagree](arguments/123.md)
- [Which partners test the Menger property?](arguments/137.md)
- [Baire groups with strong covering properties](arguments/127.md)

### Continua and manifolds

- [Exponential torsion in a union of equal balls](arguments/336.md)
- [A Cantor set near a dispersion point](arguments/158.md)
- [A cut point without compact connections](arguments/155.md)
- [A mixing tree map with at most two preimages](arguments/213.md)
- [A sharp modulus for a plane of pseudo-arcs](arguments/234.md)
- [Approximation with a prescribed symmetry](arguments/110.md)
- [Choosing a point on each moving arc](arguments/136.md)
- [How regular can a plane of pseudo-arcs be?](arguments/119.md)
- [A single wild point on a sphere of finite area](arguments/315.md)
- [A Cantor set whose linking escapes every finite cover](arguments/147.md)
- [Do approximate symmetries detect tame Cantor sets?](arguments/257.md)
- [Linking of unknotted fibres](arguments/219.md)
- [Recognizing ambient symmetries of the Menger sponge](arguments/145.md)
- [Spanning disks at infinity](arguments/133.md)
- [A common regular cover for manifolds of equal volume](arguments/345.md)
- [Diagonals on a contractible non-Hausdorff line](arguments/107.md)
- [Large cyclic homology with few vertices](arguments/344.md)
- [Recognizing a manifold by moves on its triangulations](arguments/244.md)
- [The cost of finding a fibred cover](arguments/334.md)
- [The manifold behind a pair of distinct points](arguments/303.md)
- [Torsion with few vertices](arguments/249.md)

### Finite spaces and complexes

- [A collapsible double with a noncollapsible half](arguments/153.md)
- [Collapsing a nerve in a singular metric](arguments/129.md)
- [How long can subdivision preserve fixed simplices?](arguments/150.md)
- [A delayed loss of the fixed point property](arguments/356.md)
- [Fixed points on the symmetric square of a poset](arguments/102.md) · [formal proof](../../../lean/TopologyByExample/Theorems/SymmetricSquareFixedPoints.lean)
- [How much topology can an unordered pair create?](arguments/232.md)
- [The cost of modelling a torus](arguments/157.md)
- [When subdivision stops changing the fixed simplex property](arguments/317.md)
- [A single hyperbolic surface for drawing every graph of a given genus](arguments/321.md)
- [Hearing a graph from the braids of its particles](arguments/208.md)
- [Knotless embeddings through the ends of a graph](arguments/351.md)
- [Recognizing a graph from at most three points](arguments/302.md)
- [Stability of reconstruction from transport distances](arguments/333.md)
- [Can a mirror undo a noncollapsible ball?](arguments/248.md)
- [How many triangles do we need in three-space?](arguments/222.md)
- [Changing a triangulation with a bounded supply of vertices](arguments/328.md)
- [Covering the tetrahedron many times with one sign](arguments/332.md)
- [From a collapsible double to a collapsible cylinder](arguments/301.md)
- [The cost of making a free involution simplicial](arguments/360.md)

### Measure and probability

- [Approximating a coupling by a sequence](arguments/108.md)
- [Balancing the atoms of signed measures](arguments/247.md)
- [Compact families of probability measures](arguments/149.md)
- [From finite samples to arbitrary measures](arguments/141.md)
- [What typical sampling says about a measure](arguments/210.md)
- [When equal weights cannot replace signed measures](arguments/159.md)
- [A weak first moment for random Lipschitz maps](arguments/340.md)
- [Consistent interpolation on finite sets](arguments/215.md)
- [Covering the sphere with a curve of multiplicity three](arguments/324.md)
- [Drawing the Brownian tree with its mass as area](arguments/251.md)
- [Extending a planar family of measures in quadratic transport distance](arguments/357.md)
- [Hearing a tree from lengths of random spanning trees](arguments/350.md) · [branches](illustrated/branches.tex), [shield](illustrated/shield.tex)
- [How fast must a choice of probability move?](arguments/307.md)
- [Lifting a family of laws to random Lipschitz maps](arguments/216.md)
- [Random involutions with prescribed transition probabilities](arguments/339.md)
- [Recognizing point masses through transport costs](arguments/319.md) · [wasserstein](illustrated/wasserstein.tex)
- [What regularity does doubling buy?](arguments/343.md) · [heat](illustrated/heat.tex)

### Dynamics

- [An unmarked multiplier spectrum on the circle](arguments/354.md)
- [Approximating a sphere map with two periodic points](arguments/323.md)
- [Attaining the entropy bound on the round sphere](arguments/255.md)
- [Dense periodic points in analytic dynamics of zero entropy](arguments/309.md)
- [Eventual expansion of every arc](arguments/246.md)
- [Minimal together but never alone](arguments/218.md) · [directions](illustrated/directions.tex)
- [Mixing on a sphere with all mass at two poles](arguments/228.md)
- [Mixing smoothly with just two invariant point masses](arguments/326.md)
- [Preserving zero entropy on extending to a disk](arguments/212.md)
- [Reading a circle map from the set of periodic points](arguments/233.md)
- [Simultaneous smoothing of commuting disk maps](arguments/318.md)
- [Smooth mixing with finitely many saddles](arguments/352.md)
- [Three invariant measures over a rotation](arguments/204.md)
- [Weak mixing in a smooth disk of zero entropy](arguments/205.md)
- [When is a motion of a solenoid algebraic?](arguments/260.md)
- [A time reversal of necessarily infinite order](arguments/135.md)
- [Can mixing coexist with unique decoding of pairs?](arguments/220.md)
- [Choosing probabilities on every closed set](arguments/241.md)
- [Expansiveness when the labels disappear](arguments/132.md)
- [Is a free involution just a change of bits?](arguments/231.md)
- [A continuum with exactly two independent minimal motions](arguments/128.md)
- [Can unordered pairs recover the original system?](arguments/143.md) · [triangle](illustrated/triangle.tex)
- [Entropy visible only on infinite sets](arguments/148.md)
- [Expansion on arcs and positive entropy](arguments/111.md) · [arcs](illustrated/arcs.tex)
- [Mixing on the Menger curve with one invariant measure](arguments/156.md)
- [One commutator for a whole orbit rearrangement](arguments/103.md)
- [Separate roots and a rational action](arguments/112.md)
- [Shadowing in a two-to-one factor](arguments/122.md)

### Group actions

- [Bounded orders in a commutator](arguments/202.md)
- [A common foliation for two translations](arguments/245.md)
- [A common invariant measure for individually equicontinuous motions](arguments/325.md)
- [A minimal plane action whose subgroups of rank two have dense orbits](arguments/330.md)
- [Can the group see the number of branches?](arguments/313.md)
- [Connected symmetries without paths](arguments/118.md)
- [Counting prime periods on a smooth sphere](arguments/214.md)
- [How many prime periods fit on a sphere?](arguments/104.md)
- [Minimal Heisenberg symmetries](arguments/227.md)
- [One coordinate system for all rotations](arguments/211.md) · [poles](illustrated/poles.tex)
- [Quantitative generators of carpet symmetries](arguments/254.md)
- [Two generators for the Sierpiński carpet](arguments/109.md)

### Metric geometry

- [Choosing a probability on a compact set](arguments/229.md)
- [Distance from an almost minimal filling to the disk](arguments/206.md)
- [Embedding trees of quadratic growth into three dimensions](arguments/342.md)
- [Euclidean blowups of a metric sphere](arguments/142.md)
- [Extending a line map across a weighted plane](arguments/305.md)
- [Filling a loop of point clouds](arguments/224.md)
- [Filling a sphere from the carpet with the critical exponent](arguments/346.md)
- [Filling spheres of finite subsets of the plane](arguments/310.md)
- [Fixed points without local compactness](arguments/115.md)
- [Recognizing a flat torus by random distances](arguments/240.md) · [three](illustrated/three.tex), [tori](illustrated/tori.tex)
- [Recognizing a tree from random spanning lengths](arguments/217.md)
- [Recovering a tree from its probability measures](arguments/259.md)
- [Recovering the surface from the space of all paths](arguments/358.md)
- [Spacing the vertices of an inscribed polytope](arguments/337.md) · [spacing](illustrated/spacing.tex)
- [The cost of filling a circle while preserving area](arguments/314.md)
- [The cost of forgetting labels in the plane](arguments/203.md)
- [The dimension cost of a wild Cantor set](arguments/101.md)
- [The first-order cost of wildness](arguments/225.md)
- [The hyperspaces of the interval and the circle](arguments/239.md)
- [When short geodesics are unique](arguments/238.md)

### Analysis and fractals

- [How much of a plane must the target contain?](arguments/353.md)
- [Identifying a surface at distortion two](arguments/312.md) · [cutting](illustrated/cutting.tex)
- [The shape of a Jordan curve from its free space](arguments/347.md) · [boundary](illustrated/boundary.tex)
- [A Diophantine shadow of the Koch curve](arguments/242.md) · [koch](illustrated/koch.tex)
- [A map from the carpet to the sphere at the limiting exponent](arguments/221.md)
- [Mapping a tetrahedral gasket onto an interval](arguments/243.md)
- [How much of the plane is present in the carpet?](arguments/250.md) · [dimension](illustrated/dimension.tex)
- [An area-preserving extension from a tree](arguments/117.md)
- [Area-preserving extensions from the Koch arc](arguments/258.md)
- [Smoothing a disk map without moving area](arguments/114.md)
- [Which sphere maps make the best use of a Lipschitz bound?](arguments/209.md)

### Surfaces and knots

- [A wild fixed circle with a hyperbolic complement](arguments/223.md)
- [How many sheets detect a knot?](arguments/253.md)
- [Packing rings linked in triples](arguments/236.md)
- [A small separating sphere for a thick unlink](arguments/335.md)
- [Four pieces in every plane](arguments/341.md)
- [How many extra crossings does an almost alternating unknot need?](arguments/322.md)
- [How many sheets identify a knot?](arguments/308.md)
- [How much extra rope allows any isotopy?](arguments/329.md)
- [Packing many curves linked three at a time](arguments/359.md)
- [Recovering an Alexander polynomial from prime power covers](arguments/331.md)
- [A symplectic basis controlled by diameter](arguments/320.md)
- [Can any two points serve as poles for short meridians?](arguments/327.md)
- [Do periodic counts hear the orientation of the leaves?](arguments/237.md)
- [Hearing the shape of a sphere from a random triangle](arguments/355.md)
- [How much can an isometric sphere turn?](arguments/252.md)
- [How often must a symplectic basis use the same edge?](arguments/207.md)
- [Lengths of separating geodesics](arguments/304.md)
- [Small disks bounded by fibres of a submersion](arguments/338.md)
- [Straightening a degree-one map while preserving area](arguments/316.md)
- [The price of preserving area in an isotopy class](arguments/311.md) · [surface](illustrated/surface.tex)

### Related constructions

- [Closed subgroups of the centralizer of a minimal Cantor system](arguments/tree-actions.md)
- [Compacta, symmetric powers and diagonals](arguments/structure.md)
- [Degree and triangulation bounds](arguments/finiteoperations.md)
- [Dynamical systems and entropy](arguments/motion.md)
- [Hopf maps and fillings](arguments/maps.md)
- [Packing, knots and trees](arguments/scale.md)
- [Projections, dimension and parametrizations](arguments/fractal.md)
- [Questions about surface maps](arguments/surface.md)
- [Spaces of measures and compact sets](arguments/everyday.md)
- [Symmetries of Cantor systems](arguments/symmetry.md)
- [The trivalent tree and the whole centralizer](arguments/tree-centralizer.md)

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
