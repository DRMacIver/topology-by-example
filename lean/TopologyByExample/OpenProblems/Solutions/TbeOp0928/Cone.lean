/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Direction

/-!
# Recovering the winding cone from a shifted section

At positive radius advance the ray by the reciprocal of the radius minus one,
using the displacement of Knaster54.Winding. Recovering the original point then
gives a retraction onto the cone, whose fixed-point obstruction transfers to the
ambient space. No control of the angular coordinate is needed at the cone vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

open Knaster54.Winding hiding L
open TopologyByExample.OpenProblems

/-- The forward displacement at the start of a winding trace. -/
def shift (x : S) (r : unitInterval) : S := advance x (offset r 0)

theorem shift_c : ContinuousOn (uncurry shift) {p | p.2 ≠ 0} := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  let D := {p : S × unitInterval // p.2 ≠ 0}
  have hc : Continuous (fun p : D => (p.val.2 : ℝ)) :=
    continuous_subtypeVal.comp continuous_subtypeVal.snd
  have hn (p : D) : (p.val.2 : ℝ) ≠ 0 := fun h => p.property (Subtype.ext h)
  have ho : Continuous (fun p : D => offset p.val.2 0) := by
    apply Continuous.subtype_mk
    exact (continuous_const.max ((hc.inv₀ hn).sub continuous_const)).add
      ((continuous_const.mul (continuous_const.sub hc)).mul continuous_const)
  exact advance_cont.comp (continuous_subtypeVal.fst.prodMk ho)

theorem shift_le (x : S) {r : unitInterval} (hr : r ≠ 0) : H (shift x r) ≤ r :=
  trace_height_le (x, r)
    (lt_of_le_of_ne r.property.1 fun h => hr (Subtype.ext h.symm)) 0

private theorem phase_of_height (x : S) (hp : 0 < H x) :
    θ x = (((H x)⁻¹ - 1 : ℝ) : Phase) :=
  x.property.resolve_left hp.ne'

private def undo (x : S) (r : unitInterval) (hr : r ≠ 0) : S :=
  backPoint r hr (H x) x.val.1.property (θ x) (phase_of_height x)

private theorem undo_cont :
    Continuous (fun p : {p : S × unitInterval // p.2 ≠ 0} =>
      undo p.val.1 p.val.2 p.property) :=
  recovered_cont Prod.snd continuous_snd (fun p => H p.1) (Hc.comp continuous_fst)
    (fun p => p.1.val.1.property) (fun p => θ p.val.1) (θc.comp continuous_subtypeVal.fst)
    (fun _ => phase_of_height _)

private theorem undo_shift (x : S) {r : unitInterval} (hr : r ≠ 0) :
    undo (shift x r) r hr = x := by
  have hp : 0 < (r : ℝ) := lt_of_le_of_ne r.property.1 fun h => hr (Subtype.ext h.symm)
  have hoff : (offset r 0 : ℝ) = (r : ℝ)⁻¹ - 1 := by simp [offset_pos_height _ _ hp]
  apply backPoint_after x
  · rw [shift, advance_H, hoff]
  · rw [shift, advance_θ, hoff]

variable {B : Type} [TopologicalSpace B]

private theorem apex_lift {Y : Type} [TopologicalSpace Y] (π : S × unitInterval → Y)
    (hπ : Continuous π) (h0 : ∀ x, π (x, 0) = π (pole, 0))
    (rad : B → unitInterval) (cr : Continuous rad)
    (f : {x : B // rad x ≠ 0} → S) (cf : Continuous f) :
    Continuous (fun x => if h : rad x = 0 then π (pole, 0) else π (f ⟨x, h⟩, rad x)) := by
  let g := fun x => if h : rad x = 0 then π (pole, 0) else π (f ⟨x, h⟩, rad x)
  change Continuous g
  have cg : ContinuousOn g {x | rad x ≠ 0} := by
    refine continuousOn_iff_continuous_domRestrict.mpr
      ((hπ.comp (cf.prodMk (cr.comp continuous_subtypeVal))).congr ?_)
    intro p
    change _ = g p.val
    simp [g, p.property]
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : rad x = 0
  · rw [ContinuousAt, tendsto_nhds]
    intro U ho hu
    have hm : π (pole, 0) ∈ U := by simpa [g, hx] using hu
    let V := (Prod.snd '' (π ⁻¹' Uᶜ))ᶜ
    have hv : IsOpen V :=
      (isClosedMap_snd_of_compactSpace _ (ho.isClosed_compl.preimage hπ)).isOpen_compl
    have hmem : rad x ∈ V := by
      rw [hx]
      rintro ⟨⟨s, t⟩, hs, ht⟩
      change t = 0 at ht
      subst t
      exact hs ((h0 s).symm ▸ hm)
    filter_upwards [cr.continuousAt.preimage_mem_nhds (hv.mem_nhds hmem)] with y hy
    change g y ∈ U
    unfold g
    split
    · exact hm
    · rename_i h
      exact by_contra fun h' => hy ⟨(f ⟨y, h⟩, rad y), h', rfl⟩
  · exact cg.continuousAt ((isClosed_singleton.isOpen_compl.preimage cr).mem_nhds hx)

/-- A section with the prescribed radial and shifted angular coordinates yields
a retraction onto a copy of the winding cone, hence a fixed-point-free map. -/
theorem not_fpp [T2Space B] (rad : B → unitInterval) (cr : Continuous rad)
    (angle : {x : B // rad x ≠ 0} → S) (ca : Continuous angle)
    (j : S × unitInterval → B) (cj : Continuous j) (hr : ∀ p, rad (j p) = p.2)
    (ha : ∀ p (h : rad (j p) ≠ 0), angle ⟨j p, h⟩ = shift p.1 p.2)
    (hz : ∀ x, j (x, 0) = j (pole, 0)) : ¬ HasFixedPointProperty B := by
  let f := fun p : {x : B // rad x ≠ 0} => undo (angle p) (rad p.val) p.property
  have cf : Continuous f := undo_cont.comp
    ((ca.prodMk (cr.comp continuous_subtypeVal)).subtype_mk fun p => p.property)
  have hf (p) (h : rad (j p) ≠ 0) : f ⟨j p, h⟩ = p.1 := by
    have hp : p.2 ≠ 0 := fun he => h ((hr p).trans he)
    unfold f
    dsimp only
    rw [ha p h]
    exact (congrArg (fun r : {r : unitInterval // r ≠ 0} =>
      undo (shift p.1 p.2) r.val r.property) (show (⟨rad (j p), h⟩ : {r : unitInterval // r ≠ 0}) =
        ⟨p.2, hp⟩ from Subtype.ext (hr p))).trans (undo_shift _ hp)
  let π : S × unitInterval → range j := Set.rangeFactorization j
  have cπ : Continuous π := cj.subtype_mk _
  have he (p : S × unitInterval) (h : p.2 = 0) : π p = π (pole, 0) := by
    rcases p with ⟨x, t⟩
    change t = 0 at h
    subst t
    exact Subtype.ext (hz x)
  have hk (p q) : π p = π q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) := by
    constructor
    · intro h
      have e : j p = j q := congrArg Subtype.val h
      have h2 := (hr p).symm.trans ((congrArg rad e).trans (hr q))
      by_cases hp : rad (j p) = 0
      · exact Or.inr ⟨(hr p).symm.trans hp, h2.symm.trans ((hr p).symm.trans hp)⟩
      · have hq : rad (j q) ≠ 0 := e ▸ hp
        exact Or.inl (Prod.ext ((hf p hp).symm.trans
          ((congrArg f (Subtype.ext e)).trans (hf q hq))) h2)
    · rintro (rfl | ⟨hp, hq⟩)
      · rfl
      · exact (he p hp).trans (he q hq).symm
  let g := fun x => if h : rad x = 0 then π (pole, 0) else π (f ⟨x, h⟩, rad x)
  have cg : Continuous g := apex_lift π cπ (fun x => he (x, 0) rfl) rad cr f cf
  have hg (y : range j) : g y.val = y := by
    obtain ⟨y, p, rfl⟩ := y
    change g (j p) = π p
    unfold g
    split
    · rename_i h
      exact (he p ((hr p).symm.trans h)).symm
    · rename_i h
      rw [hf p h, hr]
  intro hb
  apply concrete_cone_not_fpp π (.of_surjective_continuous Set.rangeFactorization_surjective cπ) hk
  intro F hF
  obtain ⟨x, hx⟩ := hb (Subtype.val ∘ F ∘ g) (continuous_subtypeVal.comp (hF.comp cg))
  exact ⟨g x, (hg (F (g x))).symm.trans (congrArg g hx)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
