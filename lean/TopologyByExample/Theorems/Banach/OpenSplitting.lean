/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Semicontinuity.Michael
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Topology.Semicontinuity.Hemicontinuity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Splitting open linear surjections

An open linear surjection from a Fréchet space onto a paracompact
Hausdorff space has a continuous section by Michael's theorem applied
to the fibres. This gives a homeomorphism with the product of the
kernel and the target, over the target and fixing the kernel.
In particular every closed subspace of a real Banach space splits
off topologically, including those without a linear complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Banach

section

variable {E F : Type*} [AddCommGroup E] [Module ℝ E]
  [TopologicalSpace F] [AddCommGroup F] [Module ℝ F] {S : Submodule ℝ E}

section

variable [TopologicalSpace E] [IsTopologicalAddGroup E]
  (q : E →L[ℝ] F) (hk : S = q.ker) {s : F → E} (hs : Continuous s)
  (hr : RightInverse s q)

/-- Split a continuous linear map by subtracting a continuous section over its image. -/
def sectionProdHomeomorph : E ≃ₜ S × F := by
  have h (x : E) : x ∈ S ↔ q x = 0 := by rw [hk]; rfl
  have mem (x : E) : x - s (q x) ∈ S := (h _).mpr (by rw [map_sub, hr, sub_self])
  exact
    { toFun x := (⟨x - s (q x), mem x⟩, q x)
      invFun y := y.1.val + s y.2
      left_inv x := sub_add_cancel _ _
      right_inv y := by
        have he : q (y.1.val + s y.2) = y.2 := by
          rw [map_add, (h _).mp y.1.property, hr, zero_add]
        exact Prod.ext (Subtype.ext (by simp [he])) he
      continuous_toFun := ((continuous_id.sub (hs.comp q.continuous)).subtype_mk mem).prodMk
        q.continuous
      continuous_invFun := (continuous_subtypeVal.comp continuous_fst).add
        (hs.comp continuous_snd) }

/-- The kernel coordinate is the residual after subtraction. -/
@[simp]
theorem sectionProdHomeomorph_fst (x : E) :
    (sectionProdHomeomorph q hk hs hr x).1.val = x - s (q x) := rfl

/-- The splitting is over the target of the original map. -/
@[simp]
theorem sectionProdHomeomorph_snd (x : E) :
    (sectionProdHomeomorph q hk hs hr x).2 = q x := rfl

/-- The inverse adds the section back in. -/
@[simp]
theorem sectionProdHomeomorph_symm (y : S × F) :
    (sectionProdHomeomorph q hk hs hr).symm y = y.1.val + s y.2 := rfl

/-- If the section preserves scalar multiplication then so does the splitting. -/
theorem sectionProdHomeomorph_smul (hm : ∀ (r : ℝ) (y : F), s (r • y) = r • s y)
    (r : ℝ) (x : E) :
    sectionProdHomeomorph q hk hs hr (r • x) = r • sectionProdHomeomorph q hk hs hr x := by
  refine Prod.ext (Subtype.ext ?_) (map_smul q r x)
  change r • x - s (q (r • x)) = r • (x - s (q x))
  rw [map_smul, hm, smul_sub]

/-- A section preserving zero gives the identity on the kernel. -/
theorem sectionProdHomeomorph_apply_submodule (hzero : s 0 = 0) (x : S) :
    sectionProdHomeomorph q hk hs hr x.val = (x, 0) := by
  have he : q x.val = 0 := show x.val ∈ q.ker from hk ▸ x.property
  refine Prod.ext (Subtype.ext ?_) he
  change x.val - s (q x.val) = x.val
  rw [he, hzero, sub_zero]

include hk hs hr in
/-- Split a continuous linear map using any continuous section which preserves zero. -/
theorem exists_prodHomeomorph_of_section (hzero : s 0 = 0) :
    ∃ e : E ≃ₜ S × F, (∀ x, (e x).2 = q x) ∧ ∀ x : S, e x.val = (x, 0) :=
  ⟨_, sectionProdHomeomorph_snd q hk hs hr, sectionProdHomeomorph_apply_submodule q hk hs hr hzero⟩

end

variable [UniformSpace E] [IsUniformAddGroup E] [ContinuousSMul ℝ E]
  [LocallyConvexSpace ℝ E] [FirstCountableTopology E] [CompleteSpace E]
  [ParacompactSpace F] [T2Space F]

/-- Michael's theorem gives a continuous section through the origin for every
open surjective continuous linear map with Fréchet domain. -/
theorem exists_section_of_open (q : E →L[ℝ] F) (ho : IsOpenMap q) (hq : Surjective q) :
    ∃ s : F → E, Continuous s ∧ RightInverse s q ∧ s 0 = 0 := by
  have h := isOpenMap_iff_lowerHemicontinuous.mp ho
  obtain ⟨s, hs, hm⟩ := h.exists_continuous_selection
    (fun y ↦ hq y) (fun y ↦ (convex_singleton y).linear_preimage q.toLinearMap)
    (fun _ ↦ isClosed_singleton.preimage q.continuous)
  have hr : RightInverse s q := hm
  exact ⟨fun y ↦ s y - s 0, hs.sub continuous_const, fun y ↦ by
    rw [map_sub, hr, hr, sub_zero], sub_self _⟩

/-- Split an open linear surjection over its target. -/
theorem exists_kernelProdHomeomorph_of_open (q : E →L[ℝ] F) (ho : IsOpenMap q)
    (hq : Surjective q) :
    ∃ e : E ≃ₜ q.ker × F, (∀ x, (e x).2 = q x) ∧ ∀ x : q.ker, e x.val = (x, 0) := by
  obtain ⟨_, hs, hr, hz⟩ := exists_section_of_open q ho hq
  exact exists_prodHomeomorph_of_section q rfl hs hr hz

end

/-- A closed subspace of a real Banach space splits off as a topological factor.
The second projection is the quotient map, and the homeomorphism fixes the subspace. -/
theorem exists_submoduleProdHomeomorph {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (S : Submodule ℝ E) [IsClosed (S : Set E)] :
    ∃ e : E ≃ₜ S × (E ⧸ S), (∀ x, (e x).2 = S.mkQ x) ∧ ∀ x : S, e x.val = (x, 0) := by
  obtain ⟨_, hs, hr, hz⟩ := exists_section_of_open S.mkQL S.isOpenMap_mkQ S.mkQ_surjective
  exact exists_prodHomeomorph_of_section S.mkQL S.ker_mkQ.symm hs hr hz

end TopologyByExample.Banach
