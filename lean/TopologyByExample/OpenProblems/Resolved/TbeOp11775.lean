/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
import all TopologyByExample.OpenProblems.Resolved.FourSpaces

/-!
# Three countable spaces suffice for the embeddability bottleneck

Every topology on `ℕ` is comparable, under topological embeddability, with one of three fixed
ones: a countable space universal for second countable countable spaces, the discrete space and
the cofinite space.

If the specialization preorder of a topology on `ℕ` has an infinite antichain, the antichain is
an infinite `T₁` subspace and so contains a discrete or a cofinite copy of `ℕ`. Otherwise the
space is second countable. The reason is a fact about preorders: if a countable preorder has no
infinite antichain, then in every family of downward closed sets there are countably many members
whose finite unions cover each member. Applied at each point to the closed sets missing it, this
gives a countable neighbourhood base.

The universal space is the one used for four spaces in
`TopologyByExample.OpenProblems.Resolved.FourSpaces`: listing a countable base of a space in place
of all its open sets shows that it contains every second countable topology on `ℕ`. The proof
of `embeds_universal` adapts David R. MacIver’s `embeds_host` from that module.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Resolved.FourSpaces

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11775

variable {X : Type}

/-- The traces on `S` of any family of closed-under-`⤳` sets are covered by finite unions from a
countable subfamily. -/
private def Good [TopologicalSpace X] (S : Set X) : Prop :=
  ∀ 𝓕 : Set (Set X), (∀ F ∈ 𝓕, ∀ x y : X, y ∈ F → y ⤳ x → x ∈ F) →
    ∃ G ⊆ 𝓕, G.Countable ∧ ∀ F ∈ 𝓕, ∃ H ⊆ G, H.Finite ∧ F ∩ S ⊆ ⋃₀ H

/-- The points of `S` incomparable with `a` in the specialization preorder. -/
private def side [TopologicalSpace X] (S : Set X) (a : X) : Set X :=
  {b : X | b ∈ S ∧ ¬ a ⤳ b ∧ ¬ b ⤳ a}

private lemma good_of_side [Countable X] [TopologicalSpace X] {S : Set X}
    (h : ∀ a ∈ S, Good (side S a)) : Good S := by
  classical
  intro 𝓕 h𝓕
  have h₁ (a : X) : ∃ G ⊆ 𝓕, G.Countable ∧
      (a ∈ S → ∀ F ∈ 𝓕, ∃ H ⊆ G, H.Finite ∧ F ∩ side S a ⊆ ⋃₀ H) := by
    by_cases ha : a ∈ S
    · obtain ⟨G, hG, hc, hG'⟩ := h a ha 𝓕 h𝓕
      exact ⟨G, hG, hc, fun _ ↦ hG'⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun h ↦ (ha h).elim⟩
  choose G hG hGc hGcov using h₁
  have h₂ (a : X) : ∃ M ⊆ 𝓕, M.Countable ∧
      ((∃ F ∈ 𝓕, a ∈ F) → ∃ F ∈ M, a ∈ F) := by
    by_cases ha : ∃ F ∈ 𝓕, a ∈ F
    · obtain ⟨F, hF, haF⟩ := ha
      exact ⟨{F}, singleton_subset_iff.mpr hF, countable_singleton _, fun _ ↦ ⟨F, rfl, haF⟩⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun h ↦ (ha h).elim⟩
  choose M hM hMc hMa using h₂
  obtain ⟨T, hT, hTc, hTfull⟩ : ∃ T ⊆ 𝓕, T.Countable ∧
      ((∃ F ∈ 𝓕, ⋃₀ 𝓕 ∩ S ⊆ F) → ∃ F ∈ T, ⋃₀ 𝓕 ∩ S ⊆ F) := by
    by_cases ha : ∃ F ∈ 𝓕, ⋃₀ 𝓕 ∩ S ⊆ F
    · obtain ⟨F, hF, haF⟩ := ha
      exact ⟨{F}, singleton_subset_iff.mpr hF, countable_singleton _, fun _ ↦ ⟨F, rfl, haF⟩⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun h ↦ (ha h).elim⟩
  refine ⟨(⋃ a, G a ∪ M a) ∪ T,
    union_subset (iUnion_subset fun a ↦ union_subset (hG a) (hM a)) hT,
    (countable_iUnion fun a ↦ (hGc a).union (hMc a)).union hTc, fun F hF ↦ ?_⟩
  by_cases hfull : ⋃₀ 𝓕 ∩ S ⊆ F
  · obtain ⟨F', hF', hsub⟩ := hTfull ⟨F, hF, hfull⟩
    refine ⟨{F'}, singleton_subset_iff.mpr (Or.inr hF'), finite_singleton _, fun x hx ↦ ?_⟩
    rw [sUnion_singleton]
    exact hsub ⟨mem_sUnion_of_mem hx.1 hF, hx.2⟩
  · obtain ⟨a, ⟨haU, haS⟩, haF⟩ := not_subset.mp hfull
    obtain ⟨F₀, hF₀, haF₀⟩ := mem_sUnion.mp haU
    obtain ⟨F₁, hF₁, haF₁⟩ := hMa a ⟨F₀, hF₀, haF₀⟩
    obtain ⟨H, hH, hHf, hcov⟩ := hGcov a haS F hF
    refine ⟨insert F₁ H, insert_subset (Or.inl (mem_iUnion.mpr ⟨a, Or.inr hF₁⟩))
      (fun K hK ↦ Or.inl (mem_iUnion.mpr ⟨a, Or.inl (hH hK)⟩)), hHf.insert _, fun x hx ↦ ?_⟩
    rw [sUnion_insert]
    by_cases hax : a ⤳ x
    · exact Or.inl (h𝓕 F₁ (hM a hF₁) x a haF₁ hax)
    by_cases hxa : x ⤳ a
    · exact (haF (h𝓕 F hF a x hx.1 hxa)).elim
    exact Or.inr (hcov ⟨hx.1, hx.2, hax, hxa⟩)

private lemma good_univ [Countable X] [TopologicalSpace X]
    (h : ¬ ∃ a : ℕ → X, ∀ i j, i ≠ j → ¬ a i ⤳ a j) : Good (univ : Set X) := by
  by_contra hbad
  have hstep (S : {S : Set X // ¬ Good S}) : ∃ a ∈ S.val, ¬ Good (side S.val a) := by
    by_contra! hc
    exact S.property (good_of_side hc)
  choose a ha hnext using hstep
  let next (S : {S : Set X // ¬ Good S}) : {S : Set X // ¬ Good S} :=
    ⟨side S.val (a S), hnext S⟩
  let seq (n : ℕ) := next^[n] ⟨univ, hbad⟩
  have hseq (n : ℕ) : (seq (n + 1)).val = side (seq n).val (a (seq n)) := by
    rw [show seq (n + 1) = next (seq n) from Function.iterate_succ_apply' _ _ _]
  have hanti : Antitone fun n ↦ (seq n).val :=
    antitone_nat_of_succ_le fun n ↦ by
      rw [hseq]
      exact fun _ hx ↦ hx.1
  have hlt (i j : ℕ) (hij : i < j) :
      ¬ a (seq i) ⤳ a (seq j) ∧ ¬ a (seq j) ⤳ a (seq i) := by
    have hmem : a (seq j) ∈ (seq (i + 1)).val := hanti (Nat.succ_le_of_lt hij) (ha _)
    rw [hseq] at hmem
    exact hmem.2
  refine h ⟨fun n ↦ a (seq n), fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne hij with hij | hij
  · exact (hlt i j hij).1
  · exact (hlt j i hij).2

private lemma secondCountable [Countable X] [TopologicalSpace X]
    (h : ¬ ∃ a : ℕ → X, ∀ i j, i ≠ j → ¬ a i ⤳ a j) : SecondCountableTopology X := by
  have hex (x : X) : ∃ G ⊆ {C : Set X | IsClosed C ∧ x ∉ C}, G.Countable ∧
      ∀ F ∈ {C : Set X | IsClosed C ∧ x ∉ C}, ∃ H ⊆ G, H.Finite ∧ F ∩ univ ⊆ ⋃₀ H :=
    good_univ h _ fun F hF y z hz hzy ↦ hzy.mem_closed hF.1 hz
  choose G hG hGc hcov using hex
  let B : Set (Set X) := ⋃ x, (fun H ↦ (⋃₀ H)ᶜ) '' {H | H.Finite ∧ H ⊆ G x}
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ ?_) (fun x U hx hU ↦ ?_)
    · obtain ⟨x, H, ⟨hHf, hHG⟩, rfl⟩ := mem_iUnion.mp hV
      exact (hHf.isClosed_sUnion fun C hC ↦ (hG x (hHG hC)).1).isOpen_compl
    · obtain ⟨H, hHG, hHf, hsub⟩ :=
        hcov x Uᶜ ⟨hU.isClosed_compl, fun h ↦ h hx⟩
      refine ⟨(⋃₀ H)ᶜ, mem_iUnion.mpr ⟨x, H, ⟨hHf, hHG⟩, rfl⟩, ?_, ?_⟩
      · rintro ⟨C, hC, hxC⟩
        exact (hG x (hHG hC)).2 hxC
      · rw [compl_subset_comm]
        rwa [inter_univ] at hsub
  exact hB.secondCountableTopology
    (countable_iUnion fun x ↦ (countable_ofPred_finite_subset (hGc x)).image _)

private lemma embeds_universal (t : TopologicalSpace ℕ) (hc : @SecondCountableTopology ℕ t) :
    ∃ e : ℕ → ℕ, @IsEmbedding ℕ ℕ t host e := by
  let : TopologicalSpace ℕ := t
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis ℕ
  let S : Set (Set ℕ) := insert univ b
  have hS : IsTopologicalBasis S := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ ?_) (fun x U hx hU ↦ ?_)
    · rcases hV with rfl | hV
      · exact isOpen_univ
      · exact hb.isOpen hV
    · obtain ⟨V, hV, hxV, hVU⟩ := hb.exists_subset_of_mem_open hx hU
      exact ⟨V, mem_insert_of_mem _ hV, hxV, hVU⟩
  have : Countable S := (hbc.insert _).to_subtype
  have : Nonempty S := ⟨univ, mem_insert _ _⟩
  obtain ⟨B, hB⟩ := exists_surjective_nat S
  let A : ℕ → Set ℕ := fun i ↦ (B i).val
  let f : ℕ → ℕ := TopologyByExample.OpenProblems.Resolved.FourSpaces.code ∘ row A
  have he : preimage f '' range column = S := by
    ext U
    constructor
    · rintro ⟨_, ⟨F, rfl⟩, rfl⟩
      obtain ⟨k, hk⟩ := eventually_fixed A F
      have h : f ⁻¹' column F = A k := (column_preimage A F).trans (Set.ext hk)
      rw [h]
      exact (B k).property
    · intro hU
      obtain ⟨k, hk⟩ := hB ⟨U, hU⟩
      obtain ⟨F, hF⟩ := realizes A k
      exact ⟨_, mem_range_self F,
        (column_preimage A F).trans ((Set.ext hF).trans (congrArg Subtype.val hk))⟩
  refine ⟨f, @IsEmbedding.mk ℕ ℕ t host f (@IsInducing.mk ℕ ℕ t host f ?_)
    (fun _ _ h ↦ congrArg Prod.fst (code_inj h))⟩
  rw [host, induced_generateFrom_eq, he]
  exact hS.eq_generateFrom

/-- Three countably infinite spaces suffice for the embeddability bottleneck problem,
TBE-OP-11775. -/
public theorem proved :
    TopologyByExample.OpenProblems.SourceVariants.GalwayThreeSpaceBottleneckCountable := by
  refine ⟨![host, ⊥, TopologicalSpace.cofinite], fun s ↦ ?_⟩
  let : TopologicalSpace ℕ := s
  by_cases h : ∃ a : ℕ → ℕ, ∀ i j, i ≠ j → ¬ a i ⤳ a j
  · obtain ⟨a, ha⟩ := h
    have hi : Injective a := fun i j hij ↦ by
      by_contra hne
      exact ha i j hne (by rw [hij])
    have : T1Space (range a) := by
      refine t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ Subtype.ext ?_
      have h' : x.val ⤳ y.val := hxy.map continuous_subtypeVal
      obtain ⟨u, ⟨i, rfl⟩⟩ := x
      obtain ⟨v, ⟨j, rfl⟩⟩ := y
      rcases eq_or_ne i j with rfl | hij
      · rfl
      · exact (ha i j hij h').elim
    have : Infinite (range a) := (infinite_range_of_injective hi).to_subtype
    obtain ⟨u, hu, he⟩ := of_T1 (X := range a)
    have hc : induced (Subtype.val ∘ u) s = induced u instTopologicalSpaceSubtype :=
      induced_compose.symm
    rcases he with he | he
    · exact ⟨1, Or.inr (embeds (Subtype.val_injective.comp hu) (hc.trans he))⟩
    · exact ⟨2, Or.inr (embeds (Subtype.val_injective.comp hu) (hc.trans he))⟩
  · exact ⟨0, Or.inl (embeds_universal s (secondCountable h))⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp11775

end
