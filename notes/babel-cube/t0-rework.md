# Babel cubes: the T₀ rework (plan)

Owner's decision (2026-12-15): the Babel cube $\mathcal B$ and the connected Babel cube $\mathcal C$
become the products of the finite **T₀** spaces (respectively the connected finite T₀ spaces), one
factor for each homeomorphism class. The present spaces, the products of all finite spaces, become
the products $\mathcal B \times I$ and $\mathcal C \times I$ with the indiscrete space $I$ of
cardinality $\mathfrak c$ (the content space `countable-power-indiscrete-pair`), as `product`
constructions, so that most of their values are derived.

## Mathematics (informal; to be checked and formalised)

- **The identification.** In the product $\mathcal B'$ of all finite spaces every class of
  indistinguishable points has $\mathfrak c$ points (infinitely many factors are indiscrete). A
  space all of whose classes have the same cardinality $\kappa$ is homeomorphic to its T₀ quotient
  times the indiscrete space on $\kappa$ points (open sets are saturated). The T₀ quotient of a
  product is the product of the T₀ quotients, here a countable product of finite T₀ spaces in which
  every class occurs infinitely often, hence homeomorphic to $\mathcal B$ by the normal-form theorem.
  Same for the connected versions.
- **Self-similarity** with T₀ padding: replace the indiscrete factor $I_p$ by the $p$-point chain
  (connected, T₀) in the prime trick. Everything else (normal form, absorption, open copies,
  compact open copies, Cantor decomposition $\mathcal B \cong 2^{\mathbb N} \times \mathcal C$,
  components) is unchanged in form.
- **Values that change.** T₀ becomes true; both cubes are **sober and spectral** (a product of
  finite T₀ spaces: compact; coherent; compact open cylinders form a base; quasi-sober because the
  coordinatewise generic points of the projections of an irreducible closed set give a generic point).
  Not T₁ (the Sierpiński space is a retract). Normal, semiregular, extremally disconnected: still
  false through the pseudocircle (T₀). No countable dispersion set: the same argument with a
  Sierpiński factor (a specialization pair is connected) in place of the indiscrete pair. Not
  semilocally simply connected: the factors pseudocircle × chain$_n$ replace pseudocircle × $I_n$.
- **Universal embedding, sharpened.** Every second-countable T₀ space embeds in a countable power of
  the Sierpiński space, which $\mathcal C$ absorbs: the subspaces of $\mathcal C$ are exactly the
  second-countable T₀ spaces (no cardinality hypothesis).
- **Injective paths in $\mathcal C$** (expected true, to be checked): between distinct points, run a
  path in all coordinates and, in infinitely many Sierpiński-type coordinates, choose the open set
  $\gamma_j^{-1}(1)$ freely in the interior (forced only near the ends), so that the coordinates
  separate the points of $[0,1]$. Whether the arcs can be taken to be **embeddings** (the definition
  of arc after PR #834) is open: when the endpoints' Sierpiński coordinates are all open points,
  every $\gamma_j^{-1}(1)$ contains neighbourhoods of both ends.
- **Homotopy.** Unchanged: the finite models of finitely presented groups are posets, and π₁ and π_n
  of products are coordinatewise.

## Execution

1. Integrate the homotopy parcels (H2–H6) under the present definitions.
2. One Lean refactor: generalise the cube over a homeomorphism-invariant class of finite spaces
   (codes `Σ n, TopologicalSpace (Fin (n+1))` satisfying the class), with the generic results
   (retracts, self-similarity given a padding family, Cantor decomposition, homotopy, properties
   from factors); instantiate at T₀ and T₀ ∧ connected (new `BabelCube`, `ConnectedBabelCube`) and
   at all and connected (`FullBabelCube`, `FullConnectedBabelCube`), and prove
   `FullBabelCube ≃ₜ BabelCube × (ℕ → WithTopology Bool ⊤)` and the connected analogue.
3. Content: rewrite `babel-cube` and `connected-babel-cube` for the T₀ spaces; add the two product
   spaces; move each result to the space it is about; independent check.

This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
