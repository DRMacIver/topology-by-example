# Zariski versus Markov topology: four catalogue problems and the Shelah-group route

Four problems of the catalogue (`catalogue.json`) ask about groups in which some unconditionally
closed set is not algebraic, that is, groups whose Markov and Zariski topologies differ. All four
reduce, by short elementary arguments, to a single object: a group of cardinality `ℵ₁` that has
no non-discrete Hausdorff group topology but whose Zariski topology is not discrete. Such a group
is constructed in ZFC in the literature (Section 3). Section 4 describes the original prerequisite
estimate for that route. The four catalogue questions now have Lean solutions by
a different construction (Section 5).

## 1. The problems

Definitions used below, as the library states them (`OpenProblems/Opit2Ch38To55.lean`, and
inlined verbatim in `OpenProblems/TopologicalGroups.lean`). A word is a list of letters from
`G ⊕ Bool`: `inl c` is the constant `c`, `inr true` is the variable `x`, and `inr false` is
`x⁻¹`. Its solution set is the set of `x` for which the product of its letters, read left to
right, equals `1`. `IsAlgebraicSet F` says that `F` is an intersection, over some family of finite
sets of words, of the union of the solution sets of the words in each finite set. These are
exactly the closed sets of the Zariski topology (`GroupTopologies.isClosed_zariskiTopology_iff` in
`Solutions/PermTopology/Zariski.lean`). `IsUnconditionallyClosed F` says that `F` is closed in
every Hausdorff group topology on `G`. All groups live in `Type`.

| id | Lean declaration (`TopologyByExample.OpenProblems.`…) | statement | expected verdict |
|---|---|---|---|
| `TBE-OP-0052` | `TopologicalGroups.MoscowZfcUnconditionallyClosedNonAlgebraic` | some group has an unconditionally closed set that is not algebraic | true |
| `TBE-OP-2012` | `TopologicalGroups.DikranjanShakhmatovClassMClosedUnderSubgroups` | if every unconditionally closed subset of `G` is algebraic, the same holds in every subgroup of `G` | false |
| `TBE-OP-2395` | `Opit2Ch38To55.DikranjanShakhmatovMinCardZariskiNeqMarkovIsAlephOne` | as `0052`, with `#G = ℵ₁` | true |
| `TBE-OP-3268` | `Opit2Ch38To55.DikranjanShakhmatovMinCardZariskiNeqMarkovIsC` | as `0052`, with `#G = 𝔠` | true |

Write `ℳ` for the class of groups in which every unconditionally closed set is algebraic. Then
`2012` asks whether `ℳ` is closed under subgroups. No witness is trivial: finite, countable,
abelian, free and symmetric groups all lie in `ℳ`, so a witness for `0052`, `2395` or `3268` is
an uncountable non-abelian group of a less familiar kind.

## 2. The common object and three reductions

Call a group `H` *suitable* if

- (a) every Hausdorff group topology on `H` is discrete (`H` is *non-topologizable*), and
- (b) `H ∖ {1}` is not algebraic.

Condition (b) is equivalent to `{1}` not being Zariski-open, and hence, since left translations
are Zariski homeomorphisms (`GroupTopologies.continuous_zariskiTopology_mul_left`), to the
Zariski topology of `H` not being discrete. Condition (a) is equivalent to the Markov topology
of `H` being discrete. The object needed is a suitable group of cardinality `ℵ₁`.

**R1 (the witness).** If `H` is suitable, then `F = H ∖ {1}` is unconditionally closed and not
algebraic. Indeed, by (a) every Hausdorff group topology on `H` is discrete, so `F` is closed
in it; and (b) says that `F` is not algebraic. Proof of the equivalence in (b): if `{1}` is
Zariski-open, its complement `F` is Zariski-closed. Conversely, suppose
`F = ⋂_{S ∈ 𝓕} ⋃_{w ∈ S} E(w)`, where `E(w)` is the solution set of `w`. Since `1 ∉ F`, some
`S ∈ 𝓕` has `1 ∉ U := ⋃_{w ∈ S} E(w)`. Then `F ⊆ U ⊆ H ∖ {1} = F`, so `U = F`, and
`{1}` is the complement of a finite union of solution sets, hence Zariski-open.

So a suitable group of cardinality `ℵ₁` gives `0052` and `2395` directly.

**R2 (cardinality `𝔠`).** Let `H` be suitable, let `A` be any group, and put `G = H × A` and
`F = (H ∖ {1}) × {1}`. Then `F` is unconditionally closed and not algebraic in `G`.

- *Unconditionally closed.* Let `t` be a Hausdorff group topology on `G`. The subgroup
  `K = H × {1}`, with the subspace topology, is a Hausdorff topological group isomorphic to `H`
  as a group; transporting the topology along the isomorphism gives a Hausdorff group topology
  on `H`, which is discrete by (a). So `K` is a discrete subgroup of a Hausdorff group and is
  therefore closed (Mathlib: `Subgroup.isClosed_of_discreteTopology`). Every subset of `K`, in
  particular `F`, is closed in `K` and hence in `G`.
- *Not algebraic.* Let `ι : H → G`, `h ↦ (h, 1)`. Evaluating a word `w` over `G` at `(h, 1)`
  gives `(v(h), a_w)`, where `v` is the word over `H` obtained by replacing each constant
  `(c, a)` with `c`, and `a_w ∈ A` is the product, in order, of the `A`-components of the
  constants of `w`; `a_w` does not depend on `h`. So the preimage under `ι` of the solution set
  of `w` is the solution set of `v` if `a_w = 1`, and is empty otherwise. If
  `F = ⋂_{S ∈ 𝓕} ⋃_{w ∈ S} E(w)`, taking preimages under `ι` gives
  `H ∖ {1} = ⋂_{S ∈ 𝓕} ⋃_{w ∈ S, a_w = 1} E(v)`, where each inner index set is the image of a
  finite set and so finite. Then `H ∖ {1}` is algebraic in `H`, contradicting (b).

With `#H = ℵ₁` and `A = Multiplicative ℝ`, `#G = ℵ₁ · 𝔠 = 𝔠` (Mathlib: `Cardinal.mk_real`,
`Cardinal.aleph_one_le_continuum`). So a suitable group of size `ℵ₁` also settles `3268`. This
step is needed: the construction in Section 3 gives groups of size `λ⁺` for regular `λ`, and `𝔠`
need not be of that form.

**R3 (subgroups).** Let `H₀` be suitable with `#H₀ = ℵ₁`, and let `G = Equiv.Perm H₀`.

- `G ∈ ℳ`: this is exactly what the library's
  `TopologyByExample.OpenProblems.Solutions.TbeOp2455.proved` gives for `X = H₀`. Its statement
  `TopologicalGroups.DikranjanShakhmatovSymmetricGroupUncountableZariskiEqMarkov` says that for
  every `X : Type` with `#X = ℵ₁`, every unconditionally closed subset of `Equiv.Perm X` is
  algebraic, in the same inlined form as the hypothesis of `2012`. (The underlying general result
  is `TopologyByExample.GroupTopologies.isClosed_zariskiTopology_perm_of_isUnconditionallyClosed`,
  for every infinite `X`.)
- By Cayley's theorem, `MulAction.toPermHom H₀ H₀` is injective (`MulAction.toPerm_injective`),
  so its range `K ≤ G` is isomorphic to `H₀`.
- Suitability is invariant under group isomorphism: a Hausdorff group topology transports along
  an isomorphism `e`, and `e` maps the solution set of a word `w` onto the solution set of the
  word obtained by applying `e` to each constant of `w`. So `K` is suitable and, by R1,
  `K ∖ {1}` is unconditionally closed and not algebraic in `K`.

Hence `G` and `K` refute the statement of `2012`. This is the argument by which Banakh, Guran and
Protasov, and later Shakhmatov and Yañez, deduce from Hesse's group that `ℳ` is not closed under
subgroups (Section 3); no size condition beyond `H₀` being infinite is needed, and `ℵ₁` is used
here only to match the statement of `TbeOp2455.proved`.

All three reductions were checked by an independent AI agent that did not write them, and
rechecked for this note against the Lean definitions quoted in Section 1; none needed changing.
Neither check is a Lean proof.

## 3. Literature

- **Markov's problem.** Markov asked in 1945 whether every unconditionally closed subset of a
  group is algebraic. Countable groups and abelian groups are in `ℳ`. These facts, and the
  history below, were taken from Shakhmatov and Yañez (arXiv:2111.15277, v3, 2022), §1–2, which
  were read. Their Example 1.2 states Hesse's theorem: for every regular cardinal `κ` there is a
  non-topologizable group `G_κ` in which `{1}` is not an intersection of at most `κ` Zariski-open
  sets, so its Zariski topology is not discrete. They prove that free groups are in `ℳ`
  (Theorem 1.3), and their Theorem 2.3 embeds every group in a group of `ℳ` via Cayley's theorem
  and the result of Banakh, Guran and Protasov on symmetric groups.
- **Hesse.** G. Hesse, *Zur Topologisierbarkeit von Gruppen*, Dissertation, Universität Hannover,
  1979. Not read. The construction there is unpublished apart from the dissertation.
- **Dikranjan and Toller.** D. Dikranjan and D. Toller, *Markov's problems through the looking
  glass of Zariski and Markov topologies*, Ischia Group Theory 2010, World Scientific, 2012,
  pp. 87–130. Not read; Shakhmatov and Yañez say that their Example 1.2 is taken from Theorem 3.1
  there.
- **Banakh, Guran and Protasov.** *Algebraically determined topologies on permutation groups*,
  Topology Appl. 159 (2012), arXiv:1201.0087: the Zariski and Markov topologies of every infinite
  symmetric group are the pointwise topology (Theorem 2.1, Corollary 3.1), and Corollary 3.2
  embeds any group in a symmetric group. This is the result formalised in
  `Solutions/PermTopology/` and used in R3.
- **Sipacheva** (arXiv:math/0605558, 2006) modified Shelah's CH construction to give a
  counterexample to Markov's problem under CH. Not read; cited by both papers above.
- **Poór and Rinot.** M. Poór and A. Rinot, *A Shelah group in ZFC*, arXiv:2305.11155. The arXiv
  abstract page, checked on 2026-12-09, lists only v1 (18 May 2023) and no journal reference; its
  comments point to the second author's web page for updates. Read for this note: the
  introduction; the statements of Lemma 2.10, Lemma 3.2, Theorem 4.3 and Theorem 5.1; Lemma 5.11
  with its proof; Corollaries 5.12–5.14. An independent AI referee looked through §2–§5 for the
  outline in Section 4; the recursive construction of §5.1–5.3 was not checked line by line.
  Theorem 5.1 builds a torsion-free Shelah group of size `κ` (every subset of full size has an
  `n`-fold product equal to the whole group, for a fixed `n`) from colourings with the properties
  that Theorem 4.3 supplies in ZFC for `κ = λ⁺`, `λ` regular. Corollary 5.12: for every infinite
  regular `λ` there is a Shelah group of size `λ⁺`, in particular of size `ℵ₁` (`λ = ℵ₀`).
  Lemma 5.11, about the group of Theorem 5.1, gives that this group is non-topologizable (in the
  sense of Hausdorff group topologies) and that `G ∖ {1}` is unconditionally closed but not
  algebraic. With `κ = ℵ₁` this is a suitable group of size `ℵ₁`, which by Section 2 settles all
  four problems in ZFC. The introduction credits Hesse with the first ZFC non-topologizable group
  and describes the non-algebraicity argument as following Sipacheva.

## 4. What a formalisation would need

The known ZFC constructions (Hesse; Poór and Rinot) are transfinite small-cancellation
constructions over free products with amalgamation. A staged outline following Poór and Rinot:

1. **Ordinary small cancellation over free groups.** The `C′(1/6)` condition, van Kampen
   diagrams or an equivalent combinatorial argument, and Greendlinger's lemma, as in Lyndon and
   Schupp, *Combinatorial group theory* (1977), Chapter V. This is a substantial project on its
   own.
2. **The amalgam version.** Canonical forms in `K ∗_H L`, malnormal subgroups, the `C′(1/k)`
   condition over an amalgam and the Greendlinger-type Lemma 2.10 (which Poór and Rinot cite
   rather than prove), its Corollary 2.11, and the amalgamation Lemma 3.2 descended from Hesse's
   lemma.
3. **The colourings and the transfinite construction.** Todorcevic's walk function `ρ` on `λ⁺`
   (subadditive and locally small), a strong colouring `λ⁺ ↛ [λ⁺; λ⁺]²_{λ⁺}` due to Rinot and
   Todorcevic, clubs from elementary submodels (Theorem 4.3), and the recursion of §5 with its
   verification that the result is `10120`-Shelah.
4. **The topological half.** Non-topologizability from the Shelah property and the malnormal
   filtration (short), and non-algebraicity (Lemma 5.11(2)), which needs a second
   small-cancellation argument: a descending chain of normal subgroups with trivial intersection
   in each stage group, making it topologizable.
5. **Assembly.** R1–R3 above, which are short given the library's existing results.

**What Mathlib has at the pin** (`d747d5237e0ed5c590edf2e8a9bf17702373c0a4`), checked by search
of the pinned sources: free groups with reduction and cyclically reduced words (`FreeGroup`,
`GroupTheory/FreeGroup/`), presented groups (`PresentedGroup`), free products (`Monoid.CoprodI`),
amalgamated products with a normal-form theorem (`Monoid.PushoutI`, `Monoid.PushoutI.NormalWord`,
`Monoid.PushoutI.of_injective`, `Monoid.PushoutI.Reduced.eq_empty_of_mem_range`), HNN extensions
with Britton's lemma (`HNNExtension`), regular cardinals, and club and stationary sets
(`SetTheory/Cardinal/Cofinality/Club.lean`). Nothing was found on small cancellation,
Greendlinger's lemma, van Kampen diagrams (the only match, `CategoryTheory/Limits/VanKampen.lean`,
is about van Kampen colimits in category theory), malnormal subgroups, walks on ordinals or
square-bracket partition relations. Apart from the amalgam normal forms, stages 1–4 would be built
from scratch.

**Size.** A rough estimate by an AI agent, not a measurement: 40,000–100,000 lines of Lean,
with small cancellation needed twice (stages 2 and 4).

**Simpler routes considered, and why they fail.**

- *A countable group.* Countable groups are in `ℳ`, so countable non-topologizable groups
  (Ol'shanskii's, or Klyachko and Trofimov's torsion-free one) have discrete Zariski topology.
- *Products of countable non-topologizable groups.* A finite product is countable. An infinite
  direct product, or restricted direct sum, of non-trivial groups carries the subspace topology
  of the product of discrete groups, a non-discrete Hausdorff group topology, so (a) fails.
- *Dropping the Shelah property.* In Poór and Rinot non-topologizability comes from the Shelah
  property together with the malnormal filtration; no other mechanism for an uncountable group
  is known to us that avoids small cancellation.
- *Sipacheva's mechanism* modifies Shelah's construction and uses CH.
- *Symmetric, free or abelian groups* are all in `ℳ` and cannot serve as `H`.

## 5. Status

The central extension in Evgenii Pavlov’s solution of 0052 also gives 3268
and 2012, as explained in [the construction survey](literature-constructions.md).
For 2395, [the ordered grid](../deferred-proofs/markov.md) replaces the parameter
group by tests of initial segments of ω₁ with finitely many exceptions.
The proof in `Theorems/MarkovGrid` applies to every nonempty linear order
without a last point in which each countable subset is bounded above.
`OpenProblems/Resolved/MarkovAlephOne` specializes it to the countable ordinals.
The stronger non-topologizability property of Section 2 is unnecessary for
these four questions. This leaves the Shelah group construction itself separate.

This note was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman). The status update was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
