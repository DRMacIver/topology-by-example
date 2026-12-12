/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Layer

/-!
# Weak contractibility for coverings of compact CW complexes

A map from a covering of a compact CW complex into a simply connected
aspherical space contracts by induction over the skeleta of the base.
This gives the weakly contractible case of Whitehead's theorem for such
spaces. Compactness is only required downstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

variable {X E Y : Type*} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace Y]
  [CompactSpace X] {p : E → X} [SimplyConnectedSpace Y] [AsphericalSpace Y]

private theorem shrink_stage [T2Space X] [hX : CWComplex (univ : Set X)]
    (hp : IsCoveringMap p) (f : C(E, Y)) (y : Y) (n : ℕ) :
    ∃ G : E → C(I, Y), ContinuousOn G (stage p n) ∧
      ∀ e ∈ stage p n, G e 0 = f e ∧ G e 1 = y := by
  induction n with
  | zero =>
    have he : stage p 0 = ∅ := by simp [stage, CWComplex.skeletonLT_zero_eq_empty]
    rw [he]
    exact ⟨fun _ ↦ .const _ y, continuous_const.continuousOn, by simp⟩
  | succ n ih =>
    obtain ⟨G, hg, he⟩ := ih
    have hex (i : hX.cell n) (b : C(Disk n, E)) (hb : p ∘ b = diskMap i) :
        ∃ F : C(Disk n, C(I, Y)), (∀ x, F x 0 = f (b x)) ∧ (∀ x, F x 1 = y) ∧
          ∀ x : Rim n, F (rim x) = pause (G (b (rim x))) := by
      let H : C(Rim n, C(I, Y)) :=
        ⟨fun x ↦ G (b (rim x)),
          hg.comp_continuous (b.continuous.comp rim.continuous) (boundary_mem hb)⟩
      exact step_cell (f.comp b) y H (fun x ↦ (he _ (boundary_mem hb x)).1)
        (fun x ↦ (he _ (boundary_mem hb x)).2)
    choose F h₀ h₁ hbd using hex
    obtain ⟨T, ht, hold, hnew⟩ := glue_layer hp (fun e ↦ pause (G e))
      (pause.continuous.comp_continuousOn hg) F hbd
    refine ⟨T, ht, fun e hem ↦ ?_⟩
    rcases stage_cases hp hem with h | ⟨i, b, x, hb, rfl⟩
    · rw [hold h, pause_zero, pause_one]
      exact he _ h
    · rw [hnew i b hb x]
      exact ⟨h₀ i b hb x, h₁ i b hb x⟩

/-- All maps into a simply connected aspherical target are null-homotopic
when the domain covers a compact CW complex. -/
theorem homotopic_const [hX : CWComplexSpace X] (hp : IsCoveringMap p)
    (f : C(E, Y)) (y : Y) : f.Homotopic (.const E y) := by
  have := hX.t2
  obtain ⟨h⟩ := hX.cw
  obtain ⟨n, hn⟩ := stage_all p
  obtain ⟨G, hg, he⟩ := shrink_stage hp f y n
  rw [hn, continuousOn_univ] at hg
  rw [hn] at he
  let H : C(E, C(I, Y)) := ⟨G, hg⟩
  exact ⟨H.uncurry.comp .prodSwap, fun e ↦ (he e trivial).1, fun e ↦ (he e trivial).2⟩

/-- A weakly contractible covering of a compact CW complex is contractible. -/
theorem contractible_cover [CWComplexSpace X] (hp : IsCoveringMap p)
    [SimplyConnectedSpace E] [AsphericalSpace E] : ContractibleSpace E := by
  rw [contractible_iff_id_nullhomotopic]
  exact ⟨Classical.arbitrary E, homotopic_const hp _ _⟩

/-- A simply connected aspherical compact CW complex is contractible. -/
theorem contractible [hX : CWComplexSpace X] [SimplyConnectedSpace X] [AsphericalSpace X] :
    ContractibleSpace X := by
  have := hX.t2
  exact contractible_cover (isLocalHomeomorph_iff_isCoveringMap.mp
    (Homeomorph.refl X).isLocalHomeomorph)

end TopologyByExample.AsphericalCW
