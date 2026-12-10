/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.TbeOp4508.Construction

/-!
# A small infinite maximal family of mutually complementary topologies

There is a set `X` carrying an infinite family `ℱ` of mutually complementary topologies (for any
two distinct members, the coarsest topology finer than both is discrete and the finest topology
coarser than both is indiscrete) with `#ℱ < #X`, such that no further topology on `X` is
complementary to every member of `ℱ`.

The set is `X = (ℚ × ℚ) ⊕ Set (Set (ℚ × ℚ))`. For each rational `s` the topology `topS s` is the
Alexandrov topology of a preorder whose classes off the origin lie on the lines of slope `s`, with
the extra points sitting over the origin; distinct members of this family are complementary. By
Zorn's lemma the family extends to a maximal family `ℱ` of mutually complementary topologies,
which therefore admits no further complementary topology. To bound `#ℱ`, fix the point
`b = (-1, 0)`: every `topS 0`-open set containing `b` contains all the extra points, so for each
`t ∈ ℱ` other than `topS 0` the discreteness of `t ⊓ topS 0` forces `b` into the `t`-interior of
the plane. A set open in two distinct members of `ℱ` is open in their indiscrete join, so the map
sending `t` to the trace on the plane of the `t`-interior of the plane is injective. Hence
`#ℱ ≤ #(Set (ℚ × ℚ)) < #(Set (Set (ℚ × ℚ))) ≤ #X`.

The source read is S. Watson, "Problems I wish I could solve", in J. van Mill and G. M. Reed
(eds.), *Open Problems in Topology* (1990), Ch. 4, Problem 98, p. 64. The printed problem concerns
arbitrary topologies, with no separation axiom. The topologies used here are Alexandrov topologies
of preorders, which are not T₁; the T₁ analogue is not addressed. The answer is elementary for the
question as printed.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. No published source recording this answer was found. Not claimed as new (it
may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Cardinal
open TopologyByExample.OpenProblems.Opit1SetTheoretic

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4508

/-- Two topologies are complementary: in Mathlib's order on topologies (finer is smaller), their
meet is discrete and their join is indiscrete. -/
def Complementary (t₁ t₂ : TopologicalSpace Carrier) : Prop := t₁ ⊓ t₂ = ⊥ ∧ t₁ ⊔ t₂ = ⊤

/-- Complementarity is symmetric. -/
theorem Complementary.symm {t₁ t₂ : TopologicalSpace Carrier} (h : Complementary t₁ t₂) :
    Complementary t₂ t₁ :=
  ⟨inf_comm t₁ t₂ ▸ h.1, sup_comm t₁ t₂ ▸ h.2⟩

/-- A family of mutually complementary topologies. -/
def MutCompl (ℱ : Set (TopologicalSpace Carrier)) : Prop :=
  ∀ t₁ ∈ ℱ, ∀ t₂ ∈ ℱ, t₁ ≠ t₂ → Complementary t₁ t₂

/-- The seed family `{topS s | s ∈ ℚ}`. -/
def seed : Set (TopologicalSpace Carrier) := range topS

/-- The topologies `topS s` are pairwise distinct. -/
theorem topS_injective : Function.Injective topS := by
  intro s r h
  by_contra hsr
  have h₁ : topS s = ⊥ := by simpa [h] using topS_inf_eq_bot hsr
  have h₂ : topS s = ⊤ := by simpa [h] using topS_sup_eq_top hsr
  have hopen : IsOpen[topS s] {basePt} := by
    rw [h₁]
    trivial
  rw [h₂, TopologicalSpace.isOpen_top_iff] at hopen
  rcases hopen with h | h
  · exact (singleton_nonempty _).ne_empty h
  · have : (Sum.inr ∅ : Carrier) ∈ ({basePt} : Set Carrier) := h ▸ mem_univ _
    simp [basePt] at this

/-- The seed family is mutually complementary. -/
theorem mutCompl_seed : MutCompl seed := by
  rintro _ ⟨s, rfl⟩ _ ⟨r, rfl⟩ h
  exact topS_compl fun hsr => h (hsr ▸ rfl)

/-- There is a maximal mutually complementary family containing the seed. -/
theorem exists_maximal :
    ∃ ℱ, seed ⊆ ℱ ∧ Maximal (· ∈ {ℱ | seed ⊆ ℱ ∧ MutCompl ℱ}) ℱ := by
  refine zorn_subset_nonempty _ (fun c hc hchain ⟨A, hA⟩ => ?_) seed ⟨subset_rfl, mutCompl_seed⟩
  refine ⟨⋃₀ c, ⟨(hc hA).1.trans (subset_sUnion_of_mem hA), ?_⟩,
    fun _ hs => subset_sUnion_of_mem hs⟩
  rintro t₁ ⟨B₁, hB₁, ht₁⟩ t₂ ⟨B₂, hB₂, ht₂⟩ hne
  rcases hchain.total hB₁ hB₂ with h | h
  · exact (hc hB₂).2 t₁ (h ht₁) t₂ ht₂ hne
  · exact (hc hB₁).2 t₁ ht₁ t₂ (h ht₂) hne

/-- If `t ⊓ topS 0` is discrete, the base point lies in the `t`-interior of the plane. -/
theorem basePt_mem_interior {t : TopologicalSpace Carrier} (h : t ⊓ topS 0 = ⊥) :
    basePt ∈ @interior Carrier t (range Sum.inl) := by
  have hmem : {basePt} ∈ @nhds Carrier (t ⊓ topS 0) basePt := by
    rw [h]
    exact @IsOpen.mem_nhds _ ⊥ _ _ trivial rfl
  rw [nhds_inf, Filter.mem_inf_iff] at hmem
  obtain ⟨U, hU, V, hV, hUV⟩ := hmem
  obtain ⟨O, hOV, hO, hbO⟩ := (@mem_nhds_iff _ (topS 0) _ _).1 hV
  rw [@mem_interior_iff_mem_nhds _ t]
  refine Filter.mem_of_superset hU fun z hz => ?_
  cases z with
  | inl p => exact mem_range_self p
  | inr k =>
    have : (Sum.inr k : Carrier) ∈ ({basePt} : Set Carrier) :=
      hUV ▸ ⟨hz, hOV (inr_mem_of_basePt_mem hO hbO k)⟩
    simp [basePt] at this

/-- The trace on the plane of the `t`-interior of the plane. -/
def trace (t : TopologicalSpace Carrier) : Set (ℚ × ℚ) :=
  Sum.inl ⁻¹' @interior Carrier t (range Sum.inl)

/-- The trace determines the `t`-interior of the plane. -/
theorem image_trace (t : TopologicalSpace Carrier) :
    Sum.inl '' trace t = @interior Carrier t (range Sum.inl) := by
  refine image_preimage_eq_of_subset fun z hz => ?_
  exact interior_subset hz

/-- On a mutually complementary family containing `topS 0`, the trace map is injective. -/
theorem trace_injOn {ℱ : Set (TopologicalSpace Carrier)} (hℱ : MutCompl ℱ) (h0 : topS 0 ∈ ℱ) :
    InjOn trace ℱ := by
  intro t₁ ht₁ t₂ ht₂ heq
  by_contra hne
  have hW : @interior Carrier t₁ (range Sum.inl) = @interior Carrier t₂ (range Sum.inl) := by
    rw [← image_trace, ← image_trace, heq]
  have hopen : IsOpen[t₁ ⊔ t₂] (@interior Carrier t₁ (range Sum.inl)) :=
    isOpen_sup.2 ⟨@isOpen_interior _ t₁ _, hW ▸ @isOpen_interior _ t₂ _⟩
  rw [(hℱ t₁ ht₁ t₂ ht₂ hne).2, TopologicalSpace.isOpen_top_iff] at hopen
  rcases hopen with h | h
  · have hb : basePt ∈ @interior Carrier t₁ (range Sum.inl) := by
      by_cases h₁ : t₁ = topS 0
      · subst h₁
        rw [hW]
        exact basePt_mem_interior (hℱ t₂ ht₂ _ h0 (Ne.symm hne)).1
      · exact basePt_mem_interior (hℱ t₁ ht₁ _ h0 h₁).1
    rw [h] at hb
    exact hb
  · have : (Sum.inr ∅ : Carrier) ∈ range (Sum.inl : ℚ × ℚ → Carrier) :=
      @interior_subset _ t₁ _ _ (by rw [h]; exact mem_univ _)
    simp at this

/-- Watson's problem has a positive answer: there is a set carrying an infinite family of mutually
complementary topologies, of cardinality smaller than the set, admitting no further topology
complementary to all its members. -/
theorem proved : WatsonSmallInfiniteMaximalMutuallyComplementary := by
  obtain ⟨ℱ, hseed, ⟨-, hℱ⟩, hmax⟩ := exists_maximal
  refine ⟨Carrier, ℱ, ?_, ?_, hℱ, ?_⟩
  · exact (infinite_range_of_injective topS_injective).mono hseed
  · have h0 : topS 0 ∈ ℱ := hseed (mem_range_self 0)
    calc #ℱ ≤ #(Set (ℚ × ℚ)) := mk_le_of_injective (f := fun t : ℱ => trace t.val)
            fun a b h => Subtype.ext (trace_injOn hℱ h0 a.property b.property h)
      _ < #(Set (Set (ℚ × ℚ))) := by
            rw [mk_set (α := Set (ℚ × ℚ))]
            exact cantor _
      _ ≤ #Carrier := mk_le_of_injective Sum.inr_injective
  · rintro ⟨s, hs, hcompl⟩
    have hmem : insert s ℱ ∈ {ℱ | seed ⊆ ℱ ∧ MutCompl ℱ} := by
      refine ⟨hseed.trans (subset_insert _ _), ?_⟩
      rintro t₁ (rfl | ht₁) t₂ (rfl | ht₂) hne
      · exact absurd rfl hne
      · exact hcompl t₂ ht₂
      · exact Complementary.symm (hcompl t₁ ht₁)
      · exact hℱ t₁ ht₁ t₂ ht₂ hne
    exact hs (hmax hmem (subset_insert _ _) (mem_insert _ _))

end TopologyByExample.OpenProblems.Solutions.TbeOp4508
