/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.Topology.Algebra.ConstMulAction
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Covering.Basic

/-!
# Equivariant colours on a covering

Choose one representative of each orbit to label points in a fibre.
Extend these labels along local sheets over a connected open set. Uniqueness
of lifts makes the resulting colouring equivariant. Compactness of the
base gives finitely many colourings, at least one locally constant at
each point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
namespace TopologyByExample.AsphericalCW

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
  {G : Type*} [AddGroup G] [AddAction G E]


private theorem equivariant_choice (G : Type*) [AddGroup G] (E : Type*)
    [AddAction G E] [IsCancelVAdd G E] :
    ∃ c : E → G, ∀ k e, c (k +ᵥ e) = k + c e := by
  let r := AddAction.orbitRel G E
  let rep (e : E) := (Quotient.mk r e).out
  have h (e : E) : ∃ k : G, k +ᵥ rep e = e :=
    AddAction.mem_orbit_iff.mp (Quotient.exact (s := r) (Quotient.out_eq _).symm)
  choose c hc using h
  refine ⟨c, fun k e ↦ ?_⟩
  have hke : rep (k +ᵥ e) = rep e :=
    congrArg Quotient.out (Quotient.sound (s := r) (AddAction.mem_orbit e k))
  apply IsCancelVAdd.right_cancel' _ _ (rep e)
  have he := hc (k +ᵥ e)
  rw [hke] at he
  rw [he, add_vadd, hc]

private theorem local_color [LocallyPathConnectedSpace X] [ContinuousConstVAdd G E]
    {q : E → X} (hq : IsCoveringMap q) (hov : ∀ (k : G) (e : E), q (k +ᵥ e) = q e)
    (d : E → G) (hd : ∀ k e, d (k +ᵥ e) = k + d e) (x : X) :
    ∃ (V : Set X) (c : E → G), IsOpen V ∧ x ∈ V ∧
      (∀ k e, c (k +ᵥ e) = k + c e) ∧
      ∀ e : E, q e ∈ V → ∀ᶠ y in 𝓝 e, c y = c e := by
  classical
  obtain ⟨hdisc, U, hx, hu, hpre, H, hH⟩ := hq x
  obtain ⟨V, ⟨ho, hxv, hc⟩, hsub⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp (hu.mem_nhds hx)
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hc
  let sectionOf (e : q ⁻¹' U) (z : V) : E :=
    (H.symm (⟨z.val, hsub z.property⟩, (H e).2)).val
  have hs (e : q ⁻¹' U) : Continuous (sectionOf e) :=
    continuous_subtypeVal.comp (H.symm.continuous.comp
      ((continuous_subtypeVal.subtype_mk _).prodMk continuous_const))
  have hp (e : q ⁻¹' U) (z : V) : q (sectionOf e z) = z.val := by
    unfold sectionOf
    rw [← hH, H.apply_symm_apply]
  have he (e : E) (h : q e ∈ V) :
      sectionOf ⟨e, hsub h⟩ ⟨q e, h⟩ = e := by
    let f : q ⁻¹' U := ⟨e, hsub h⟩
    have hf : (⟨q e, hsub h⟩ : U) = (H f).1 := Subtype.ext (hH f).symm
    unfold sectionOf
    rw [hf]
    exact congrArg Subtype.val (H.symm_apply_apply f)
  let c (e : E) := if h : q e ∈ V then d (sectionOf ⟨e, hsub h⟩ ⟨x, hxv⟩) else d e
  refine ⟨V, c, ho, hxv, ?_, ?_⟩
  · intro k e
    by_cases h : q e ∈ V
    · have hk : q (k +ᵥ e) ∈ V := (hov k e).symm ▸ h
      have eq : sectionOf ⟨k +ᵥ e, hsub hk⟩ = fun z ↦ k +ᵥ sectionOf ⟨e, hsub h⟩ z := by
        apply hq.eq_of_comp_eq (hs _) ((continuous_const_vadd k).comp (hs _)) _ ⟨q e, h⟩
        · change sectionOf _ _ = k +ᵥ sectionOf _ _
          rw [he e h]
          have hh : (⟨q e, h⟩ : V) = ⟨q (k +ᵥ e), hk⟩ := Subtype.ext (hov k e).symm
          rw [hh, he]
        · ext z
          exact (hp _ z).trans ((hov _ _).trans (hp _ z)).symm
      simp only [c, dite_eq_left h, dite_eq_left hk, eq, hd]
    · have hk : q (k +ᵥ e) ∉ V := by rw [hov]; exact h
      simp only [c, dite_eq_right h, dite_eq_right hk, hd]
  · intro e heV
    let e' : q ⁻¹' U := ⟨e, hsub heV⟩
    have hi := hpre.isOpenEmbedding_subtypeVal.map_nhds_eq e'
    rw [show 𝓝 e = map Subtype.val (𝓝 e') from hi.symm, eventually_map]
    have hh : ∀ᶠ y in 𝓝 e', (H y).2 = (H e').2 :=
      (H.continuous.snd.continuousAt.preimage_mem_nhds
        ((isOpen_discrete {(H e').2}).mem_nhds rfl) : _)
    have hhV : ∀ᶠ y in 𝓝 e', q y.val ∈ V :=
      (hq.continuous.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds
        (ho.mem_nhds heV)
    filter_upwards [hh, hhV] with y hy hyV
    simp only [c, dite_eq_left hyV, dite_eq_left heV, sectionOf]
    exact congrArg (fun a ↦ d (H.symm (⟨x, hsub hxv⟩, a)).val) hy

/-- A free cyclic action over a compact locally path-connected base admits
a finite family of equivariant colourings. At every point of the covering,
some member of the family is locally constant. -/
theorem exists_colors [CompactSpace X] [LocallyPathConnectedSpace X] {p : ℕ} [NeZero p]
    [AddAction (ZMod p) E] [IsCancelVAdd (ZMod p) E] [ContinuousConstVAdd (ZMod p) E]
    {q : E → X} (hq : IsCoveringMap q) (hov : ∀ (k : ZMod p) (e : E), q (k +ᵥ e) = q e) :
    ∃ (ι : Type) (_ : Finite ι) (c : ι → E → ZMod p),
      (∀ i k e, c i (k +ᵥ e) = k + c i e) ∧ ∀ e : E, ∃ i, ∀ᶠ y in 𝓝 e, c i y = c i e := by
  classical
  obtain ⟨d, hd⟩ := equivariant_choice (ZMod p) E
  choose V c ho hx he hl using local_color hq hov d hd
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  let f := Fintype.equivFin ↥s
  refine ⟨Fin (Fintype.card ↥s), inferInstance, fun i ↦ c (f.symm i), fun _ ↦ he _, ?_⟩
  intro e
  obtain ⟨x, hxs, hxe⟩ := mem_iUnion₂.mp (hs (mem_univ (q e)))
  refine ⟨f ⟨x, hxs⟩, ?_⟩
  simpa only [Equiv.symm_apply_apply] using hl x e hxe


end TopologyByExample.AsphericalCW
