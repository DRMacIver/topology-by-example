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
  injectivity, absorbed by $\mathcal C$). The converse is easy but is not formalised.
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

## Not formalised

- The full computation $\pi_1(\mathcal C) \cong \prod \pi_1(X)$ with the factors' groups identified:
  that every finitely presented group occurs (through McCord's theorem and a finite model of each
  presentation complex), and the higher homotopy groups. The library has McCord's theorem for
  finite T₀ spaces (`Slices/FiniteT0/McCord*.lean`) but no finite models of presentation
  complexes, and no product formula for $\pi_n$, $n \geq 2$. The site states only the product
  formula and the two local results.
- The converse of the universal embedding (subspaces of $\mathcal C$ are second countable of size
  at most $\mathfrak c$), which is immediate.

## Literature search

The search covered "product of all finite topological spaces", Sierpiński and Alexandroff cubes,
inverse limits of finite spaces, spectral spaces and finite approximation. It found no treatment
of this space or name for it. Most of the evidence is search-engine extracts, not full texts. The
ingredients are standard:

- **McCord**, Duke Math. J. 33 (1966) 465–474, doi:10.1215/S0012-7094-66-03352-7. Finite spaces have
  the weak homotopy types of finite simplicial complexes. Cited on both pages.
- **Barmak**, *Algebraic Topology of Finite Topological Spaces and Applications*, LNM 2032 (2011),
  doi:10.1007/978-3-642-22003-6. General reference. Cited on both pages.
- **Engelking**, *General Topology*, Theorem 2.3.26. Every T₀ space of weight at most $\mathfrak m$ embeds
  in the Alexandroff cube $F^{\mathfrak m}$. Cite it once the universal embedding is formalised; the
  theorem number is to be checked in the owner's copy.
- **Hochster**, Trans. AMS 142 (1969), and the Stacks Project, tag 0A2U. Spectral spaces are the
  inverse limits of finite T₀ spaces. This is context only: $\mathcal{B}$ is not T₀, so it is not
  spectral.
- Finite approximation of compacta by inverse limits of finite T₀ spaces is context only:
  Kopperman and Wilson, Topology Proc. 22 (1997); Clader's senior thesis; Chocano, Morón and Ruiz del
  Portal, arXiv:1802.04331.
- Wild fundamental groups give contrast: the Hawaiian earring, the harmonic archipelago and
  Griffiths' space. No source was found for the phenomenon of a whole group in every
  neighbourhood.
- π-Base (snapshot of 2026-11-28) has no Sierpiński power and no product of finite spaces.

Per the project rules, the pages make no claim that the space is new.

This note was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
