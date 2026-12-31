/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Push

/-!
# Moving a closed side strictly inside itself

At a coordinate carrying the preferred sign the positive displacement
forces that sign strictly. This suffices by monotonicity of the mask,
including at corners where several faces meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}

private theorem strict_bit {u v : ℝ} {b : Bool} (ht : 0 < t)
    (h : (side u v).getD b = b) : side u (v + t * stepSign b) = some b := by
  cases b
  · have he : v ≤ u := le_of_not_gt fun hu ↦ by rw [side_pos.mpr hu] at h; contradiction
    rw [side_neg]
    simp only [stepSign, Bool.false_eq_true, ↓reduceIte]
    linarith
  have he : u ≤ v := le_of_not_gt fun hu ↦ by rw [side_neg.mpr hu] at h; contradiction
  rw [side_pos]
  simp only [stepSign, ↓reduceIte]
  linarith

theorem Mask.Inc.into {p : Bits} (hf : f.Inc p) (ht : 0 < t) (hb : f.meets (dir a b))
    (hc : ∀ i, f.uses i → c i = b i + t * stepSign (p i)) :
    f.meets (dir a c) ∧ ¬f.wall (dir a c) := by
  classical
  have hd (u : Bits) : f (fill (dir a c) u) := by
    let q : Bits := fun i ↦ if f.uses i then p i else fill (dir a c) u i
    apply (hf.change (q := q) (fun i hi ↦ ite_eq_left hi)).all (hf.test.mp hb)
    intro i
    by_cases hi : f.uses i
    · by_cases ho : fill (dir a b) p i = p i
      · right
        rw [show q i = _ from ite_eq_left hi]
        apply fill_some
        rw [dir, hc i hi]
        exact strict_bit ht ho
      by_cases he : fill (dir a c) u i = p i
      · exact Or.inr (he.trans (ite_eq_left hi).symm)
      exact Or.inl (by
        rcases either_sign (fill (dir a b) p i) (p i) with h | h
        · exact (ho h).elim
        exact ((either_sign _ _).resolve_left he).trans h.symm)
    exact Or.inr (ite_eq_right hi).symm
  exact ⟨hf.test.mpr (hd p), fun he ↦ (hf.boundary.mp he).2 (hd _)⟩

theorem Push.enters (h : Push π S T σ w) (hp : Sheet π)
    (hv : Side π T σ V) (hx : x ∈ T) {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {y : ι → X} (ht : Tendsto t l fine) (hy : Tendsto y l (𝓝 x)) :
    ∀ᶠ i in l, y i ∈ V → move π w (t i) (y i) ∈ V \ T := by
  obtain ⟨f, hf, hm, hn⟩ := hv _ hx
  have he (i : Axis) : ∀ᶠ z in 𝓝 x, f.uses i → w z i = stepSign (σ i (π x i)) := by
    by_cases hi : f.uses i
    · have h' : x ∈ locus π T i := by
        rw [locus, mem_ofPred_eq, hm.test hp, Mask.active_wall]
        exact hi
      exact (h.shifts h').mono fun _ ha _ ↦ ha
    exact Eventually.of_forall fun _ ha ↦ (hi ha).elim
  have hd := h.field.limit hp ht hy
  filter_upwards [hy.eventually hn, hd.eventually hm, hd.eventually hn,
    ht.eventually eventually_pos,
    hy.eventually (eventually_all.mpr he), h.field.coordinate hp ht hy]
    with i hi hc he' ht' hs hu hb
  obtain ⟨ha, hn'⟩ := hf.into ht' (hi.mp hb) (c := π (move π w (t i) (y i))) (by
    intro j hj
    rw [hu, Pi.add_apply, Pi.smul_apply, hs j hj]
    rfl)
  exact ⟨he'.mpr ha, fun ha' ↦ hn' (hc.mp ha')⟩

end TopologyByExample.FixedPointIndex.Cubical
