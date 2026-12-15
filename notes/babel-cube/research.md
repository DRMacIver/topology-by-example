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

Settled main properties: 63 of 68 for $\mathcal{B}$ and 62 of 68 for $\mathcal{C}$. Still unknown:

- for both: coherent, semiregular, second category, countable dispersion set;
- for $\mathcal{B}$: extremally disconnected;
- for $\mathcal{C}$: arc connected and locally arc connected.

## Not yet formalised, so not on the site

- Proposition 1, the self-similarity, and the basis of copies of $\mathcal{B}$ (respectively
  $\mathcal{C}$).
- The components of $\mathcal{B}$ are copies of $\mathcal{C}$, the component quotient is Cantor, and
  $\mathcal{B} \cong 2^{\mathbb{N}} \times \mathcal{C}$.
- The surjection $[0,1] \to \mathcal{C}$. Hahn–Mazurkiewicz is the obstacle; path connectedness is
  formalised.
- The universal embedding theorem. It needs infinitely many Sierpiński and indiscrete coordinates,
  for example from the factors $S^n$.
- The computation of $\pi_1$. McCord's theorem for finite T₀ spaces is already in
  `Slices/FiniteT0/McCord*.lean`. What is still missing: a finite model for each finitely presented
  group, and the passage from non-T₀ factors to their T₀ quotients. Cheaper partial results would
  follow from finite models already in the library: non-abelian $\pi_1$ from a model of the figure
  eight, and torsion from a model of $\mathbb{RP}^2$. Both transfer through the retract lemma, since
  $s_*$ is injective on $\pi_1$.
- Arc connectedness of $\mathcal{C}$. An arc exists, because $[0,1]$ embeds. Whether any two distinct
  points are joined by an arc needs an argument: endpoint control in the Sierpiński coordinates is
  the issue.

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
