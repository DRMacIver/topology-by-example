/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Basic
public import TopologyByExample.Theorems.Networks

/-!
# Networks on ordered pair extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrderedCantorPairs.Extension

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Each new point only tests two old neighbourhoods. -/
theorem locallyFinite_base {ι : Type*} {B : ι → Set X} (h : LocallyFinite B) :
    LocallyFinite (fun i ↦ base '' B i) := by
  have ht (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ {i | (B i ∩ U).Nonempty}.Finite := by
    obtain ⟨V, hv, hf⟩ := h x
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
    exact ⟨U, ho, hx, hf.subset fun _ hi ↦ hi.mono (inter_subset_inter_right _ hu)⟩
  rintro (x | e)
  · obtain ⟨U, hu, hx, hf⟩ := ht x
    refine ⟨_, (embedding.isOpenMap _ hu).mem_nhds (mem_image_of_mem _ hx), hf.subset ?_⟩
    rintro i ⟨_, ⟨z, hz, rfl⟩, hw⟩
    exact ⟨z, hz, (base_injective.mem_set_image.mp hw)⟩
  obtain ⟨U, hu, hx, hf⟩ := ht e.left
  obtain ⟨V, hv, hy, hg⟩ := ht e.right
  let W := insert (tip e) (base '' (U ∪ V))
  have he : base ⁻¹' W = U ∪ V := by
    ext z
    simp [W]
  have hw : IsOpen W := by
    rw [open_iff, he]
    refine ⟨hu.union hv, fun d hd ↦ ?_⟩
    have : d = e := by simpa [W] using hd
    subst d
    exact ⟨mem_nhdsWithin_of_mem_nhds ((hu.union hv).mem_nhds (Or.inl hx)),
      mem_nhdsWithin_of_mem_nhds ((hu.union hv).mem_nhds (Or.inr hy))⟩
  refine ⟨W, hw.mem_nhds (mem_insert _ _), (hf.union hg).subset ?_⟩
  rintro i ⟨_, ⟨z, hz, rfl⟩, hw'⟩
  have hz' : z ∈ U ∪ V := he ▸ (show z ∈ base ⁻¹' W from hw')
  exact hz'.elim (fun h₁ ↦ Or.inl ⟨z, hz, h₁⟩) fun h₂ ↦ Or.inr ⟨z, hz, h₂⟩

/-- The new singletons form a locally finite family. -/
theorem locallyFinite_tips : LocallyFinite (fun e : Edge X ↦ ({tip e} : Set (Extension X))) := by
  rintro (x | e)
  · refine ⟨_, embedding.isOpen_range.mem_nhds (mem_range_self x), finite_empty.subset ?_⟩
    rintro i ⟨_, rfl, z, hz⟩
    cases hz
  have ho := (closed_tips ({e}ᶜ)).isOpen_compl
  refine ⟨_, ho.mem_nhds (?_ : tip e ∈ _), (finite_singleton e).subset ?_⟩
  · simp
  · rintro i ⟨_, rfl, hi⟩
    by_contra he
    exact hi ⟨i, he, rfl⟩

theorem network_iff : SigmaLocallyFiniteNetwork (Extension X) ↔
    SigmaLocallyFiniteNetwork X := by
  refine ⟨fun _ ↦ SigmaLocallyFiniteNetwork.of_isInducing embedding.isInducing, fun h ↦ ?_⟩
  obtain ⟨B, hn, hf⟩ := h.out
  let L : ℕ → Set (Set (Extension X))
    | 0 => range fun e ↦ {tip e}
    | n + 1 => range fun b : B n ↦ base '' (b : Set X)
  refine ⟨⟨L, ?_, ?_⟩⟩
  · rintro (x | e) U hu hx
    · obtain ⟨V, hv, hz, hs⟩ := hn x _ (hu.preimage embedding.continuous) hx
      obtain ⟨n, hV⟩ := mem_iUnion.mp hv
      exact ⟨_, mem_iUnion.mpr ⟨n+1, ⟨⟨V, hV⟩, rfl⟩⟩, mem_image_of_mem _ hz,
        image_subset_iff.mpr hs⟩
    · exact ⟨_, mem_iUnion.mpr ⟨0, ⟨e, rfl⟩⟩, mem_singleton _, singleton_subset_iff.mpr hx⟩
  · rintro (_ | n)
    · exact locallyFinite_tips.on_range
    · exact (locallyFinite_base (hf n)).on_range

end

end TopologyByExample.OrderedCantorPairs.Extension
