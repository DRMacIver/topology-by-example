# Erdős space (S000142): exact witness and proof plan

The pinned definition is the subspace of real normed sequence space ℓ² whose
coordinates are all rational. Its topology is the norm subspace topology,
not the product topology on rational sequences. A faithful implementation is
`{x : lp (fun _ : ℕ ↦ ℝ) 2 // ∀ n, ∃ q : ℚ, x n = q}`.

Verified source definition: pinned S000142. The source cites Engelking 6.2.19
and an online explanation. The online explanation was inaccessible through
the available web interface. No assertion is treated as a proof.

Compiled elementary proofs:
- Metrizability, Hausdorffness and second countability follow from the ambient
  separable real Hilbert space. Finite rational sequences give a direct dense
  countable subset if the pinned library lacks the separability instance.
- Coordinate maps separate points by rational cuts at irrational numbers,
  proving total separation and total disconnectedness.
- Rational scalar multiplication gives nonconstant convergent sequences and
  shows that no point is isolated. The same coordinate variation obstructs
  local connectedness and local injective path connectedness.
- The sets fixing the first coordinate to a given rational are closed and
  nowhere dense, and countably cover the space. Thus it is meagre in itself.
- Binary sequences with coordinate weights 2^(-n) give continuum cardinality;
  the ambient countable product gives the matching upper bound.

The two main obstructions are now formalised and compiled. For failure of
zero-dimensionality, a minimal-dyadic recursion produces finite vectors inside
a putative small clopen neighbourhood and nearby vectors outside it, both
converging to the same rational-coordinate ℓ² vector. For failure of
σ-compactness, given compact K_n, choose its nth rational coordinate outside
the compact coordinate image with absolute value below 2^(-n). The resulting
square-summable rational vector misses every K_n.

The original Erdős article, “The Dimension of the Rational Points in Hilbert
Space”, Annals of Mathematics41(1940),734–736, was retrieved from the Renyi
archive and its definition and boundary construction on pp734–735 checked.
The dyadic recursion is a simplification of that reciprocal-coordinate
construction. The staged bibliography records only this actually checked
article, alongside the pinned pi-Base attribution.

All57 main properties resolve in the scratch overlay, with no source
differences or redundant direct values. The full generated Lean check and strict-site build pass.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
