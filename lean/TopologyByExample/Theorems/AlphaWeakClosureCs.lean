/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClosureWitness
public import TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable cs*-character on traces

For countable traces, the first sequential closure can be much smaller
than the ordinary closure. We use the weak base of the original space
to construct networks on these traces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Test α₁ on the countable subspace formed by the rows and their common limit. -/
theorem one_of_countable_subspaces (h : ∀ C : Set X, C.Countable → Space .one C) :
    Space .one X := by
  constructor
  intro x s hs _
  let C := insert x (⋃ n, s n)
  let f : C → X := Subtype.val
  let y : C := ⟨x, mem_insert _ _⟩
  let r (n) := f ⁻¹' s n
  have hi : Function.Injective f := Subtype.val_injective
  have eq (n) : f '' r n = s n :=
    image_preimage_eq_of_subset fun z hz ↦
      ⟨⟨z, mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hz⟩)⟩, rfl⟩
  have hr (n) : (r n).Countable ∧ (r n).Infinite ∧ Converges y (r n) := by
    refine ⟨(hs n).1.preimage hi, .of_image f (by rw [eq]; exact (hs n).2.1), ?_⟩
    intro U hu
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨W, hw, hwu⟩ := mem_comap.mp hu
    exact (((hs n).2.2 _ hw).preimage hi.injOn).subset fun _ hz ↦
      ⟨hz.1, fun he ↦ hz.2 (hwu he)⟩
  have hC := h C ((countable_iUnion fun n ↦ (hs n).1).insert x)
  obtain ⟨A, ha, hc, hin, ht, hk⟩ := hC.out y r hr (by simp)
  refine ⟨f '' A, ?_, hc.image f, hin.image hi.injOn, ?_, ?_⟩
  · simpa only [image_iUnion, eq] using image_mono (f := f) ha
  · intro U hu
    refine ((ht _ (continuous_subtypeVal.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, hn⟩, rfl⟩
  intro n
  rw [← eq n, ← image_sdiff hi]
  exact (hk n).image f

/-- The weak base on the ambient space gives countable cs*-character
on every subset with countable sequential closure. -/
theorem csStar_of_seqClosure [RadialMore.Weak X] {C : Set X} (hc : (seqClosure C).Countable) :
    CountableCsStar C := by
  obtain ⟨L, hl, hw⟩ := RadialMore.Weak.witnesses (C := C) (V := fun _ ↦ univ)
    (hc.mono fun _ h ↦ h.1)
  intro x
  let f : C → X := Subtype.val
  have hi : Function.Injective f := Subtype.val_injective
  let K := insert (saturation {x.val}) L
  refine ⟨Set.preimage f '' K, (hl.insert _).image _, fun U hu hx S hs ht ↦ ?_⟩
  obtain ⟨O, ho, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
  have hS : (f '' S).Infinite := hs.image hi.injOn
  have hc' : Converges x.val (f '' S) := by
    intro V hv
    refine ((ht _ (continuous_subtypeVal.continuousAt.preimage_mem_nhds hv)).image f).subset ?_
    rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
    exact ⟨y, ⟨hy, hn⟩, rfl⟩
  suffices ∃ W ∈ K, W ⊆ O ∧ (W ∩ f '' S).Infinite by
    obtain ⟨W, hW, hwo, hit⟩ := this
    refine ⟨_, mem_image_of_mem _ hW, preimage_mono hwo, .of_image f ?_⟩
    rwa [image_preimage_inter]
  by_cases h : (saturation {x.val} ∩ f '' S).Infinite
  · exact ⟨_, mem_insert _ _, sInter_subset_of_mem ⟨ho, singleton_subset_iff.mpr hx⟩, h⟩
  let T := f '' S \ saturation {x.val}
  have hT : T.Infinite := by
    apply (hS.sdiff (not_infinite.mp h)).mono
    exact fun _ hz ↦ ⟨hz.1, fun h' ↦ hz.2 ⟨h', hz.1⟩⟩
  have hcl : x.val ∈ closure T := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨z, hz, hn⟩ := (hT.sdiff (hc' V hv)).nonempty
    exact ⟨z, by_contra fun he ↦ hn ⟨hz.1, he⟩, hz⟩
  have htc : T ⊆ C := sdiff_subset.trans (image_subset_iff.mpr fun z _ ↦ z.property)
  obtain ⟨W, hW, hwo, hit⟩ := hw x.val O ho hx T htc hcl disjoint_sdiff_left
    (fun _ ↦ by rw [sdiff_univ]; exact finite_empty)
  exact ⟨W, .inr hW, hwo, hit.mono (inter_subset_inter Subset.rfl sdiff_subset)⟩

/-- Use α₄ only on the countable subspaces. -/
theorem one_of_seqClosure [RadialMore.Weak X] [Space .four X]
    (h : ∀ C : Set X, C.Countable → (seqClosure C).Countable) : Space .one X := by
  refine one_of_countable_subspaces fun C hc ↦ ?_
  have : Space .four C := of_embedding IsEmbedding.subtypeVal
  exact (csStar_of_seqClosure (h C hc)).alphaOne

end TopologyByExample.Alpha
