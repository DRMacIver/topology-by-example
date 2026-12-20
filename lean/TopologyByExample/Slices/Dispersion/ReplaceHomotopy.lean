/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Replacement
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.TypeStar

/-!
# Fixed points and homotopy type for arbitrary replacements

Choosing one representative per site always gives a continuous section.
Apply this to points whose images leave their fibres, or to the endpoints of
independently chosen contractions of the fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function ContinuousMap
open scoped unitInterval

namespace TopologyByExample.Pilot.Replacement

variable {B : Type*} {F : B → Type*} [TopologicalSpace B] [T1Space B]
  [∀ b, TopologicalSpace (F b)]

omit [T1Space B] in
/-- A self-map has an invariant fibre. Otherwise a section chosen to escape
every fibre would induce a fixed-point-free map of the base. -/
theorem invariant_fibre (hb : FixedPointProperty B)
    {f : Replacement F → Replacement F} (hf : Continuous f) :
    ∃ b, ∀ t : F b, (f (mk b t)).base = b := by
  by_contra! h
  choose s hs using h
  obtain ⟨b, he⟩ := hb.out (base ∘ f ∘ select s)
    (continuous_base.comp (hf.comp (continuous_select s)))
  exact hs b he

/-- Fixed-point transfer requires neither a Hausdorff base nor restrictions
on the fibres at isolated sites. -/
theorem fixedPoint_iff [∀ b, Nonempty (F b)] (hF : ∀ b, FixedPointProperty (F b)) :
    FixedPointProperty (Replacement F) ↔ FixedPointProperty B := by
  constructor
  · intro h
    let s := fun b ↦ Classical.choice (inferInstance : Nonempty (F b))
    refine ⟨fun f hf ↦ ?_⟩
    obtain ⟨x, hx⟩ := h.out (select s ∘ f ∘ base)
      ((continuous_select s).comp (hf.comp continuous_base))
    exact ⟨x.base, congrArg base hx⟩
  intro h
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨b, hb⟩ := invariant_fibre h hf
  have hfix : FixedPointProperty {x : Replacement F // x.base = b} := by
    change FixedPointProperty ↥{x : Replacement F | x.base = b}
    rw [← range_mk]
    exact (TopologyByExample.Homeomorph.fixedPointProperty_iff
      (embedding_mk (F := F) b).toHomeomorph).mp (hF b)
  have hi (x : {x : Replacement F // x.base = b}) : (f x.val).base = b := by
    obtain ⟨⟨a, t⟩, (e : a = b)⟩ := x
    subst a
    exact hb t
  obtain ⟨x, hx⟩ := hfix.out (fun x ↦ ⟨f x.val, hi x⟩)
    ((hf.comp continuous_subtypeVal).subtype_mk hi)
  exact ⟨x.val, congrArg Subtype.val hx⟩

/-- Assemble any continuous fibrewise motions. Only the motion in the current
fibre needs to be controlled since every nearby other fibre is taken whole. -/
theorem continuous_motion (H : ∀ b, C(I × F b, F b)) :
    Continuous (fun z : I × Replacement F ↦
      mk z.2.base (H z.2.base (z.1, z.2.point))) := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨t, b, x⟩ hx
  obtain ⟨V, hv, hb, hV⟩ := collar hu (show mk b (H b (t, x)) ∈ U from hx)
  obtain ⟨P, W, hp, hw, ht, hW, hs⟩ :=
    isOpen_prod_iff.mp (((continuous_mk b).isOpen_preimage U hu).preimage
      (H b).continuous) t x hx
  refine ⟨P ×ˢ (base ⁻¹' V ∩ (mk b '' W ∪ base ⁻¹' {b}ᶜ)), ?_,
    hp.prod ((hv.preimage continuous_base).inter (extend_open hw)), ht, hb,
    Or.inl ⟨x, hW, rfl⟩⟩
  rintro ⟨s, y⟩ ⟨hsp, hy, (⟨u, hu', rfl⟩ | hn)⟩
  · exact hs (show (s, u) ∈ P ×ˢ W from ⟨hsp, hu'⟩)
  · exact hV _ hy hn

/-- Contractible fibres give a homotopy equivalence with the original space. -/
def homotopyEquiv (F : B → Type*) [∀ b, TopologicalSpace (F b)]
    [∀ b, ContractibleSpace (F b)] : Replacement F ≃ₕ B := by
  choose s hs using fun b ↦ id_nullhomotopic (F b)
  let H := fun b ↦ Classical.choice (hs b)
  exact {
    toFun := ⟨base, continuous_base⟩
    invFun := ⟨select s, continuous_select s⟩
    left_inv := ⟨Homotopy.symm {
      toFun := fun z ↦ mk z.2.base (H z.2.base (z.1, z.2.point))
      continuous_toFun := continuous_motion (fun b ↦ (H b).toContinuousMap)
      map_zero_left := fun x ↦ congrArg (mk x.base) ((H x.base).apply_zero x.point)
      map_one_left := fun x ↦ congrArg (mk x.base) ((H x.base).apply_one x.point)
    }⟩
    right_inv := ⟨Homotopy.refl _⟩ }

end TopologyByExample.Pilot.Replacement
