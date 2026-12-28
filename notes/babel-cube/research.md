# The Babel cube: research note

The Babel cube $\mathcal{B}$ is the product of one copy of every nonempty finite topological space.
The connected Babel cube $\mathcal{C}$ is the product of one copy of every nonempty connected finite
space. The owner proposed the space in a short write-up, worked out with Astra, on 2026-12-15.
This note records what was checked, what is now on the site, the literature search, and what
remains.

## Check of the write-up

Every argument in the write-up was checked in this session and found correct:

- Proposition 1: $\mathcal{B} \cong \mathcal{B}^{\mathbb{N}}$, and $\mathcal{B} \times P \cong \mathcal{B}$
  for every countable product $P$ of nonempty finite spaces (likewise for $\mathcal{C}$ with
  connected factors).
- Theorem 2: the component quotient is the Cantor set, and $\mathcal{B} \cong 2^{\mathbb{N}} \times \mathcal{C}$.
- Proposition 3: there is a continuous surjection $[0,1] \to \mathcal{C}$, and every continuous map from
  $\mathcal{C}$ to a T₁ space is constant.
- The embedding of every second-countable space of cardinality at most $\mathfrak c$ in $\mathcal{C}$,
  using Sierpiński and indiscrete coordinates.
- Theorem 4: $\pi_1(\mathcal{C}, x) \cong \prod_{G} G^{\mathbb{N}}$ over the finitely presented groups.
  Every neighbourhood of every point carries a direct factor isomorphic to the whole of
  $\pi_n(\mathcal{C}, x)$, while no nontrivial element is in the image from every neighbourhood.

The one step that needs a word more is Proposition 1's "keeping all the choices disjoint". Powers
$X_i^m$ and $X_j^k$ can be homeomorphic, for example discrete spaces of sizes 2 and 4. The proof
already handles this: at each step only finitely many coordinates are used, and the powers of
$X_i$ have distinct cardinalities.

## On the site, verified in Lean

### First round

The module is `lean/TopologyByExample/Spaces/BabelCube.lean`, with the spaces
`content/spaces/babel-cube` and `content/spaces/connected-babel-cube`. The engine is the retract lemma:

- every nonempty finite space is a retract of $\mathcal{B}$;
- every nonempty connected finite space is a retract of $\mathcal{C}$.

Normality, T₀, preconnectedness and simple connectedness all pass from a product to such a
retract.

Values asserted directly:

- $\mathcal{B}$: compact; second countable; locally compact; cardinality $\mathfrak c$. Not T₀ (the
  indiscrete pair); not connected (the discrete pair); not normal (the pseudocircle); not locally
  connected (infinitely many disconnected factors, by `Pi.locallyConnectedSpace_iff`).
- $\mathcal{C}$: compact; second countable; locally compact; cardinality $\mathfrak c$; path connected;
  locally path connected; strongly connected. Not T₀; not normal; not hyperconnected; not simply
  connected; not semilocally simply connected. The last uses the factors
  pseudocircle × indiscrete($n$), which are pairwise non-homeomorphic, and a base point chosen in
  each non-simply-connected factor.
- Result: every continuous map from $\mathcal{C}$ to a T₁ space is constant. The general lemma is
  `BabelCube.pi_eq_of_t1Space`, for products of finite preconnected spaces.

### Second round (2026-12-15)

Six companion modules under `lean/TopologyByExample/Spaces/`, each written by a worker from an
informal proof and re-checked by the coordinator (`lake env lean`, then `lake build --wfail` and
`lake lint` on the modules):

- `BabelCubeSelfSimilar.lean`: the normal form $\prod_{(X,n) \in \mathcal F \times \mathbb N} X$; every
  countable product of nonempty finite spaces in which each class occurs infinitely often is
  homeomorphic to it; the tail $\prod_{X \notin E} X$ for finite $E$ is too (distinct-prime trick
  with indiscrete factors). Consequences for both cubes: $\mathcal B^{\mathbb N} \cong \mathcal B$,
  absorption of countable products of (connected) finite spaces, a base of open copies at every
  point, and (for $\mathcal B$) every nonempty compact open set is a copy.
- `BabelCubeCantor.lean`: $\mathcal C \times F \cong \mathcal C \times \pi_0 F$ for finite $F$;
  $\mathcal B \cong 2^{\mathbb N} \times \mathcal C$ via Brouwer's theorem (already in
  `Theorems/PolishSpacesZeroDimChar.lean`); the components are copies of $\mathcal C$ and the
  component space is Cantor.
- `BabelCubePeano.lean`: a continuous surjection $[0,1] \to \mathcal C$, through the Hilbert cube and
  the library's Hahn–Mazurkiewicz theorem.
- `BabelCubeUniversal.lean`: every second-countable space of size at most $\mathfrak c$ embeds in
  $\mathcal C$ (Sierpiński coordinates from a countable base, indiscrete coordinates for
  injectivity, absorbed by $\mathcal C$). The
  [full embedding equivalences](../deferred-proofs/universal-embedding.md) for both products
  over all finite spaces are now formalised, alongside the T₀ versions below.
- `BabelCubeHomotopy.lean`: $\pi_1$ of any product is the product of the $\pi_1$; for products of
  finite (Alexandrov) spaces the images of the local fundamental groups intersect trivially; each
  contains the subgroup trivial on a finite set $E$ of coordinates, which is the direct factor
  $\prod_{X \notin E} \pi_1(X)$.
- `BabelCubeProperties.lean`: both cubes coherent (ultrafilter argument), Baire and of second
  category (any product of finite spaces), not semiregular (pseudocircle at $a_0$), not extremally
  disconnected (open projection to the pseudocircle), no countable dispersion set (indiscrete pair
  and cardinality); $\mathcal C$ arc connected and locally arc connected (an injection of $[0,1]$ into
  the indiscrete coordinates, which have cardinality $\mathfrak c$).

All 68 main properties are now settled for both spaces.

### Third round (2026-12-15)

**Homotopy groups.** General library modules:
- `Theorems/HomotopyGroupProduct.lean`: $\pi_n$ of a product is the product.
- `Theorems/HomotopyGroupBasePoint.lean`: change of base point along a path.
- `Theorems/HomotopyGroupInseparable.lean`: Kolmogorov quotients and indiscrete factors do not
  change homotopy groups.
- `Slices/FiniteT0/PosetFundamentalGroupoid.lean`: the fundamental groupoid of a preorder with the
  upper-set topology is its free groupoid.
- `Slices/FiniteT0/PosetGroupPresented.lean` and `Slices/FiniteT0/PresentationModel.lean`: the
  vertex groups of finite preorders are exactly the finitely presented groups. A presentation is
  modelled by a bouquet of pseudocircles, one $4L$-point cycle for each relator of length $L$, and
  a cone point.
- `Slices/FiniteT0/FundamentalGroup.lean`: the fundamental groups of finite spaces are exactly the
  finitely presented groups.
- `Slices/FiniteT0/HomotopyGroups.lean`: through McCord's theorem, the homotopy groups of finite
  spaces are those of finite order complexes.

For $\mathcal C$ (`Spaces/BabelCubeHomotopyGroups.lean`), $\pi_1(\mathcal C) \cong
\prod_{(j,n) \in J \times \mathbb N} G_j$ over representatives $G_j$ of the finitely presented
groups. For $n \geq 1$, $\pi_n(\mathcal C)$ is the product of the $\pi_n$ of the factors. These
are the $\pi_n$ of connected finite order complexes, and each such group occurs for infinitely many
factors, at any base points.

**The T₀ rework** (the owner's decision; plan in `t0-rework.md`). $\mathcal B$ and $\mathcal C$
are now the products of the finite T₀ spaces, and of the connected ones. The products of all finite
spaces are $\mathcal B \times I$ and $\mathcal C \times I$, with $I$ the indiscrete continuum
(`Theorems/SeparationQuotientProduct.lean`). Chains replace the indiscrete padding in the prime
trick.

New values:
- Both cubes are T₀, sober and spectral, and not T₁ or T_D.
- Neither is scattered, homogeneous, countable dense homogeneous, a door space or rigid, and
  neither has the fixed-point property. A point is T_D exactly when all but finitely many of its
  coordinates are closed points.
- $\mathcal C$ is not biconnected.
- Neither cube has a countable dispersion set; the proof uses a Sierpiński pair.

Arcs and embeddings:
- Injective paths come from two families of gadget factors: fans with a closed bottom and open tips,
  and their duals.
- Distinct points of $\mathcal C$ are joined by an embedded arc exactly when neither lies in the
  closure of the other. So $\mathcal C$ is not connected by embedded arcs, even locally.
- The subspaces of either cube are exactly the second-countable T₀ spaces.
- $\mathcal B$ and $\mathcal C$ each embed in the other but are not homeomorphic.

The informal proofs are in the session notebooks M1 and C1; C1 is the independent check.

## Questions

- **A Brouwer-type characterisation (resolved).**
  - *Retracts fail even locally on countable products of finite T₀ spaces* (`Theorems/FinitePosetRefinement/BabelTail.lean`, Volume 3 Epilogue): adjoining a two-point chain $m_P < a_P < b_P$ above a point $m_P$ of each factor of $\mathcal C^{\mathbb N}$ (or $\mathcal B^{\mathbb N}$) produces a countable product of nonempty (connected) finite T₀ spaces in which every nonempty (connected) finite T₀ space is a retract of every nonempty open (in particular, compact open) subset, yet the maximal tuple $(b_P)$ has every lower cover midway in a three-point interval, ruling out a homeomorphism with $\mathcal C$ or $\mathcal B$.
  - *Direct factors characterise both cubes among countable products of finite T₀ spaces* (`Theorems/FinitePosetRefinement/Classification.lean`, `Arbitrary.lean`, Volume 3 Epilogue): a countable product $\prod_n F_n$ of nonempty (connected) finite T₀ spaces is homeomorphic to $\mathcal C$ (respectively $\mathcal B$) iff every nonempty (connected) finite T₀ space is a direct factor.
  - *Intrinsic Brouwer-type characterisation among all second-countable spectral spaces* (`Theorems/BabelCubeBrouwer.lean`, 2026-12-17): a nonempty second-countable spectral space $X$ is homeomorphic to a countable product of nonempty finite T₀ spaces iff every finite collection of compact open subsets of $X$ depends on a finite T₀ direct factor of $X$ (`DependsOnFiniteFactor`, equivalently every spectral map from $X$ to a finite T₀ space factors through a finite T₀ direct factor, `SpectralMapFactors`). Combining this with the direct-factor classification characterises $\mathcal B$ and $\mathcal C$ intrinsically among all second-countable spectral spaces. Neither condition can be dropped: $\mathcal C \times S_\omega$ and $\mathcal B \times S_\omega$ (where $S_\omega = \omega + 1$ with the Scott topology) are second-countable (connected, resp.) spectral spaces with all (connected) finite T₀ spaces as direct factors and a base of open copies at every point, yet fail to be homeomorphic to any product of finite T₀ spaces because they contain an infinite totally ordered specialisation interval.
  - *Topological strict refinement and single-set characterisation of $\mathcal C$* (`Theorems/BabelCubeRefinement.lean`, 2026-12-17): given any homeomorphism $e : G_1 \times Y_1 \simeq_t G_2 \times Y_2$ with $G_1, G_2$ nonempty connected finite T₀ spaces and $Y_1, Y_2$ nonempty connected T₀ spaces, Hashimoto's slice-closure lemma yields a continuous map from $Y_1$ into the space $\mathcal R$ of monotone rectangular bands on $G_1$. Because monotone rectangular bands (and bijections $A \to A'$) on a finite poset form antichains in the pointwise specialisation order, they are finite discrete spaces; connectedness of $Y_1$ and $Y_2$ forces constancy, giving a global topological strict refinement $G_1 \times Y_1 \simeq_t (A \times B \times C) \times Z$. Consequently, for any nonempty connected T₀ space $X$, splitting every *single* compact open subset off a finite T₀ direct factor (`DependsOnSingleFiniteFactor`) is equivalent to `DependsOnFiniteFactor`, sharpening the intrinsic characterisation of $\mathcal C$ to single compact open subsets.
- **Follow-up structural results on $\mathcal B$ and $\mathcal C$ (`Theorems/BabelCubeRefinement.lean`, 2026-12-17):**
  - *Compact open subsets of $\mathcal C$*: every nonempty compact open subset of $\mathcal C$ is homeomorphic to $D_n \times \mathcal C$ for some finite discrete space $D_n$ ($n \ge 1$); in particular every nonempty connected compact open subset is homeomorphic to $\mathcal C$, whereas pulling back the two maximal points of the 3-point V-poset $\{0 < 1, 0 < 2\}$ gives a nonempty compact open subset homeomorphic to $D_2 \times \mathcal C$ (contrasting with $\mathcal B$, where every nonempty compact open subset is homeomorphic to $\mathcal B$).
  - *Non-homogeneity of the compact open lattices (contrast with the Fraïssé limit of finite bounded distributive lattices)*: both $\mathcal B$ and $\mathcal C$ contain a dense proper nonempty compact open subset $U_1$ (the preimage of the open point in a Sierpiński factor) alongside disjoint nonempty compact open subsets $U_2, U_3$ (the preimages of the two maximal points in a 3-point V-poset factor). No self-homeomorphism maps $U_1$ to $U_2$, so by Stone duality neither compact open lattice is ultrahomogeneous — unlike the Fraïssé limit of finite bounded distributive lattices (whose dual spectral space is therefore not homeomorphic to $\mathcal B$ or $\mathcal C$).
  - *Infinite ascending specialisation chains*: using infinitely many Sierpiński coordinates in the normal form, both $\mathcal B$ and $\mathcal C$ contain infinite strictly ascending specialisation chains $c_0 < c_1 < c_2 < \cdots$, contrasting with the finiteness of every totally ordered specialisation *interval* in any product of finite T₀ spaces.
- **Open question: single compact open splitting for disconnected spectral spaces** (`content/problems/single-compact-open-factor-splitting.md`): does `DependsOnSingleFiniteFactor X` imply `DependsOnFiniteFactor X` for *disconnected* nonempty second-countable spectral spaces $X$? With `AllFactors X` added the answer is yes, so `DependsOnSingleFiniteFactor X ∧ AllFactors X` characterises $\mathcal B$ among nonempty second-countable spectral spaces (Evgenii Pavlov, TBE-OP-11238, `OpenProblems/Resolved/BabelUniversal.lean`, 2026-12-26). Partial reduction proved in `Theorems/BabelCubeRefinement.lean`: every connected component $C$ of $X$ inherits `DependsOnSingleFiniteFactor` and is therefore a countable product of nonempty connected finite T₀ spaces; under `AllFactors X`, every connected component is homeomorphic to $\mathcal C$ and no component is open. What remains open is gluing or refining factorisations across disconnected spaces, where the rectangular-band map $Y_1 \to \mathcal R$ is only locally constant.
- Whether $\pi_n(\mathcal C)$ contains every $\pi_n(S^k)$ as a direct factor: it would need a
  homeomorphism from the realisation of a finite model of $S^k$ onto the sphere, which the library
  does not have.

## Literature search

The search covered "product of all finite topological spaces", Sierpiński and Alexandroff cubes,
inverse limits of finite spaces, spectral spaces and finite approximation. It found no treatment
of this space or name for it. Most of the evidence is search-engine extracts, not full texts. The
ingredients are standard:

- **McCord**, Duke Math. J. 33 (1966) 465–474, doi:10.1215/S0012-7094-66-03352-7. Finite spaces have
  the weak homotopy types of finite simplicial complexes. Cited on both pages.
- **Barmak**, *Algebraic Topology of Finite Topological Spaces and Applications*, LNM 2032 (2011),
  doi:10.1007/978-3-642-22003-6. General reference. Cited on both pages.
- **The universality property is classical.** Alexandroff: every T₀ space of weight at most
  $\mathfrak m$ embeds in the Alexandroff cube $S^{\mathfrak m}$, where $S$ is the Sierpiński space.
  This is in Engelking, *General Topology*. The number 2.3.26 has not been checked against the
  owner's copy, so the pages do not cite it yet.
- **Scott**, "Continuous lattices" (1972) and "Data types as lattices" (SIAM J. Comput. 5, 1976).
  Every countably based T₀ space embeds in $P\omega = S^{\mathbb N}$, which is the content space
  `power-nat-scott`. The retracts of $P\omega$ are the countably based continuous lattices, and the
  injective T₀ spaces are the continuous lattices. Any second-countable T₀ space containing a copy
  of $P\omega$ is universal in this sense, including $\mathcal B$ and $\mathcal C$. They differ from
  $P\omega$ in other ways:
  - $P\omega$ is contractible and hyperconnected;
  - its finite retracts are the finite lattices, so the pseudocircle is not among them;
  - it is injective, which $\mathcal C$ cannot be, since it is not contractible.

  What may be new is the combination of universality with absorption and with every connected
  finite T₀ space being a retract. This has not been searched for, and the pages make no such
  claim.
- **Hochster**, Trans. AMS 142 (1969), and the Stacks Project, tag 0A2U. Spectral spaces are the
  inverse limits of finite T₀ spaces. Both cubes are spectral (see the third round).
- Finite approximation of compacta by inverse limits of finite T₀ spaces is context only:
  Kopperman and Wilson, Topology Proc. 22 (1997); Clader's senior thesis; Chocano, Morón and Ruiz del
  Portal, arXiv:1802.04331.
- Wild fundamental groups give contrast: the Hawaiian earring, the harmonic archipelago and
  Griffiths' space. No source was found for the phenomenon of a whole group in every
  neighbourhood.
- π-Base (snapshot of 2026-11-28) has no Sierpiński power and no product of finite spaces.

Per the project rules, the pages make no claim that the space is new.

This note was written by Claude (Anthropic's AI model) and updated by Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
