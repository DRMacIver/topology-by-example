/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Bisectors

/-!
# Common fixed points on isometric subsets of the plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {X ι : Type*} [MetricSpace X] {e : X → ℂ} {F : ι → X → X}

omit [MetricSpace X] in
/-- The fixed point of a map commuting with g is carried by g to
another fixed point. -/
private theorem preserves_fixed {f g : X → X} (hc : Function.Commute f g)
    {x : X} (hx : f x = x) : f (g x) = g x :=
  (hc x).trans (congrArg g hx)

/-- For commuting distance-preserving maps on a nonempty subset of
the plane it suffices to know that the individual maps and the
two-fold compositions have fixed points there. -/
theorem common_on_isometric_set (he : Isometry e) {A : Set X} (ha : A.Nonempty)
    (hm : ∀ i, MapsTo (F i) A A)
    (hd : ∀ i, ∀ x ∈ A, ∀ y ∈ A, dist (F i x) (F i y) = dist x y)
    (hc : ∀ i j, Function.Commute (F i) (F j))
    (hp : ∀ i, ∃ x ∈ A, F i x = x) (hq : ∀ i j, ∃ x ∈ A, F i (F j x) = x) :
    ∃ x ∈ A, ∀ i, F i x = x := by
  by_cases h : ∀ i, ∀ x ∈ A, F i x = x
  · obtain ⟨x, hx⟩ := ha
    exact ⟨x, hx, fun i ↦ h i x hx⟩
  push Not at h
  obtain ⟨i, a, ha, ha'⟩ := h
  obtain ⟨x, hx, hix⟩ := hp i
  by_cases h : ∀ j, F j x = x
  · exact ⟨x, hx, h⟩
  push Not at h
  obtain ⟨j, hj⟩ := h
  have hy := hm j hx
  have hiy := preserves_fixed (hc i j) hix
  have axis (k : ι) {z b : X} (hz : z ∈ A) (hf : F k z = z) (hb : b ∈ A) :
      dist z b = dist z (F k b) := by
    have h := hd k z hz b hb
    rw [hf] at h
    exact h.symm
  obtain ⟨u, hu, hju⟩ := hp j
  by_cases hiu : F i u = u
  · have unique {v : X} (hv : v ∈ A) (hiv : F i v = v) (hjv : F j v = v) : v = u :=
      bisectors_unique he ha'.symm hj.symm
        (axis i hx hix ha) (axis i hy hiy ha)
        (axis i hv hiv ha) (axis i hu hiu ha)
        (axis j hv hjv hx) (axis j hu hju hx)
    exact ⟨u, hu, fun k ↦ unique (hm k hu) (preserves_fixed (hc i k) hiu)
      (preserves_fixed (hc j k) hju)⟩
  have axis' {z b : X} (hz : z ∈ A) (hf : F j (F i z) = z) (hb : b ∈ A) :
      dist z b = dist z (F j (F i b)) := by
    have h := (hd j _ (hm i hz) _ (hm i hb)).trans (hd i _ hz _ hb)
    rw [hf] at h
    exact h.symm
  have axis₁ {z : X} (hz : z ∈ A) (hf : F j (F i z) = z) :
      dist z u = dist z (F i u) := by
    simpa only [preserves_fixed (hc j i) hju] using axis' hz hf hu
  have axis₂ {z : X} (hz : z ∈ A) (hf : F j (F i z) = z) :
      dist z x = dist z (F j x) := by
    simpa only [hix] using axis' hz hf hx
  obtain ⟨z, hz, hf⟩ := hq j i
  have unique {w : X} (hw : w ∈ A) (hfw : F j (F i w) = w) : w = z :=
    bisectors_unique he (Ne.symm hiu) hj.symm
      (axis i hx hix hu) (axis i hy hiy hu)
      (axis₁ hw hfw) (axis₁ hz hf) (axis₂ hw hfw) (axis₂ hz hf)
  refine ⟨z, hz, fun k ↦ unique (hm k hz) ?_⟩
  rw [hc i k z, hc j k (F i z), hf]

end TopologyByExample.PlanarLipschitz
