/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import Mathlib.Topology.Homotopy.Contractible
import all TopologyByExample.Spaces.EndFanContraction

/-!
# Contracting the integer incidence line

The moving threshold on the branched spine stops at zero, without ever
reaching its added end. Combining this motion with its reflection clamps
the integer incidence line to a shrinking interval about the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Zigzag

open EndFan

private def includeSpine : Spine → EndFan.Space
  | v n _ => .v n
  | e n _ => .e n

private theorem continuous_includeSpine : Continuous includeSpine := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun _ ↦ isOpen_discrete _,
    fun _ ↦ isOpen_discrete _, fun n _ h ↦ ?_, fun n _ h ↦ ?_⟩
  · exact hu.1 (.v n) h (show EndFan.Space.e n ∈ near (.v n) by simp [near])
  · exact hu.1 (.v (n + 1)) h (show EndFan.Space.e n ∈ near (.v (n + 1)) by simp [near])

private def project : EndFan.Space → Spine
  | .v n | .w n _ | .s n _ => v n ()
  | .e n => e n ()
  | .tip => v 0 ()

private theorem continuousAt_project {x : EndFan.Space} (hx : x ≠ .tip) :
    ContinuousAt project x := by
  refine tendsto_nhds.mpr fun U hu h ↦ ?_
  filter_upwards [(near_open hx).mem_nhds (mem_near x)] with y hy
  cases x with
  | v n =>
    change v n () ∈ U at h
    rcases hy with (rfl | rfl | rfl) | ⟨k, rfl⟩
    · exact h
    · exact hu.2.2.2 (n - 1) () (by simpa using h)
    · exact hu.2.2.1 n () h
    · exact h
  | w n k => rcases hy with rfl | rfl <;> exact h
  | e n | s n k | tip =>
    obtain rfl := mem_singleton_iff.mp hy
    exact h

private def reflect : Spine → Spine
  | v n _ => v (-n) ()
  | e n _ => e (-n - 1) ()

private theorem continuous_reflect : Continuous reflect := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun _ ↦ isOpen_discrete _,
    fun _ ↦ isOpen_discrete _, fun n _ h ↦ ?_, fun n _ h ↦ ?_⟩
  · change v (-n) () ∈ U at h
    exact hu.2.2.2 (-n - 1) () (by simpa using h)
  · change v (-(n + 1)) () ∈ U at h
    rw [show -(n + 1) = -n - 1 by omega] at h
    exact hu.2.2.1 (-n - 1) () h

private theorem reflect_twice (x : Spine) : reflect (reflect x) = x := by
  cases x <;> simp [reflect]

private def sweep (t : I) (x : Spine) : Spine :=
  project (push (min (clock t) (moment 0)) (includeSpine x))

private theorem continuous_sweep : Continuous (Function.uncurry sweep) := by
  have hc : Continuous (fun p : I × Spine ↦ push (min (clock p.1) (moment 0))
      (includeSpine p.2)) :=
    push_continuous.comp (((clock.continuous.comp continuous_fst).min continuous_const).prodMk
      (continuous_includeSpine.comp continuous_snd))
  refine continuous_iff_continuousAt.mpr fun ⟨t, x⟩ ↦
    (continuousAt_project ?_).comp (hc.continuousAt (x := (t, x)))
  have ht : min (clock t) (moment 0) ≠ ⊤ :=
    ((min_le_right _ _).trans_lt (EReal.coe_lt_top _)).ne
  change push (min (clock t) (moment 0)) (includeSpine x) ≠ .tip
  cases x <;> simp [includeSpine, push, waitUntil, walk, ht] <;> split_ifs <;> simp

private theorem sweep_zero (x : Spine) : sweep 0 x = x := by
  have h (n : ℤ) : (⊥ : EReal) < moment n := EReal.bot_lt_coe _
  cases x <;> simp [sweep, clock.source, includeSpine, push, waitUntil, h, project]

private theorem sweep_end (x : Spine) : sweep 1 (reflect (sweep 1 x)) = v 0 () := by
  have sv (n : ℤ) : sweep 1 (v n ()) = if 0 < n then v n () else v 0 () := by
    simp only [sweep, clock.target, min_eq_right le_top, includeSpine, push, waitUntil,
      moment_mono.lt_iff_lt, walk_moment]
    split <;> rfl
  have se (n : ℤ) : sweep 1 (e n ()) = if 0 < n + 1 then e n () else v 0 () := by
    simp only [sweep, clock.target, min_eq_right le_top, includeSpine, push, waitUntil,
      moment_mono.lt_iff_lt, walk_moment]
    split <;> rfl
  cases x with
  | v n _ => rw [sv]; split <;> simp [reflect, sv]; omega
  | e n _ => rw [se]; split <;> simp [reflect, sv, se]; omega

/-- The incidence line contracts to its vertex at zero by clamping from both sides. -/
public theorem contractible_spine : ContractibleSpace Spine := by
  refine (contractible_iff_id_nullhomotopic Spine).mpr ⟨v 0 (), ⟨?_⟩⟩
  refine { toFun := fun p ↦ reflect (sweep p.1 (reflect (sweep p.1 p.2)))
           continuous_toFun := continuous_reflect.comp (continuous_sweep.comp
             (continuous_fst.prodMk (continuous_reflect.comp continuous_sweep)))
           map_zero_left := fun x ↦ by simp [sweep_zero, reflect_twice]
           map_one_left := fun x ↦ by rw [sweep_end]; rfl }

end TopologyByExample.Zigzag
