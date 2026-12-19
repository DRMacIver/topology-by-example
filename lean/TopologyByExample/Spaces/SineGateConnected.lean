/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineGate
import TopologyByExample.Theorems.SparseTwin017

/-!
# Connected pullbacks of the sine resolution

The bonding maps are onto with connected fibres, so the inverse-limit projection to
the interval has connected fibres. Over zero, lifts of two different heights from
the first inserted interval remain distinct.

Given a family of interval-valued maps on a compact connected Hausdorff space, impose
the corresponding projection equations on the product with a family of sine resolutions.
These closed equations define a compact space. The projection back to the original
space is closed and onto, and each fibre is the continuous image of a product of
connected fibres. Hence the whole pullback is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.SineGate

open SineInsertion SequentialInverseLimit

/-- Each fibre of the sine resolution is connected. -/
public theorem connected_fiber (t : unitInterval) : IsConnected (base ⁻¹' {t}) := by
  obtain ⟨x, hx⟩ := onto t
  refine ⟨⟨x, hx⟩, ?_⟩
  exact hasConnectedFibers_projection (X := fun n ↦ (stage n).carrier) bonding
    (fun n ↦ surjective_simultaneousProjection (stage n).selected)
    (fun n ↦ hasConnectedFibers_simultaneousProjection (stage n).selected) 0 t

/-- The fibre over zero contains lifts of distinct heights in the first inserted interval. -/
public theorem nontrivial_zero : (base ⁻¹' {0}).Nontrivial := by
  let d : (stage 0).selected := ⟨(0 : unitInterval), rfl⟩
  let e : C(Height, (stage 1).carrier) := simultaneousFiberEmbedding (stage 0).selected d
  have hlift (t : Height) : ∃ x : Space, base x = 0 ∧ coord 1 x = e t := by
    obtain ⟨x, hx⟩ := SequentialInverseLimit.surjective_projection
      (X := fun n ↦ (stage n).carrier) bonding
      (fun n ↦ surjective_simultaneousProjection (stage n).selected) 1 (e t)
    exact ⟨x, (x.property 0).symm.trans (congrArg (bonding 0) hx), hx⟩
  obtain ⟨x, hx, hx'⟩ := hlift ⟨0, by norm_num⟩
  obtain ⟨y, hy, hy'⟩ := hlift ⟨1, by norm_num⟩
  refine ⟨x, hx, y, hy, fun he ↦ ?_⟩
  have h := injective_simultaneousFiberEmbedding (stage 0).selected d
    (hx'.symm.trans ((congrArg (coord 1) he).trans hy'))
  exact zero_ne_one (congrArg Subtype.val h)

/-- Simultaneous pullbacks of the sine resolution preserve connectedness of a compact
Hausdorff base. -/
public theorem connected_pullback {X ι : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [ConnectedSpace X] (d : ι → C(X, unitInterval)) :
    ConnectedSpace {z : X × (ι → Space) | ∀ i, base (z.2 i) = d i z.1} := by
  let P := {z : X × (ι → Space) | ∀ i, base (z.2 i) = d i z.1}
  have hP : IsClosed P := by
    simp only [P, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_eq
      (base.continuous.comp ((continuous_apply i).comp continuous_snd))
      ((d i).continuous.comp continuous_fst)
  have : CompactSpace P := isCompact_iff_compactSpace.mp hP.isCompact
  let f : P → X := fun z ↦ z.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hs : Function.Surjective f := by
    intro x
    choose y hy using fun i ↦ onto (d i x)
    exact ⟨⟨(x, y), hy⟩, rfl⟩
  have hc : HasConnectedFibers f := by
    intro x
    let F (i : ι) := base ⁻¹' {d i x}
    have : ∀ i, ConnectedSpace (F i) :=
      fun i ↦ isConnected_iff_connectedSpace.mp (connected_fiber (d i x))
    let e : (∀ i, F i) → P := fun y ↦ ⟨(x, fun i ↦ (y i).val), fun i ↦ (y i).property⟩
    have he : Continuous e := by
      apply Continuous.subtype_mk
      exact continuous_const.prodMk
        (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i))
    have hr : range e = f ⁻¹' {x} := by
      ext z
      constructor
      · rintro ⟨y, rfl⟩
        rfl
      · rcases z with ⟨⟨w, y⟩, hy⟩
        intro hw
        change w = x at hw
        subst w
        exact ⟨fun i ↦ ⟨y i, hy i⟩, rfl⟩
    rw [← hr]
    exact isPreconnected_range he
  have h : IsPreconnected (univ : Set P) := by
    simpa only [preimage_univ] using isPreconnected_preimage_of_connectedFibers
      hf.isClosedMap hc isPreconnected_univ (range_eq_univ.mpr hs).symm.subset
  have : PreconnectedSpace P := preconnectedSpace_iff_univ.mpr h
  exact ⟨hs.nonempty⟩

end TopologyByExample.SineGate
