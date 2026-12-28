/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapPulse
import Mathlib.Tactic

/-!
# The three fixed closed pairs on the suspension cylinder

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- A selection of points from the moving cubes. -/
def pick (R : (Fin 3 → ℝ) → Prop) : Set (Z × I) :=
  ⋃ i, project '' (live i ∩ {w | R (loc i w)})

/-- All closed cubes. -/
def disk : Set (Z × I) := pick (fun _ ↦ True)

/-- The image of any closed coordinate constraint is closed. -/
theorem pick_closed {R : (Fin 3 → ℝ) → Prop}
    (h : ∀ i, IsClosed {w | R (loc i w)}) : IsClosed (pick R) :=
  isClosed_iUnion_of_finite fun i ↦
    (((live_closed i).inter (h i)).isCompact.image project_cont).isClosed

/-- The full domain is closed. -/
theorem disk_closed : IsClosed disk := pick_closed (by simp)

/-- Membership in a selected part at a given representative. -/
theorem in_pick {R : (Fin 3 → ℝ) → Prop} {w : Params} :
    project w ∈ pick R ↔ ∃ i, w ∈ live i ∧ R (loc i w) := by
  constructor
  · intro h
    obtain ⟨i,w',⟨hi,hr⟩,he⟩ := mem_iUnion.mp h
    obtain ⟨j,hj⟩ := transfer hi he
    exact ⟨j,fun k ↦ by rw [← hj]; exact hi k,hj ▸ (show R (loc i w') from hr)⟩
  · rintro ⟨i,hi,hr⟩
    exact mem_iUnion.mpr ⟨i,w,⟨hi,hr⟩,rfl⟩

/-- One representative with a live letter suffices. -/
theorem live_pick {R : (Fin 3 → ℝ) → Prop} {w : Params} {i : Bool} (h : w ∈ live i) :
    project w ∈ pick R ↔ R (loc i w) := by
  rw [in_pick]
  exact ⟨fun ⟨k,hk,hr⟩ ↦ unique_slot hk h ▸ hr, fun hr ↦ ⟨i,h,hr⟩⟩

/-- Opposite coordinate values. -/
def bound (b : Bool) : ℝ := cond b (1/4) (-1/4)

/-- The fixed pairs of opposite faces. -/
def face (k : Fin 3) (b : Bool) := pick (fun v ↦ v k = bound b)

/-- Each face is closed. -/
theorem face_closed (k : Fin 3) (b : Bool) : IsClosed (face k b) :=
  pick_closed fun i ↦ isClosed_eq (loc_cont i k) continuous_const

/-- Disjoint constraints on the coordinates yield disjoint images. -/
theorem pick_disjoint {R T : (Fin 3 → ℝ) → Prop} (h : ∀ v, R v → T v → False) :
    Disjoint (pick R) (pick T) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨w,rfl⟩ := quotient_project.surjective x
  obtain ⟨i,hi,hr⟩ := in_pick.mp hx
  exact h _ hr ((live_pick hi).mp hy)

/-- Opposite faces are disjoint. -/
theorem face_disjoint (k : Fin 3) : Disjoint (face k false) (face k true) :=
  pick_disjoint fun _ ha hb ↦ by norm_num [bound] at ha hb; linarith

/-- Only points on a fixed face can be boundary points. -/
theorem boundary {x : Z × I} (hx : x ∈ disk) (he : x ∉ interior disk) :
    ∃ k b, x ∈ face k b := by
  let O := project '' (⋃ i, core i)
  have e : project ⁻¹' O = ⋃ i, core i := by
    apply Subset.antisymm _ (subset_preimage_image _ _)
    rintro w ⟨v,hv,h⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp hv
    obtain ⟨j,hj⟩ := transfer (core_sub _ hi) h
    exact mem_iUnion.mpr ⟨j,fun k ↦ by rw [← hj]; exact hi k⟩
  have ho : IsOpen O :=
    quotient_project.isOpen_preimage.mp (by rw [e]; exact isOpen_iUnion core_open)
  have hs : O ⊆ disk := by
    rintro _ ⟨v,hv,rfl⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp hv
    exact in_pick.mpr ⟨_,core_sub _ hi,trivial⟩
  obtain ⟨w,rfl⟩ := quotient_project.surjective x
  obtain ⟨i,hi,-⟩ := in_pick.mp hx
  have hn : ¬ ∀ k, |loc i w k| < 1/4 := fun h ↦
    he (interior_maximal hs ho ⟨w,mem_iUnion.mpr ⟨i,h⟩,rfl⟩)
  obtain ⟨k,hk⟩ := not_forall.mp hn
  have ha := abs_le.mp (hi k)
  rw [abs_lt] at hk
  by_cases h : loc i w k = 1/4
  · exact ⟨k,true,(live_pick hi).mpr h⟩
  · have hl : loc i w k = -1/4 := by
      have := le_of_not_gt (fun h' ↦ hk ⟨h',lt_of_le_of_ne ha.2 h⟩)
      linarith
    exact ⟨k,false,(live_pick hi).mpr hl⟩

/-- The time ends are outside the closed domain. -/
theorem disk_end (b : Bool) (z : Z) : (z,endAt b) ∉ disk := by
  intro h
  obtain ⟨i,w,⟨hw,-⟩,he⟩ := mem_iUnion.mp h
  have ht : w.2 = endAt b := congrArg (fun x : Z × I ↦ x.2) he
  have hu (v : Box) : 0 ≤ weight v ∧ weight v ≤ 1 := by
    unfold weight
    exact ⟨le_min zero_le_one (mul_nonneg (by norm_num)
      (le_min (le_min v.1.property.1 (sub_nonneg.mpr v.1.property.2))
        (le_min v.2.property.1 (sub_nonneg.mpr v.2.property.2)))),min_le_left _ _⟩
  have ha := abs_le.mp (hw 2)
  cases i <;> cases b <;> simp [loc,ht,endAt] at ha <;> linarith [hu (w.1 false),hu (w.1 true)]

/-- Read the sign of a real coordinate. -/
def bit (r : ℝ) : F := if r ≤ 0 then 0 else 1

/-- Binary values assigned to the two faces. -/
def value (b : Bool) : F := cond b 1 0

/-- Each coordinate sign on the cubes extends to a bit with prescribed germs
at the opposite faces. No continuity away from the faces is required. -/
theorem face_bit (k : Fin 3) : ∃ q : Z × I → F,
    (∀ b x, x ∈ face k b → ∀ᶠ y in 𝓝 x, q y = value b) ∧
    ∀ w i, w ∈ live i → q (project w) = bit (loc i w k) := by
  classical
  let L := pick (fun v ↦ v k ≤ 0)
  let R := pick (fun v ↦ 0 ≤ v k)
  have hl : IsClosed L := pick_closed fun i ↦ isClosed_le (loc_cont i k) continuous_const
  have hr : IsClosed R := pick_closed fun i ↦ isClosed_le continuous_const (loc_cont i k)
  have hs : R ⊆ (face k false)ᶜ :=
    subset_compl_iff_disjoint_right.mpr (pick_disjoint fun v h e ↦ by
      change v k = -1/4 at e
      linarith)
  obtain ⟨V,hv,hR,hV⟩ := normal_exists_closure_subset hr (face_closed _ _).isOpen_compl hs
  refine ⟨fun x ↦ if x ∈ V ∧ x ∉ L then 1 else 0, ?_, ?_⟩
  · intro b x hx
    cases b
    · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds
        (show x ∉ closure V from fun h ↦ hV h hx)] with y hy
      exact ite_eq_right (fun h ↦ hy (subset_closure h.1))
    · have hx' : x ∈ R := by
        obtain ⟨w,rfl⟩ := quotient_project.surjective x
        obtain ⟨i,hi,he⟩ := in_pick.mp hx
        exact in_pick.mpr ⟨_,hi,by change loc i w k = 1/4 at he; linarith⟩
      have hn : x ∉ L := disjoint_left.mp
        (show Disjoint (face k true) L from pick_disjoint fun v h e ↦ by
          change v k = 1/4 at h
          linarith) hx
      filter_upwards [hv.mem_nhds (hR hx'),hl.isOpen_compl.mem_nhds hn] with y hy hy'
      exact ite_eq_left ⟨hy,hy'⟩
  · intro w i hi
    have e : project w ∈ L ↔ loc i w k ≤ 0 := live_pick hi
    unfold bit
    split
    · rename_i h
      exact ite_eq_right (fun hm ↦ hm.2 (e.mpr h))
    · rename_i h
      exact ite_eq_left ⟨hR ((live_pick hi).mpr (le_of_not_ge h)),mt e.mp h⟩

end TopologyByExample.OpenProblems.Resolved.GapProduct
