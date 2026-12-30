/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Maps
import Mathlib.Topology.Constructions

/-!
# Maps on products of distinct midpoint axes

Each output coordinate can only use the matching input.
This follows from varying one coordinate at a time and
then passing to the limit over finite sets of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Products

open Selection

/-- A product using each chosen factor at most once. -/
abbrev Box (E : Set ℝ → Set ℝ) (A : Set (Set ℝ)) := ∀ i : A, Points (E i.val)

variable {L : Set ℝ} {E : Set ℝ → Set ℝ} (h : Family L E)
  {A : Set (Set ℝ)} {j : Set ℝ} {f : Box E A → Points (E j)}
include h

/-- A map to one factor is insensitive to all other coordinates. -/
theorem agree (hf : Continuous f) {a b : Box E A}
    (he : ∀ i : A, i.val = j → a i = b i) : f a = f b := by
  classical
  let g (S : Finset A) : Box E A := fun i ↦ if i ∈ S then b i else a i
  have hg : Tendsto g atTop (𝓝 b) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset A)] with S hS
    have hi : i ∈ S := hS (Finset.mem_singleton_self i)
    simp [g, hi]
  have hk (S : Finset A) : f (g S) = f a := by
    induction S using Finset.induction_on with
    | empty => simp [g]
    | @insert i S hi ih =>
      rw [← ih]
      by_cases hj : i.val = j
      · congr 1
        funext k
        rcases eq_or_ne k i with rfl | hn
        · simp [g, hi, he _ hj]
        simp [g, hn]
      have he' : g (insert i S) = update (g S) i (b i) := by
        funext k
        rcases eq_or_ne k i with rfl | hn
        · simp [g]
        simp [g, hn]
      have hc : Continuous (fun x ↦ f (update (g S) i x)) :=
        hf.comp (continuous_const.update _ continuous_id)
      rw [he', h.constant hj hc (b i) (g S i), update_eq_self]
  have hc : Tendsto (f ∘ g) atTop (𝓝 (f a)) :=
    tendsto_const_nhds.congr (fun S ↦ (hk S).symm)
  exact tendsto_nhds_unique hc (hf.continuousAt.tendsto.comp hg)

/-- A self-map of any product of distinct members acts coordinatewise
by clamping to independently chosen intervals. -/
theorem coordinate {F : Box E A → Box E A} (hf : Continuous F) (i : A) :
    ∃ a b : Points (E i.val), pos a ≤ pos b ∧ ∀ x, F x i = clip a b (x i) := by
  classical
  let c : Box E A := fun _ ↦ atPos _ 0 (by simp)
  let f (p : Points (E i.val)) := F (update c i p) i
  have hfi := (continuous_apply i).comp hf
  have hc : Continuous f := hfi.comp (continuous_const.update _ continuous_id)
  obtain ⟨a, b, hab, he⟩ := (self_maps h i.val f).mp hc
  refine ⟨a, b, hab, fun x ↦ ?_⟩
  rw [← he]
  apply agree h hfi
  intro k hk
  rw [show k = i from Subtype.ext hk, update_self]

/-- The maps between distinct factors being constant is enough
to make every self-map of every subproduct idempotent. -/
theorem idempotent {F : Box E A → Box E A} (hf : Continuous F) (x) : F (F x) = F x := by
  funext i
  obtain ⟨a, b, hab, he⟩ := coordinate h hf i
  rw [he, he, clip_idempotent _ _ hab]

end Products

end Axis

end TopologyByExample.LuzinResolution
