/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.SeedStep

/-!
# A monochromatic wall trace on one coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable (w : Wall f)
include w

theorem twice_fun (u : Coordinate → X) : u + u = 0 := funext fun i ↦ w.twice (u i)

private theorem decompose {x : ℕ → Coordinate → X} {y : Coordinate → X}
    (hy : y ∈ AddSubgroup.closure (range x)) (hn : y ≠ 0) :
    ∃ n, ∃ z ∈ AddSubgroup.closure (x '' Iio n), y = x n + z := by
  simpa [rows] using rows_last (S := ∅) (p := x) (fun n ↦ twice_fun w (x n))
    (show y ∈ rows ∅ x univ by simpa [rows]) (by simpa)

omit w [TopologicalSpace X] in
private theorem project {x : ℕ → Coordinate → X} {v : ℕ → X} {i : Coordinate}
    (h : ∀ n, x n i = v n) {n : ℕ} {z : Coordinate → X}
    (hz : z ∈ AddSubgroup.closure (x '' Iio n)) :
    z i ∈ AddSubgroup.closure (v '' Iio n) := by
  let g : (Coordinate → X) →+ X := Pi.evalAddMonoidHom _ i
  have he : g ∘ x = v := funext h
  have hs := AddSubgroup.mem_map_of_mem g hz
  rw [AddMonoidHom.map_closure, image_image, ← comp_def, he] at hs
  exact hs

variable [IsTopologicalAddGroup X] [T1Space X]

/-- A sequence realising the specified open and wall conditions. The trace
assertion holds for every lift of this sequence to the whole product. -/
theorem seed_coordinate (E : Set ℕ) (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (hp : ∀ n, ∃ t ∈ U n, n ∈ E → f t = 0) :
    ∃ v : ℕ → X, (∀ n, v n ∈ U n) ∧ (∀ n ∈ E, f (v n) = 0) ∧
      ∀ (x : ℕ → Coordinate → X) (i : Coordinate), (∀ n, x n i = v n) →
        ∀ y ∈ AddSubgroup.closure (range x), f (y i) = 0 → ∃ n ∈ E, x n = y := by
  let A (n : ℕ) (q : ∀ j, j < n → X) :=
    (↑(AddSubgroup.closure (range fun j : Iio n ↦ q j j.property)) : Set X)
  have ex (n) (q) : ∃ t, Good f (n ∈ E) (U n) (A n q) t :=
    good_exists w _ (finite_generated w (finite_range _)) (ho n) (hp n)
  let v : ℕ → X := wellFounded_lt.fix fun n q ↦ (ex n q).choose
  have hv (n) : Good f (n ∈ E) (U n) (AddSubgroup.closure (v '' Iio n)) (v n) := by
    conv_rhs => unfold v; rw [WellFounded.fix_eq]
    rw [image_eq_range]
    exact (ex n fun j _ ↦ v j).choose_spec
  refine ⟨v, fun n ↦ (hv n).1, fun n ↦ (hv n).2.1, ?_⟩
  intro x i he y hy hf
  have lift (a) (ha : a ∈ AddSubgroup.closure (range x)) (hn : a ≠ 0) :
      a i ≠ 0 ∧ (f (a i) = 0 → ∃ n ∈ E, ∃ z ∈ AddSubgroup.closure (range x),
        a = x n + z ∧ z i = 0) := by
    obtain ⟨n,z,hz,rfl⟩ := decompose w ha hn
    have hs := (hv n).2.2 (z i) (project he hz)
    rw [Pi.add_apply, he]
    refine ⟨hs.1, fun h ↦ ⟨n, (hs.2 h).1, z, ?_, rfl, (hs.2 h).2⟩⟩
    exact AddSubgroup.closure_mono (image_subset_range _ _) hz
  obtain ⟨n,hn,z,hz,rfl,h⟩ := (lift y hy (by rintro rfl; exact w.origin hf)).2 hf
  have he' : z = 0 := Classical.byContradiction fun hh ↦ (lift z hz hh).1 h
  exact ⟨n,hn,by rw [he', add_zero]⟩

end TopologyByExample.BooleanLipham
