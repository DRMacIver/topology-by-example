/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGuesses.Principle
public import TopologyByExample.Theorems.QSetExtent

/-!
# Universal sequences of Borel sets and `Q`-sets

A sequence of `ω₁` sets of reals `A γ` is universal if each sequence of `ω₁` bits is given by a real
`b`: the `γ`-th bit says whether `b ∈ A γ`. The principle that Borel guesses are missed says that
there is no universal sequence of Borel sets.

* If there is a universal sequence of countable unions of closed sets, then the codes of its members
  form an uncountable `Q`-set.
* If there is a universal sequence of Borel sets and `ℵ₁ < 𝔟`, then there is an uncountable `Q`-set.

For the second statement write `A γ` as the projection of a closed subset of `2^ω × ω^ω`, with a
code `c γ`. Given `b`, choose a witness in `ω^ω` for each `γ` with `b ∈ A γ`. As `ℵ₁ < 𝔟`, all
witnesses lie in a countable union of compact sets, and the set of the codes `c γ` with a witness in
a compact set is closed. In the same way analytic sets and countable unions of closed sets have the
same traces on each set of reals of size less than `𝔟`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample

open CardinalCharacteristics

/-- **Guesses by countable unions of closed sets are missed.** For each sequence of `ω₁` countable
unions of closed sets of reals there is a sequence of `ω₁` bits such that, for each real `b`, some
bit differs from the truth value of the statement that `b` belongs to the `γ`-th set. -/
@[expose] def FSigmaGuessesMissed : Prop :=
  ∀ K : OrdinalCombinatorics.OmegaOne → ℕ → Set (ℕ → Bool), (∀ γ n, IsClosed (K γ n)) →
    ∃ g : OrdinalCombinatorics.OmegaOne → Bool, ∀ b, ∃ γ, ¬(g γ = true ↔ ∃ n, b ∈ K γ n)

/-- If Borel guesses are missed, then so are guesses by countable unions of closed sets. -/
theorem BorelGuessesMissed.fSigmaGuessesMissed (h : BorelGuessesMissed) : FSigmaGuessesMissed := by
  intro K hK
  obtain ⟨g, hg⟩ := h (fun γ ↦ ⋃ n, K γ n) fun γ ↦ .iUnion fun n ↦ (hK γ n).measurableSet
  exact ⟨g, fun b ↦ by simpa only [mem_iUnion] using hg b⟩

/-- If each set of indices is given by a countable union of closed sets, then the points form an
uncountable `Q`-set. -/
private theorem exists_isQSubset {c : OrdinalCombinatorics.OmegaOne → ℕ → Bool}
    (h : ∀ g : OrdinalCombinatorics.OmegaOne → Bool, ∃ F : ℕ → Set (ℕ → Bool),
      (∀ n, IsClosed (F n)) ∧ ∀ γ, g γ = true ↔ ∃ n, c γ ∈ F n) :
    ∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := by
  classical
  have hi : Function.Injective c := fun γ δ hc ↦ by
    obtain ⟨F, -, hF⟩ := h fun ξ ↦ decide (ξ = γ)
    have := (hF δ).trans ((hc ▸ hF γ).symm)
    exact (by simpa using this : δ = γ).symm
  refine ⟨range c, fun hc ↦ ?_, fun S hS ↦ ?_⟩
  · have h1 := (mk_range_eq c hi).symm.trans_le (le_aleph0_iff_set_countable.mpr hc)
    rw [show #OrdinalCombinatorics.OmegaOne = ℵ₁ by
      simp [OrdinalCombinatorics.OmegaOne, RudinDowker.Index]] at h1
    exact (aleph0_lt_aleph_one.trans_le h1).false
  · obtain ⟨F, hF, hFS⟩ := h fun γ ↦ decide (c γ ∈ S)
    refine ⟨F, hF, ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
    · obtain ⟨γ, rfl⟩ := hS hx
      obtain ⟨n, hn⟩ := (hFS γ).mp (by simpa using hx)
      exact mem_iUnion.mpr ⟨n, hn, γ, rfl⟩
    · obtain ⟨n, hn, γ, rfl⟩ := mem_iUnion.mp hx
      simpa using (hFS γ).mpr ⟨n, hn⟩

/-- In a second countable space there is a list of open sets which contains, for each closed set and
each point outside it, a neighbourhood of the point which misses the closed set. -/
private theorem exists_list (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    ∃ U : ℕ → Set X, (∀ k, IsOpen (U k)) ∧
      ∀ C : Set X, IsClosed C → ∀ x, x ∈ C ↔ ∀ k, x ∈ U k → ¬Disjoint (U k) C := by
  obtain ⟨B, hBc, -, hB⟩ := TopologicalSpace.exists_countable_basis X
  obtain ⟨U, hU⟩ := (hBc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hmem (k) : U k ∈ insert ∅ B := hU ▸ mem_range_self k
  refine ⟨U, fun k ↦ ?_, fun C hC x ↦ ⟨fun hx k hk hd ↦ disjoint_left.mp hd hk hx, fun h ↦ ?_⟩⟩
  · rcases hmem k with h | h
    · rw [h]; exact isOpen_empty
    · exact hB.isOpen h
  · by_contra hx
    obtain ⟨V, hV, hxV, hVC⟩ := hB.exists_subset_of_mem_open hx hC.isOpen_compl
    obtain ⟨k, rfl⟩ : V ∈ range U := hU ▸ mem_insert_of_mem _ hV
    exact h k hxV (disjoint_left.mpr fun _ hy ↦ hVC hy)

/-- **A universal sequence of countable unions of closed sets gives an uncountable `Q`-set.** -/
theorem exists_isQSubset_of_not_fSigmaGuessesMissed (h : ¬FSigmaGuessesMissed) :
    ∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := by
  classical
  unfold FSigmaGuessesMissed at h
  push Not at h
  obtain ⟨K, hK, h⟩ := h
  obtain ⟨U, -, hUC⟩ := exists_list (ℕ → Bool)
  refine exists_isQSubset (c := fun γ j ↦ decide (Disjoint (U j.unpair.2) (K γ j.unpair.1)))
    fun g ↦ ?_
  obtain ⟨b, hb⟩ := h g
  refine ⟨fun n ↦ {c | ∀ k, b ∈ U k → c (Nat.pair n k) = false}, fun n ↦ ?_, fun γ ↦
    (hb γ).trans (exists_congr fun n ↦ ?_)⟩
  · simp only [ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply _) continuous_const
  · simp [hUC _ (hK γ n)]

/-- An analytic set of reals is the projection of a closed set. -/
private theorem exists_closed {A : Set (ℕ → Bool)} (hA : MeasureTheory.AnalyticSet A) :
    ∃ C : Set ((ℕ → Bool) × (ℕ → ℕ)), IsClosed C ∧ ∀ b, b ∈ A ↔ ∃ y, (b, y) ∈ C := by
  obtain ⟨β, _, _, f, hf, rfl⟩ := MeasureTheory.analyticSet_iff_exists_polishSpace_range.mp hA
  rcases isEmpty_or_nonempty β with _ | _
  · exact ⟨∅, isClosed_empty, by simp⟩
  · obtain ⟨q, hq, hqs⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
    exact ⟨{p | f (q p.2) = p.1},
      isClosed_eq ((hf.comp hq).comp continuous_snd) continuous_fst, fun b ↦ hqs.exists⟩

/-- **A universal sequence of Borel sets gives an uncountable `Q`-set** if `ℵ₁ < 𝔟`. -/
theorem exists_isQSubset_of_not_borelGuessesMissed (h : ¬BorelGuessesMissed)
    (hb : ℵ₁ < boundingNumber) : ∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := by
  classical
  unfold BorelGuessesMissed at h
  push Not at h
  obtain ⟨A, hA, h⟩ := h
  have : PolishSpace (ℕ → Bool) := {}
  choose C hC hAC using fun γ ↦ exists_closed (hA γ).analyticSet
  obtain ⟨U, hU, hUC⟩ := exists_list ((ℕ → Bool) × (ℕ → ℕ))
  let c (γ : OrdinalCombinatorics.OmegaOne) (k : ℕ) : Bool := decide (Disjoint (U k) (C γ))
  refine exists_isQSubset (c := c) fun g ↦ ?_
  obtain ⟨b, hbg⟩ := h g
  -- The closed set of the pairs of a code and a witness for `b`.
  let E : Set ((ℕ → Bool) × (ℕ → ℕ)) := {p | ∀ k, (b, p.2) ∈ U k → p.1 k = false}
  have hE : IsClosed E := by
    simp only [E, ofPred_forall]
    refine isClosed_iInter fun k ↦ ?_
    simp only [imp_iff_not_or, ofPred_or]
    exact (((hU k).preimage (by fun_prop)).isClosed_compl).union
      (isClosed_eq (by fun_prop) continuous_const)
  have hcE (γ y) : (c γ, y) ∈ E ↔ (b, y) ∈ C γ := by simp [E, c, hUC _ (hC γ)]
  -- One function bounds all witnesses.
  have hy (γ) : ∃ y, g γ = true → (b, y) ∈ C γ := by
    by_cases hg : g γ = true
    · obtain ⟨y, hy⟩ := (hAC γ b).mp ((hbg γ).mp hg)
      exact ⟨y, fun _ ↦ hy⟩
    · exact ⟨0, fun h' ↦ (hg h').elim⟩
  choose y hy using hy
  obtain ⟨z, hz⟩ := isEventuallyBounded_of_cardinal_lt (F := range y) (by
    refine (mk_range_le.trans_eq ?_).trans_lt hb
    simp [OrdinalCombinatorics.OmegaOne, RudinDowker.Index])
  refine ⟨fun m ↦ Prod.fst '' ((Set.univ ×ˢ Icc 0 fun n ↦ z n + m) ∩ E), fun m ↦ ?_, fun γ ↦
    ⟨fun hg ↦ ?_, fun ⟨m, hm⟩ ↦ ?_⟩⟩
  · exact (((isCompact_univ.prod isCompact_Icc).inter_right hE).image continuous_fst).isClosed
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hz _ ⟨γ, rfl⟩)
    refine ⟨(Finset.range N).sup (y γ), _, ⟨⟨mem_univ _, fun _ ↦ Nat.zero_le _, fun n ↦ ?_⟩,
      (hcE γ _).mpr (hy γ hg)⟩, rfl⟩
    rcases lt_or_ge n N with hn | hn
    · exact (Finset.le_sup (Finset.mem_range.mpr hn)).trans (Nat.le_add_left _ _)
    · exact (hN n hn).trans (Nat.le_add_right _ _)
  · obtain ⟨⟨_, w⟩, ⟨-, hw⟩, rfl⟩ := hm
    exact (hbg γ).mpr ((hAC γ b).mpr ⟨w, (hcE γ w).mp hw⟩)

end TopologyByExample
