/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Connected

/-!
# Transport of deletion ideals and removal in a subspace

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

namespace Ideal

variable {X Y : Type*} (I : Ideal X)

/-- Restrict an ideal along an injection. -/
def pull (e : Y → X) (he : Function.Injective e) : Ideal Y where
  small B := I.small (e '' B)
  lower := fun _ _ h ↦ I.lower (image_mono h)
  union := by
    intro A B ha hb
    rw [image_union]
    exact I.union ha hb
  finite := fun _ h ↦ I.finite (h.image e)
  bound := by
    intro D hd
    obtain ⟨J, hj, hb⟩ := I.bound (fun n ↦ e '' D n) hd
    refine ⟨e ⁻¹' J, I.lower (image_preimage_subset _ _) hj, fun n ↦ ?_⟩
    simpa only [preimage_sdiff, preimage_image_eq _ he] using (hb n).preimage he.injOn
  tests := by
    obtain ⟨R, hr⟩ := I.tests
    refine ⟨fun n F ↦ R n (e '' F), fun B ↦ (hr _).trans ⟨?_, ?_⟩⟩
    · intro h n
      obtain ⟨F, hf, hfin, ht⟩ := h n
      refine ⟨e ⁻¹' F, (preimage_mono hf).trans (preimage_image_eq _ he).subset,
        hfin.preimage he.injOn, ?_⟩
      simpa only [image_preimage_eq_of_subset (hf.trans (image_subset_range _ _))] using ht
    · intro h n
      obtain ⟨F, hf, hfin, ht⟩ := h n
      exact ⟨_, image_mono hf, hfin.image _, ht⟩

/-- Transfer an ideal to a larger space, ignoring all the points off the image. -/
def push (e : X → Y) (he : Function.Injective e) : Ideal Y where
  small B := I.small (e ⁻¹' B)
  lower := fun _ _ h ↦ I.lower (preimage_mono h)
  union := fun _ _ ha hb ↦ I.union ha hb
  finite := fun _ h ↦ I.finite (h.preimage he.injOn)
  bound := by
    intro D hd
    obtain ⟨J, hj, hb⟩ := I.bound (fun n ↦ e ⁻¹' D n) hd
    refine ⟨e '' J ∪ (range e)ᶜ, ?_, fun n ↦ ?_⟩
    · simpa only [preimage_union, preimage_image_eq _ he, preimage_compl, preimage_range,
        compl_univ, union_empty] using hj
    · apply ((hb n).image e).subset
      rintro y ⟨hy, hn⟩
      obtain ⟨x, rfl⟩ : y ∈ range e := by
        by_contra ha
        exact hn (Or.inr ha)
      exact ⟨x, ⟨hy, fun hx ↦ hn (Or.inl (mem_image_of_mem e hx))⟩, rfl⟩
  tests := by
    obtain ⟨R, hr⟩ := I.tests
    refine ⟨fun n F ↦ R n (e ⁻¹' F), fun B ↦ (hr _).trans ⟨?_, ?_⟩⟩
    · intro h n
      obtain ⟨F, hf, hfin, ht⟩ := h n
      exact ⟨_, image_subset_iff.mpr hf, hfin.image e,
        by simpa only [preimage_image_eq _ he] using ht⟩
    · intro h n
      obtain ⟨F, hf, hfin, ht⟩ := h n
      exact ⟨_, preimage_mono hf, hfin.preimage he.injOn, ht⟩

open Topology TopologicalSpace

/-- Positive deletion relative to a subspace. -/
theorem exists_preconnected_sdiff [TopologicalSpace X] [SecondCountableTopology X]
    [CompletelyNormalSpace X] {S A : Set X} (ha : A ⊆ S) (hA : ¬I.small A)
    (h : ∀ D ⊆ A, I.small D → IsPreconnected (S \ D)) :
    ∃ B ⊆ A, B.Countable ∧ ¬I.small B ∧ IsPreconnected (S \ B) := by
  let e : S → X := Subtype.val
  have hr : range e = S := Subtype.range_coe
  have hc (D : Set S) : IsPreconnected (e '' Dᶜ) ↔ IsPreconnected Dᶜ :=
    IsInducing.subtypeVal.isPreconnected_image
  have he (D : Set S) : e '' Dᶜ = S \ e '' D := by
    rw [image_compl_eq_range_sdiff_image Subtype.val_injective, hr]
  have hp : ¬(I.pull e Subtype.val_injective).small (e ⁻¹' A) := by
    change ¬I.small (e '' (e ⁻¹' A))
    rwa [image_preimage_eq_of_subset (hr.symm ▸ ha)]
  have hd (D : Set S) (hD : D ⊆ e ⁻¹' A) (hs : I.small (e '' D)) : IsPreconnected Dᶜ := by
    rw [← hc, he]
    exact h _ (image_subset_iff.mpr hD) hs
  obtain ⟨B, hb, hbc, hbp, hconn⟩ :=
    (I.pull e Subtype.val_injective).exists_preconnected hd hp
  exact ⟨_, image_subset_iff.mpr hb, hbc.image e, hbp, (he B) ▸ (hc B).mpr hconn⟩

end Ideal

end TopologyByExample.WeightedRemoval
