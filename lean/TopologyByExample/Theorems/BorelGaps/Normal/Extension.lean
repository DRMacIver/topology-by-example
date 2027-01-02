/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Ideals
import Mathlib.Logic.Equiv.Set
import Mathlib.Basic.Denumerable

/-!
# Matching two copies of an ideal outside an unrestricted part

An infinite member of an ideal can be removed from every membership
test. This leaves room to extend an identification of the constrained
coordinates to a bijection of countable ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {D X Y : Type} {K : Set (Set D)} {I : Set (Set X)} {J : Set (Set Y)}
  {f : D → X} {g : D → Y}

/-- Deleting a member of a bipolar family does not affect membership. -/
theorem Bipolar.sdiff_mem_iff (h : Bipolar K) {P : Set D} (hp : P ∈ K) (S : Set D) :
    S \ P ∈ K ↔ S ∈ K := by
  refine ⟨fun hs ↦ h.lower (h.union hs hp) ?_, fun hs ↦ h.lower hs sdiff_subset⟩
  intro d hd
  exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hd, hn⟩

variable [Countable X] [Countable Y]

/-- Extend an identification of two ranges if both complements are countably infinite. -/
theorem extend_ranges (hf : Injective f) (hg : Injective g)
    (hx : (range f)ᶜ.Infinite) (hy : (range g)ᶜ.Infinite) :
    ∃ e : X ≃ Y, ∀ d, e (f d) = g d := by
  classical
  have : Infinite (↥(range f)ᶜ) := hx.to_subtype
  have : Infinite (↥(range g)ᶜ) := hy.to_subtype
  obtain ⟨r⟩ := (inferInstance : Nonempty (↥(range f)ᶜ ≃ ↥(range g)ᶜ))
  let l := (Equiv.ofInjective f hf).symm.trans (Equiv.ofInjective g hg)
  let e := (Equiv.Set.sumCompl (range f)).symm.trans
    ((Equiv.sumCongr l r).trans (Equiv.Set.sumCompl (range g)))
  refine ⟨e, fun d ↦ ?_⟩
  unfold e
  rw [Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply_of_mem (mem_range_self d)]
  change g ((Equiv.ofInjective f hf).symm ⟨f d, ⟨d, rfl⟩⟩) = g d
  rw [Equiv.ofInjective_symm_apply]

/-- An infinite member on the first side and infinitely many unrestricted
points on the second suffice to match families testing the same ideal. -/
theorem exists_transport_of_common_test (hk : Bipolar K)
    (hf : Injective f) (hg : Injective g)
    (hi : ∀ A, A ∈ I ↔ f ⁻¹' A ∈ K) (hj : ∀ A, A ∈ J ↔ g ⁻¹' A ∈ K)
    {A : Set X} (ha : A ∈ I) (hin : A.Infinite) (hy : (range g)ᶜ.Infinite) :
    ∃ e : X ≃ Y, transport e J = I := by
  let P := f ⁻¹' A
  have hp : P ∈ K := (hi A).mp ha
  let v : ↥Pᶜ → D := Subtype.val
  have hv : Injective v := Subtype.val_injective
  have hx : (range (f ∘ v))ᶜ.Infinite := by
    refine hin.mono ?_
    rintro _ hm ⟨d, rfl⟩
    exact d.property hm
  have ht : (range (g ∘ v))ᶜ.Infinite := by
    refine hy.mono ?_
    rintro _ hm ⟨d, rfl⟩
    exact hm ⟨v d, rfl⟩
  obtain ⟨e, he⟩ := extend_ranges (hf.comp hv) (hg.comp hv) hx ht
  refine ⟨e, ?_⟩
  ext B
  change e '' B ∈ J ↔ B ∈ I
  rw [hj, hi, ← hk.sdiff_mem_iff hp, ← hk.sdiff_mem_iff hp (f ⁻¹' B)]
  have eq : g ⁻¹' (e '' B) \ P = f ⁻¹' B \ P := by
    ext d
    simp only [mem_sdiff, mem_preimage]
    apply and_congr_left
    intro hd
    rw [← show e (f d) = g d from he ⟨d, hd⟩]
    change f d ∈ e ⁻¹' (e '' B) ↔ _
    rw [preimage_image_eq _ e.injective]
  rw [eq]

end TopologyByExample.Alpha.Transversal.Separation
