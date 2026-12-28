/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CofinalBounds

/-!
# Ranges of computations with restricted inputs and witnesses

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

/-- Values of the reading after running a single computation. V restricts
the inputs and S bounds all remaining variables. -/
def outputs (M : Frame T) (D : ℕ → Query) (p : List T) (r : Reading T L)
    (e : Sketch) (V : Set (List T)) (S : Set T) : Set L :=
  {y | ∃ v ∈ V, ∃ w, Inside S w ∧ e.Run M D S p v w ∧ r.graph w y}

variable {V : Set (List T)} {S : Set T}

omit [LinearOrder L] in
theorem outputs_mono : Monotone (outputs M D p r e V) := by
  rintro S S' h y ⟨v, hv, w, hw, he, hy⟩
  exact ⟨v, hv, w, hw.mono h, he.mono h, hy⟩

theorem Recorded.outputs_below (h : Recorded M s r) (hs : S ⊆ M.carrier) :
    outputs M D p r e V S ⊆ Iio s.top :=
  fun _ ⟨_, _, _, hw, _, hy⟩ ↦ h.below _ (hw.mono hs) _ hy

theorem Recorded.outputs_size (h : Recorded M s r) (hs : S ⊆ M.carrier) :
    #(outputs M D p r e V S) ≤ #V := by
  let A := outputs M D p r e V S
  have he (x : A) : ∃ v : V, ∃ w, Inside S w ∧ e.Run M D S p v.val w ∧ r.graph w x.val := by
    obtain ⟨v, hv, hw⟩ := x.property
    exact ⟨⟨v, hv⟩, hw⟩
  choose f hf using he
  apply mk_le_of_injective (f := f)
  intro x y hg
  obtain ⟨u, hi, hu, hx⟩ := hf x
  obtain ⟨w, _, hw, hy⟩ := hf y
  rw [hg] at hu
  obtain rfl := hu.unique hw
  exact Subtype.ext (h.unique _ (hi.mono hs) _ _ hx hy)

omit [LinearOrder L] in
theorem outputs_bounded (hp : Inside M.carrier p) {y : L}
    (h : y ∈ outputs M D p r e V M.carrier) {b} (hb : b ∈ M.carrier) :
    ∃ c ∈ M.carrier, b ≤ c ∧ Inside (Iic c) p ∧ y ∈ outputs M D p r e V (Iic c) := by
  obtain ⟨v, hv, w, hw, he, hy⟩ := h
  obtain ⟨d, hd, hbd, hh⟩ := (inside_append.mpr ⟨hp, hw⟩).bounds hb
  obtain ⟨c, hc, hdc, he'⟩ := Computes.bound he hd
  obtain ⟨h₁, h₂⟩ := inside_append.mp (hh.mono (Iic_subset_Iic.mpr hdc))
  exact ⟨_, hc, hbd.trans hdc, h₁, v, hv, w, h₂, he', hy⟩

end TopologyByExample.Approachability
