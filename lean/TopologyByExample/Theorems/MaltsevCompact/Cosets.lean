/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Extension
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Retractions through small-subgroup quotients

A compact absolute neighbourhood extensor that is a retract of a compact
group is also a retract of the coset space of any sufficiently small
compact subgroup, times any prescribed compactum containing a copy of
the target. The extra factor keeps track of the original embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

variable {G X K : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [TopologicalSpace X] [TopologicalSpace K]

/-- A Vietoris neighbourhood of a singleton contains all nonempty compacta
in a suitable neighbourhood of the point. -/
theorem singleton_neighbourhood {x : X} {V : Set (NonemptyCompacts X)}
    (hV : V ∈ 𝓝 ({x} : NonemptyCompacts X)) :
    ∃ U ∈ 𝓝 x, ∀ A : NonemptyCompacts X, (A : Set X) ⊆ U → A ∈ V := by
  obtain ⟨_, ⟨u, ⟨hu, hne, ho⟩, rfl⟩, h, hsub⟩ :=
    NonemptyCompacts.isTopologicalBasis.mem_nhds_iff.mp hV
  have hx (T : Set X) (hT : T ∈ u) : x ∈ T := by
    obtain ⟨z, hz, hzT⟩ := h.2 T hT
    exact (show z = x from hz) ▸ hzT
  refine ⟨⋂ T ∈ u, T, (hu.isOpen_biInter ho).mem_nhds (mem_iInter₂.mpr hx), fun A hA ↦ ?_⟩
  have hT (T : Set X) (ht : T ∈ u) : (A : Set X) ⊆ T :=
    fun _ ha ↦ mem_iInter₂.mp (hA ha) T ht
  obtain ⟨T, ht⟩ := hne
  exact hsub ⟨(hT T ht).trans (subset_sUnion_of_mem ht),
    fun S hs ↦ A.nonempty.mono (subset_inter Subset.rfl (hT S hs))⟩

/-- Left translates as nonempty compact sets. -/
def translate (g : G) (A : NonemptyCompacts G) : NonemptyCompacts G :=
  A.map (g * ·) (continuous_const.mul continuous_id)

/-- Joint continuity for left translation of compacta. -/
theorem continuous_translate :
    Continuous (fun p : G × NonemptyCompacts G ↦ translate p.1 p.2) :=
  continuous_snd.nonemptyCompacts_map' (g := fun p g ↦ p.1 * g)
    (continuous_fst.fst.mul continuous_snd)

@[simp]
theorem translate_one (g : G) : translate g {1} = {g} := by
  apply NonemptyCompacts.ext
  simp [translate]

/-- The map taking a left coset to its compact set of representatives is continuous. -/
theorem continuous_coset (N : Subgroup G) (A : NonemptyCompacts G)
    (hA : (A : Set G) = N) :
    ∃ f : G ⧸ N → NonemptyCompacts G, Continuous f ∧
      ∀ g : G, f (QuotientGroup.mk g) = translate g A := by
  have hq := QuotientGroup.isQuotientMap_mk N
  choose s hs using hq.surjective
  have eq (g : G) : translate (s (QuotientGroup.mk g)) A = translate g A := by
    apply NonemptyCompacts.ext
    simp only [translate, NonemptyCompacts.coe_map, hA]
    exact (leftCoset_eq_iff N).mpr (QuotientGroup.eq.mp (hs _))
  exact ⟨fun q ↦ translate (s q) A, hq.continuous_iff.mpr
    ((continuous_translate.comp (continuous_id.prodMk continuous_const)).congr
      fun g ↦ (eq g).symm), eq⟩

variable [CompactSpace X] [CompactSpace G] [T2Space G] [CompactSpace K] [T2Space K]

/-- A retraction persists after quotienting by any sufficiently small compact
subgroup and adjoining the prescribed auxiliary factor. -/
theorem CompactANE.small_retract (hX : CompactANE X)
    {e : X → G} {r : G → X} (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e)
    {j : X → K} (hj : Continuous j) (hji : Injective j) :
    ∃ U ∈ 𝓝 (1 : G), ∀ N : Subgroup G, IsCompact (N : Set G) → (N : Set G) ⊆ U →
      ∃ R : (G ⧸ N) × K → X, Continuous R ∧
        ∀ x, R (QuotientGroup.mk (e x), j x) = x := by
  obtain ⟨V, hv, hV, F, hF, heq⟩ := hX.extend_incidence he hr hre hj hji
  let t : (G × K) × NonemptyCompacts G → NonemptyCompacts G × K :=
    fun p ↦ (translate p.1.1 p.2, p.1.2)
  have ht : Continuous t := (continuous_translate.comp
    (continuous_fst.fst.prodMk continuous_snd)).prodMk continuous_fst.snd
  have h : (univ : Set (G × K)) ×ˢ {({1} : NonemptyCompacts G)} ⊆ t ⁻¹' V := by
    rintro ⟨⟨g, k⟩, A⟩ ⟨-, ha⟩
    obtain rfl : A = {1} := ha
    simpa only [mem_preimage, t, translate_one] using hV g k
  obtain ⟨_, W, -, hw, h₁, h₂, hsub⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (hv.preimage ht) h
  obtain ⟨U, hu, hU⟩ := singleton_neighbourhood
    (hw.mem_nhds (singleton_subset_iff.mp h₂))
  refine ⟨U, hu, fun N hN hn ↦ ?_⟩
  let A : NonemptyCompacts G := ⟨⟨N, hN⟩, ⟨1, N.one_mem⟩⟩
  obtain ⟨f, hf, he'⟩ := continuous_coset N A rfl
  have hmem (p : (G ⧸ N) × K) : (f p.1, p.2) ∈ V := by
    rcases p with ⟨q, k⟩
    obtain ⟨g, rfl⟩ := (QuotientGroup.isQuotientMap_mk N).surjective q
    rw [he']
    exact hsub (show ((g, k), A) ∈ _ ×ˢ W from ⟨h₁ (mem_univ _), hU A hn⟩)
  refine ⟨fun p ↦ F ⟨(f p.1, p.2), hmem p⟩, hF.comp
    (((hf.comp continuous_fst).prodMk continuous_snd).subtype_mk _), fun x ↦ heq _ x ?_ _⟩
  rw [he']
  exact ⟨1, N.one_mem, mul_one _⟩

end TopologyByExample.MaltsevCompact
