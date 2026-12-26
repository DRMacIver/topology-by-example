/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.SparseTwin088

/-!
# Compact lifts of countable π-bases

Restrict a continuous surjection from a compact space to a minimal closed set
still mapping onto its target. Over a Hausdorff target every nonempty open in
that restriction contains the preimage of a nonempty open of the target. This
pulls back a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff

/-- A compact space mapping onto a Hausdorff space of countable π-weight has a
closed subspace still mapping onto it, with the π-base pulled back from the target. -/
theorem compact_pi_lift {P Y : Type*} [TopologicalSpace P] [TopologicalSpace Y]
    [CompactSpace P] [T2Space Y] [CountablePiWeight Y] {p : P → Y}
    (hp : Continuous p) (hs : Function.Surjective p) :
    ∃ K : Set P, IsClosed K ∧ Function.Surjective (fun x : K ↦ p x.val) ∧
      CountablePiWeight K ∧ ∀ V : Set K, IsOpen V → V.Nonempty →
        ∃ U : Set Y, IsOpen U ∧ U.Nonempty ∧ (fun x : K ↦ p x.val) ⁻¹' U ⊆ V := by
  obtain ⟨K, hk, hsurj, hmin⟩ := Sapirovskii.exists_minimal_isClosed_image_eq_univ hp hs
  let q : K → Y := fun x ↦ p x.val
  have hq : Continuous q := hp.comp continuous_subtypeVal
  have hqs : Function.Surjective q := by
    intro y
    obtain ⟨x, hx, hxy⟩ := (show y ∈ p '' K by rw [hsurj]; trivial)
    exact ⟨⟨x, hx⟩, hxy⟩
  have hrefine (V : Set K) (hv : IsOpen V) (hne : V.Nonempty) :
      ∃ U : Set Y, IsOpen U ∧ U.Nonempty ∧ q ⁻¹' U ⊆ V := by
    let C := Subtype.val '' Vᶜ
    have hc : IsClosed C := hk.isClosedMap_subtypeVal _ hv.isClosed_compl
    refine ⟨(p '' C)ᶜ, (hc.isCompact.image hp).isClosed.isOpen_compl, ?_, ?_⟩
    · by_contra h
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
      have he := hmin C hc (image_subset_iff.mpr fun x _ ↦ x.property) h
      obtain ⟨x, hx⟩ := hne
      obtain ⟨y, hy, hyx⟩ := (show x.val ∈ C by rw [he]; exact x.property)
      exact hy (Subtype.val_injective hyx ▸ hx)
    · intro x hx
      by_contra h
      exact hx ⟨x.val, ⟨x, h, rfl⟩, rfl⟩
  refine ⟨K, hk, hqs, ?_, hrefine⟩
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiWeight.out (X := Y)
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.preimage q)⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(ho U hu).1.preimage hq, (ho U hu).2.preimage hqs⟩
  · intro V hv hne
    obtain ⟨U, huo, hun, hsub⟩ := hrefine V hv hne
    obtain ⟨W, hw, hwu⟩ := hb U huo hun
    exact ⟨_, mem_image_of_mem _ hw, (preimage_mono hwu).trans hsub⟩

end TopologyByExample.CoverGames.Hausdorff
