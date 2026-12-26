/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LSpaces.SphereProjection

/-!
# Point and circle fibres of Filippov's sphere

On the open disk chart each resolved point admits every direction. The remaining fibres,
including that of the missing pole, are singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint Cardinal TopologicalSpace

namespace TopologyByExample.FilippovSphere

open FilippovDiskConstructions

variable (h : continuum.{0} = aleph 1)

theorem unique_fibre {y : S2} (hy : y ∉ luzin h) : ∃! x, projection h x = y := by
  obtain ⟨x, rfl⟩ := surjective_projection h y
  refine ⟨x, rfl, fun z hz ↦ ?_⟩
  have he := sphereEquiv.injective hz
  cases x <;> cases z
  · rfl
  · exact (OnePoint.coe_ne_infty _ he).elim
  · exact (OnePoint.infty_ne_coe _ he).elim
  case some.some x z =>
    have ep : planeProj h z = planeProj h x := OnePoint.coe_injective he
    refine congrArg OnePoint.some (Subtype.ext (eq_of_proj_eq_of_notMem
      (congrArg Subtype.val ep) ?_))
    rintro ⟨u, hu, eu⟩
    have eu' : u = toOpenDisk (planeProj h z) := Subtype.ext eu
    refine hy ⟨u, hu, ?_⟩
    rw [eu', ep]
    change sphereEquiv (toOpenDisk.symm (toOpenDisk _)) = _
    rw [Homeomorph.symm_apply_apply]
    rfl

/-- The entire circle occurs precisely at every point of the chosen Luzin set. -/
theorem circle_fibre {y : S2} (hy : y ∈ luzin h) :
    Nonempty (S1 ≃ₜ {x | projection h x = y}) := by
  classical
  have : T2Space (Space h) := t2Space h
  rcases hy with ⟨u, hu, rfl⟩
  let p : luzinSet h := ⟨u.val, u, hu, rfl⟩
  let g : S1 → inside h := fun t ↦ ⟨liftOn (luzinSet_subset_ball h) p t, u.property⟩
  let f : S1 → Space h := fun t ↦ g t
  have hgc : Continuous g := (continuous_liftOn (luzinSet_subset_ball h) p).subtype_mk _
  have hfc : Continuous f := OnePoint.continuous_coe.comp hgc
  have hfi : Function.Injective f := by
    intro s t e
    have eg : g s = g t := OnePoint.coe_injective e
    have eq := congrArg (fun z : inside h ↦ z.val.val.2 p) eg
    simpa [g, liftOn] using eq
  have hr : range f = {x | projection h x = chart u} := by
    ext x
    constructor
    · rintro ⟨t, rfl⟩
      rfl
    · intro hx
      have ep := sphereEquiv.injective (show projection h x = chart u from hx)
      cases x with
      | none => exact (OnePoint.infty_ne_coe _ ep).elim
      | some z =>
        have e : planeProj h z = toOpenDisk.symm u := OnePoint.coe_injective ep
        have ez : z.val.val.1.val = p.val := congrArg (fun q : disk ↦ q.val.val) e
        refine ⟨z.val.val.2 p, congrArg OnePoint.some ?_⟩
        exact Subtype.ext (eq_liftOn (luzinSet_subset_ball h) ez).symm
  exact ⟨(hfc.isClosedEmbedding hfi).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hr)⟩

end TopologyByExample.FilippovSphere
