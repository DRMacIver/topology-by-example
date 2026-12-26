/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ultrafilter

/-!
# Installing the limits before choosing lists

For a given array we need a single scheme containing all the pointwise
decisions before imposing the list requirement. Choose countably many
schemes from a deciding chain, one per arity, and take their common refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b U e d J I : ZFSet.{u}} [TransitiveModel V]

/-- Collect decisions for a single test on all arities into one scheme. -/
theorem decisions_together (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hΓ : Scheme S B P Γ) (he : e ∈ B) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ Refines S (row b) Γ Y ∧
      ∀ z ∈ S, Requires S b (row e z) Y ∨ Requires S b (fun l ↦ ¬ row e z l) Y := by
  have hY := trans hs.tests hP.letters
  have ht := decision_tasksOn F hs hY
  obtain ⟨C, hc, hchain, hinit, hh⟩ := recursion F hs hP hi hΓ ht.mem ht.size ht.defn
  have hd := deciding_of_meets F hP hh
  have hω := omega_mem (M := V)
  have hS := hs.domain
  have hB := hs.tests
  have heV := trans hB he
  let R (i g : ZFSet.{u}) := ∃ v ∈ B, ∀ z ∈ S, F.AtMost i z →
    Requires S g (fun l ↦ row e z l ↔ z ∈ v) Y
  have hr : Definable2 V R := by
    unfold R Requires row
    zfdef [F.atMost_def hs]
  obtain ⟨f, hf, hff, hfr⟩ := exists_selector_of_definable hω hc hr (by
    intro i hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨g, hg, v, hv, he⟩ := hd e he m
    exact ⟨g, hg, v, hv, fun z hz hm ↦ he z (ZFSet.mem_sep.mpr
      ⟨hz, (F.atMost_iff hs m hz).mp hm⟩)⟩)
  have hm (i) (hi : i ∈ ZFSet.omega) : apply f i ∈ ran f :=
    mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)⟩
  have hsub : ran f ⊆ C := by
    intro g hg
    obtain ⟨i, he⟩ := mem_ran.mp hg
    exact (ZFSet.pair_mem_prod.mp (hff.1 he)).2
  have hne := hm _ ZFSet.omega_zero
  have hr' : Chain S B P (ran f) Y :=
    ⟨fun _ h ↦ hchain.sub (hsub h), fun _ h ↦ hchain.valid _ (hsub h),
      fun _ h _ h' ↦ hchain.comp _ (hsub h) _ (hsub h'), _, hne⟩
  obtain ⟨b, hb, hb', hb''⟩ := hr'.limit F.alg hs hP (ran_mem hf)
    (hasInjectionIn_ran_of_func hω hf hff)
  refine ⟨_, hb, hb', Refines.trans (hb'' _ hne) (hinit _ (hsub hne)), ?_⟩
  intro z hz
  let m := (F.supp z).ncard
  have har := (F.atMost_iff hs m hz).mpr ((F.arity_iff hz m).mpr le_rfl)
  obtain ⟨v, _, hv⟩ := hfr _ (zfNat_mem_omega m)
  obtain ⟨u, hu, hh⟩ := (hv z hz har).refine (hb'' _ (hm _ (zfNat_mem_omega m)))
  by_cases h : z ∈ v
  · exact .inl ⟨u, hu, fun l hl hr ↦ (hh l hl hr).mpr h⟩
  · exact .inr ⟨u, hu, fun l hl hr he ↦ h ((hh l hl hr).mp he)⟩

/-- Install all limits, one request per configuration, with measurable answers. -/
theorem decide_all (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hΓ : Scheme S B P Γ) (he : Binary S B E) :
    ∃ b v, Scheme S B P (row b) ∧ Refines S (row b) Γ Y ∧ Unary S B v ∧
      Refines S (row b) (fun z l ↦ E z l ↔ v z) Y := by
  have h := F.alg
  obtain ⟨b, hb, hb', hh, hd⟩ := decisions_together F hs hP hi hΓ he.test
  let v := fun z ↦ Requires S b (E z) Y
  have hY := hP.letters
  have hv : Unary S B v := by
    unfold v Requires
    trace_def h [hb'.test, he]
  refine ⟨b, v, hb', hh, hv, ?_⟩
  intro z hz
  by_cases hvz : v z
  · obtain ⟨u, hu, hh⟩ := show Requires S b (E z) Y from hvz
    exact ⟨u, hu, fun l hl ha ↦ iff_of_true (hh l hl ha) hvz⟩
  rcases hd z hz with ⟨u, hu, hh⟩ | ⟨u, hu, hh⟩
  · exact (hvz ⟨u, hu, fun l hl ha ↦
      (row_code h.toDomain hz (h.sub hY hl)).mp (hh l hl ha)⟩).elim
  exact ⟨u, hu, fun l hl ha ↦ iff_of_false
    (fun he' ↦ hh l hl ha ((row_code h.toDomain hz (h.sub hY hl)).mpr he')) hvz⟩

end Trace

end TopologyByExample.Forcing.Capture
