/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Swapping consecutive points of a periodic orbit

Two consecutive points can be interchanged if they can be separated by a clopen
set. Otherwise a periodic orbit must visit the same orbit of the stabiliser of
a point immediately before and after its visit to the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.HomeoGroups

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem swap_of_clopen (f : X ≃ₜ X) (p : X) (U : Set X) (hu : IsClopen U)
    (hp : p ∈ U) (hf : f p ∉ U) : ∃ g : X ≃ₜ X, g p = f p ∧ g (f p) = p := by
  let V := U ∩ f ⁻¹' Uᶜ
  have hv : IsClopen V := hu.inter (hu.compl.preimage f.continuous)
  have hd : ∀ z ∈ V, f z ∉ V := fun _ h h' ↦ h.2 h'.1
  have hpv : p ∈ V := ⟨hp, hf⟩
  refine ⟨clopenSwap f V hv hd, clopenSwap_apply_of_mem _ _ _ _ hpv, ?_⟩
  simp only [clopenSwap, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hd _ hpv,
    ↓reduceIte, f.symm_apply_apply, hpv]

variable [T1Space X] [StronglyLocallyHomogeneousSpace X]

/-- On a strongly locally homogeneous T₁ space any two consecutive points in a
periodic orbit of a homeomorphism can be interchanged by a homeomorphism. -/
theorem swap_of_periodic (f : X ≃ₜ X) (p : X) {n : ℕ} (hn : 0 < n) (hper : f^[n] p = p) :
    ∃ g : X ≃ₜ X, g p = f p ∧ g (f p) = p := by
  by_cases he : f p = p
  · exact ⟨f, rfl, by rw [he, he]⟩
  by_cases hs : ∃ U, IsClopen U ∧ p ∈ U ∧ f p ∉ U
  · obtain ⟨U, hu, hp, hf⟩ := hs
    exact swap_of_clopen f p U hu hp hf
  let A := {z : X | ∃ g : X ≃ₜ X, g p = p ∧ g (f p) = z}
  let B := {z : X | z ≠ p ∧ z ∉ A}
  have hp : p ∉ A := by
    rintro ⟨g, hgp, hgf⟩
    exact he (g.injective (hgf.trans hgp.symm))
  have hfp : f p ∈ A := ⟨Homeomorph.refl X, rfl, rfl⟩
  by_cases hi : f.symm p ∈ A
  · obtain ⟨g, hgp, hgf⟩ := hi
    exact ⟨g.trans f, by rw [Homeomorph.trans_apply, hgp],
      by rw [Homeomorph.trans_apply, hgf, f.apply_symm_apply]⟩
  have hip : f.symm p ∈ B := ⟨fun h ↦ he (f.symm_apply_eq.mp h).symm, hi⟩
  have invariant (g : X ≃ₜ X) (hg : g p = p) {z : X} (hz : z ∈ A) : g z ∈ A := by
    obtain ⟨k, hkp, hk⟩ := hz
    exact ⟨k.trans g, by rw [Homeomorph.trans_apply, hkp, hg],
      by rw [Homeomorph.trans_apply, hk]⟩
  have openSide (S : Set X) (hs : p ∉ S)
      (h : ∀ g : X ≃ₜ X, g p = p → MapsTo g S S) : IsOpen S := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    obtain ⟨U, hu, hzU, hsub, move⟩ := StronglyLocallyHomogeneousSpace.out z {p}ᶜ
      isOpen_compl_singleton (fun he ↦ hs ((show z = p from he) ▸ hz))
    refine ⟨U, fun t ht ↦ ?_, hu, hzU⟩
    obtain ⟨k, hkt, fix⟩ := move z hzU t ht
    rw [← hkt]
    exact h k (fix p (fun hm ↦ hsub hm rfl)) hz
  have ha := openSide A hp (fun g hg _ hz ↦ invariant g hg hz)
  have hb : IsOpen B := by
    refine openSide B (fun h ↦ h.1 rfl) fun g hg z hz ↦ ?_
    refine ⟨fun h ↦ hz.1 (g.injective (h.trans hg.symm)), fun h ↦ hz.2 ?_⟩
    have hm := invariant g.symm (g.symm_apply_eq.mpr hg.symm) h
    rwa [g.symm_apply_apply] at hm
  let D := A ∩ f ⁻¹' B
  have hd : IsClopen D := by
    have hc : Dᶜ = B ∪ f ⁻¹' A := by
      ext z
      constructor
      · intro hz
        by_cases h : z = p
        · exact Or.inr (h.symm ▸ hfp)
        by_cases h' : z ∈ A
        · refine Or.inr (show f z ∈ A from ?_)
          by_contra hn
          exact hz ⟨h', fun h ↦ hi ((f.symm_apply_eq.mpr h.symm).symm ▸ h'), hn⟩
        exact Or.inl ⟨h, h'⟩
      rintro (h | h) h'
      · exact h.2 h'.1
      exact h'.2.2 h
    refine ⟨isOpen_compl_iff.mp ?_, ha.inter (hb.preimage f.continuous)⟩
    rw [hc]
    exact hb.union (ha.preimage f.continuous)
  have avoids (m : ℕ) : f^[m] p ∉ D := by
    induction m with
    | zero => exact fun h ↦ hp h.1
    | succ m ih =>
      exact fun h ↦ hs ⟨_, hd.compl.preimage (f.continuous.iterate m), ih, fun h' ↦ h' h⟩
  have stays (m : ℕ) : f^[m + 1] p ∈ A := by
    induction m with
    | zero => exact hfp
    | succ m ih =>
      rw [iterate_succ_apply']
      by_contra h
      exact avoids _ ⟨ih, fun heq ↦ hip.2 ((f.symm_apply_eq.mpr heq.symm).symm ▸ ih), h⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have h := stays k
  rw [hper] at h
  exact (hp h).elim

/-- A homogeneous strongly locally homogeneous T₁ space with a torsion
homeomorphism group is bihomogeneous. -/
theorem bihomogeneous_of_homogeneous_slh_torsion [HomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : BihomogeneousSpace X where
  out x y := by
    obtain ⟨f, rfl⟩ := HomogeneousSpace.out x y
    obtain ⟨n, hn, hf⟩ := TorsionHomeomorphismGroup.out f
    exact swap_of_periodic f x hn (congrFun hf x)

end TopologyByExample.HomeoGroups
