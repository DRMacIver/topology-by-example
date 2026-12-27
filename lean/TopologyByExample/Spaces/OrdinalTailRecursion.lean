/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCofinality
public import TopologyByExample.Spaces.RankedPUltra

/-!
# Passing prescribed bounds along the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem sequence (h : ¬ Short I) (f : I → I) (g : OmegaOne → I) :
    ∃ e : OmegaOne → I, (∀ a, g a < e a) ∧ ∀ a b, a < b → f (e a) < e b := by
  classical
  have next (b : OmegaOne) (u : Iio b → I) :
      ∃ i : I, g b < i ∧ ∀ a, f (u a) < i := by
    have := (OmegaOne.countable_Iio b).to_subtype
    obtain ⟨i, hi⟩ := above_countable h ((countable_range (f ∘ u)).insert (g b))
    exact ⟨i, hi _ (Or.inl rfl), fun a ↦ hi _ (Or.inr (mem_range_self a))⟩
  choose v hv hw using next
  let e : OmegaOne → I := WellFoundedLT.fix
    fun b t ↦ v b (fun a ↦ t a.val a.property)
  have he (b : OmegaOne) : e b = v b (fun a ↦ e a.val) := by
    unfold e
    rw [WellFoundedLT.fix_eq]
  refine ⟨e, fun a ↦ ?_, fun a b hab ↦ ?_⟩
  · rw [he]
    exact hv _ _
  rw [he b]
  exact hw b (fun t ↦ e t.val) ⟨a, hab⟩

theorem Long.bound (h : Long I) (f : OmegaOne → I) : ∃ b, ∀ a, f a < b := by
  obtain ⟨b, hb⟩ := h (range f) (mk_range_le.trans_eq omega_card)
  exact ⟨b, fun a ↦ hb _ (mem_range_self a)⟩

theorem long_of_bound [Nonempty I] (h : ∀ f : OmegaOne → I, ∃ b, ∀ a, f a < b) :
    Long I := by
  intro S hs
  obtain ⟨e⟩ : Nonempty (S ↪ OmegaOne) := (Cardinal.le_def _ _).mp (hs.trans_eq omega_card.symm)
  let g := Function.extend e Subtype.val (fun _ ↦ Classical.arbitrary I)
  obtain ⟨b, hb⟩ := h g
  refine ⟨b, fun i hi ↦ ?_⟩
  have he : g (e ⟨i, hi⟩) = i := e.injective.extend_apply _ _ _
  exact he ▸ hb (e ⟨i, hi⟩)

end TopologyByExample.OrdinalTail
