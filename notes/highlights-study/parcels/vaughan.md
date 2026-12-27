# Parcel: Vaughan's space (a ZFC first countable, countably compact, non-normal Hausdorff space)

Working note by an AI agent (Claude), 2026-11-30. Lean: `lean/TopologyByExample/Wip/VaughanSpace.lean`
(module `TopologyByExample.Wip.VaughanSpace`, namespace `TopologyByExample.VaughanSpace`).

## The source

J. E. Vaughan, "A countably compact, first countable, nonnormal T₂-space", *Proceedings of the American
Mathematical Society* **75** (1979), no. 2 (July), 339–342. DOI 10.1090/S0002-9939-1979-0532163-0 (the file
name of our copy). AMS (MOS) subject classifications (1970): primary 54D15, 54A25; secondary 02K25. Received
13 July 1978; presented to the Society 25 January 1979. Author's address: University of North Carolina at
Greensboro.

Copy: `references/S0002-9939-1979-0532163-0.pdf`, four PDF pages, printed pp. 339–342, **printed page = PDF
page + 338**. The text layer is good for prose but drops Greek letters (ω₁ comes out as "to,", λ as "X",
Λ as "A"); rendered pages at `work/refs/vaughan-1979/page-N.png` (110 dpi) were used for every symbol.

## What the paper claims (p. 339, abstract and §1)

The space is first countable, countably compact, Hausdorff and not normal, and *also* locally compact, locally
countable, zero-dimensional, ω-bounded (every countable set has compact closure) and of cardinality ℵ₁.
Construction in ZFC (Rudin had a CH example; Ostaszewski and Wage ◇ examples; Dahroug MA+¬CH, separable).
§1, last paragraph: being ω-bounded **it is not separable**, and the paper explicitly leaves open whether there
is a ZFC *separable* example (this is the question that becomes Nyikos's problem). So the example has exactly
the row the study expects: Hausdorff, first countable, countably compact, not normal, not separable.

Secondary-source disagreement on local compactness / complete regularity: the paper's own abstract says locally
compact and zero-dimensional, so the space is Tychonoff (completely regular). The closing **Remark** (p. 342)
says that applying F. B. Jones's construction to the space gives a countably compact, first countable T₂
space that is *not completely regular*; that is a *different* space, which is presumably the source of the
confusion. We prove zero-dimensionality and weak local compactness in Lean.

## The construction (p. 340–341), in our words

Notation (p. 340, top): Λ = the countable limit ordinals (0 excluded); A = Λ together with the "even
successors" λ + 2n (λ ∈ Λ ∪ {0}, n ≥ 1); B = Λ ∪ {0} together with the "odd successors" λ + 2n − 1. The
carrier is X = (ω₁ × ω) ∪ H ∪ K ⊆ ω₁ × (ω + 2), with h_α = (α, ω) for α ∈ A and k_α = (α, ω + 1) for α ∈ B.

So: a column of points (α, i), i < ω, over every countable ordinal α; every non-limit column α has one extra
point (h_α if α is an even successor, k_α if α is 0 or an odd successor); every limit α has two extra points
h_α and k_α. H is the set of h's, K the set of k's.

*Lemma* (p. 340): a Hausdorff space Z with a countable base of compact open sets, and two disjoint closed sets
H, K, has a two-point compactification Z ∪ {p, q}, still with a countable base of compact open sets, in which
H ∪ {p} and K ∪ {q} are closed. Proof idea: Z is zero-dimensional and Lindelöf, so there is a clopen
partition Z = U ⊔ V with H ⊆ U, K ⊆ V; basic neighbourhoods of p are {p} ∪ (U minus finitely many basic
compact open sets), similarly q with V.

*Construction* (p. 340–341): by transfinite recursion on γ < ω₁, a topology T_γ on
X_γ = (γ × ω) ∪ {h_β : β < γ} ∪ {k_β : β < γ}, conditions (1)–(5) (p. 340–341): earlier X_β open in later
ones; each X_γ Hausdorff with a countable base of compact open sets, compact for successor γ; H_γ, K_γ closed;
the column over an even successor converges to its h, over an odd successor (or 0) to its k; ω₁ × ω with the
product topology (ω₁ with the order topology, ω discrete) is an open subspace.
- Limit γ (Case 1): the direct limit (a set is open iff its trace on every earlier X_α is).
- γ = λ + 1, λ limit (Case 2): first add the column over λ, with neighbourhoods (β, λ] × {i} of (λ, i);
  then apply the Lemma to add h_λ and k_λ.
- γ = λ + 2n or λ + 2n + 1 (Cases 3, 4): add a new column of isolated points converging to the new point
  k_{λ+2n−1} or h_{λ+2n}.
X = X_{ω₁} is the union, with the direct-limit topology.

*Properties* (p. 341): ⋃ T_α is a base, so first countable, zero-dimensional, Hausdorff; each X_{α+1} is a
compact open countable subspace, so locally compact, locally countable and ω-bounded (every countable set lies
in some X_{α+1}).

*Not normal* (p. 341–342): let U ⊇ H, V ⊇ K be open. Each even successor column eventually lies in U, so by
the pigeonhole principle there are n₀ and an uncountable F₀ of even successors whose columns lie in U from
height n₀ on; likewise n₁, F₁ for V and odd successors. Choose α₀ < α₁ < ... alternately from F₀ and F₁ and
let α be the supremum, n = max(n₀, n₁): every neighbourhood (β, α] × {n} of (α, n) meets U and V, so the
closures of U and V meet.

## Set-theoretic tools needed

Only ZFC and facts the project has: ω₁ as `OmegaOne` (countable initial segments, countable sets bounded,
successor/limit structure, ω₁ with its order topology). No cardinal characteristics, no special ultrafilters,
nothing cited from another paper except the Lemma's appeal to Hurewicz–Wallman (Ind Z = 0 for a zero-dimensional
Lindelöf space) to get the clopen partition, which we avoid (see below). Pigeonhole: an uncountable set split
into countably many pieces has an uncountable piece (Mathlib `Set.countable_iUnion`).

## Our formalisation: an explicit instance of the construction

The paper's recursion makes an arbitrary choice at each limit λ: the clopen partition (U, V) of
Y_λ = X_λ ∪ ({λ} × ω) and an enumeration of a base. Formalising a recursion on topologies would be painful, so
we make the choice explicit and uniform, and define the topology all at once by neighbourhood bases.

**Coherent finite-to-one functions.** A family e_λ : λ → ω (λ < ω₁) with (F) each e_λ finite-to-one, and
(C) e_λ and e_μ differ at only finitely many points below μ, for μ < λ. Built by recursion: enumerate the
ordinals below λ as c₀, c₁, ...; for γ < λ let j(γ) be the least j with γ ≤ c_j, and set
e_λ(γ) = max(j(γ), e_{c_{j(γ)}}(γ)) (with any value at γ = c_j itself). (F): e_λ(γ) ≤ n forces j(γ) ≤ n and
γ ∈ {c_j} ∪ {e_{c_j} ≤ n}, finitely many j. (C): for μ = c_J and γ < μ, j(γ) ≤ J; e_λ(γ) ≠ e_μ(γ) forces
γ = c_j, or e_{c_j}(γ) < j, or e_{c_j}(γ) ≠ e_μ(γ), each finite by induction (compare c_j and μ). (This is a
standard coherent sequence, a weak form of Todorcevic's.)

**The partition at λ.** Colour a point of Y_λ: h's are H-coloured, k's are K-coloured, points of limit
columns are H-coloured, points of even-successor columns are H-coloured, and the point (γ, i) of an odd
successor (or zero) column γ < λ is K-coloured iff i ≥ e_λ(γ). U_λ = H-coloured points.

**Neighbourhoods.** rank of (α, i), h_α, k_α is α.
- (α, i), α non-limit: isolated.
- (μ, i), μ limit: {(δ, i) : β < δ ≤ μ}, β < μ.
- the extra point t of a non-limit column α: {t} ∪ {(α, j) : j ≥ n}.
- h_λ (k_λ), λ limit: the points x with β < rank x ≤ λ, of colour H (K) at λ, and not of the form (δ, j)
  with j < n; indexed by β < λ and n.
These are the paper's neighbourhoods for this choice of U_λ: every compact subset of Y_λ lies in some
{rank ≤ β} ∪ ((β, λ] × n), so "U minus a compact set" and our sets give the same filter.

Why the colouring is clopen in Y_λ (the key lemma, `exists_colour_eq` in Lean): every point x of rank ≤ λ has
a basic neighbourhood on which the colour at λ is constant. For a limit column point (μ, i), μ ≤ λ: by (F)
only finitely many γ < μ have e_λ(γ) ≤ i, so above them the column is H-coloured. For the extra point of an odd
column α: from height e_λ(α) on, the column is K-coloured. For h_μ, k_μ with μ < λ: by (C), e_λ = e_μ above
some β < μ, so on that neighbourhood the colours at λ and at μ agree. This is exactly what is needed both for
the basic sets to form a neighbourhood system and for them to be closed.

## Plan and estimate (as made before writing Lean)

1. Coherent sequence (F), (C). 2. Points, rank, colour, basic sets, neighbourhood system, topology.
3. Basic sets clopen ⇒ zero-dimensional; T0; first countable. 4. Compactness of {rank ≤ α} by induction;
ω-bounded ⇒ countably compact; weakly locally compact; not separable. 5. Not normal (H, K closed;
pigeonhole; parity; alternating sequence). Estimate: one session. It went through as planned.

## Status (end of session, 2026-11-30): complete, no `sorry`

`lake build TopologyByExample.Wip.VaughanSpace` passes with no warnings; `lake exe runLinter
TopologyByExample.Wip.VaughanSpace` passes; the main results depend only on `propext`,
`Classical.choice`, `Quot.sound`. A scratch check (not committed) confirmed that
`S5.realises_vaughanSpace VaughanSpace.not_normalSpace VaughanSpace.not_separableSpace :
Realises VaughanSpace vaughanRow` and `S5.exists_realises_vaughanRows_of_vaughan (TopCat.of VaughanSpace) _`
typecheck, so the two pending rows of the study are realised (standard axioms).

Declarations (namespace `TopologyByExample`):
- `OmegaOne.coherentSeq`, `finite_coherentSeq_le`, `finite_coherentSeq_ne` (and tail forms
  `exists_lt_forall_lt_coherentSeq`, `exists_lt_forall_coherentSeq_eq`); `OmegaOne.toOrd_succ`;
  `Ordinal.mod_two_eq_zero_or_one`, `Ordinal.add_one_mod_two`;
  `OmegaOne.exists_isSuccLimit_of_not_bddAbove` (two unbounded sets of countable ordinals interleave
  below some limit). These are general and could move to `Spaces/OmegaOne.lean` / a theorem file.
- `tipColour`, `VaughanSpace` (inductive: `pt α i`, `tip α hα`, `top μ hμ b`), `VaughanSpace.rank`,
  `colour`, `OffStrip`, `basic`, `IsIndex`, `nhdsBasis`; `hasBasis_nhds`, `exists_colour_eq` (key lemma),
  `isOpen_basic`, `isClosed_basic`, `isClopen_basic`, `isTopologicalBasis_basic`.
- Instances: `instZeroDimensionalSpace`, `instT0Space`, `instFirstCountableTopology`,
  `instWeaklyLocallyCompactSpace`, `instCountablyCompactSpace`, `Nontrivial`.
- `isCompact_setOf_rank_le` (each X_{α+1} compact), `isOpen_setOf_rank_le`, `isCompact_closure_of_countable`
  (ω-bounded), `not_separableSpace`, `isClosed_setOf_isExtra` (H, K closed), `exists_not_bddAbove_of_isOpen`
  (pigeonhole), `not_normalSpace`.
- Consequences: `not_compactSpace`, `not_lindelofSpace`, `not_sigmaCompactSpace`,
  `not_secondCountableTopology`, `not_metrizableSpace`, `not_completelyNormalSpace`,
  `not_perfectlyNormalSpace`, `not_preconnectedSpace`, `not_pathConnectedSpace`, `not_locallyConnectedSpace`,
  `not_locallyPathConnectedSpace`; `example`s for `SeqCompactSpace`, `LocallyCompactSpace`,
  `TotallySeparatedSpace`, `T25Space`, `T35Space`.

## The 26-property row

Directly proved facts: T₀, zero-dimensional, first countable, countably compact (via ω-bounded), weakly
locally compact, not normal, not separable, nontrivial.

| property | value | how |
|---|---|---|
| T₀ | yes | direct (`instT0Space`) |
| T₁, Hausdorff, regular, completely regular | yes | T₀ + zero-dimensional ⇒ T₃.₅ (Mathlib instance) |
| Urysohn | yes | T₃ ⇒ T₂.₅ |
| normal | **no** | direct (`not_normalSpace`) |
| completely normal, perfectly normal | no | ⇒ normal |
| first countable | yes | direct |
| second countable | no | ⇒ separable |
| separable | **no** | direct (ω-bounded) |
| Lindelöf | no | regular Lindelöf ⇒ normal (or Lindelöf + countably compact ⇒ compact) |
| metrizable | no | ⇒ normal |
| compact | no | compact T₂ ⇒ normal |
| σ-compact | no | ⇒ Lindelöf |
| countably compact | yes | direct (ω-bounded) |
| sequentially compact | yes | first countable + countably compact |
| weakly locally compact | yes | direct (compact open initial parts) |
| connected | no | totally disconnected + nontrivial |
| path connected (project's `PathPreconnectedSpace`) | no | ⇒ preconnected |
| locally connected | no | locally connected + totally disconnected ⇒ discrete ⇒ normal |
| locally path connected | no | ⇒ locally connected |
| totally disconnected, totally separated | yes | zero-dimensional + T₀ (Mathlib) |
| zero-dimensional | yes | direct |

Secondary-source disagreement settled: the space **is** locally compact and completely regular (Tychonoff),
indeed zero-dimensional, as the paper's abstract says. The non-completely-regular space in the paper's closing
Remark (Jones's construction applied to this space) is a different space.

## Follow-ups

- [The ordinary columns](../../deferred-proofs/vaughan-columns.md) are open and dense.
  `VaughanSpace.isOpenEmbedding_columns` proves property (5).
- `VaughanSpace.exists_countable_compact_open_nhds` gives local countability and
  `Cardinals.Standard.mk_vaughan` gives cardinality ℵ₁.
- [The general lemma](../../deferred-proofs/two-point-extension.md) gives a compact extension
  and characterises when it can be dense. In this construction `VaughanSpace.two_point_stage`
  proves that the earlier stage is dense in the compact space at every limit column.

This follow-up was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
