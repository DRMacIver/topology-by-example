/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Readings

/-!
# Graphs of observations in the smaller presentation

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

variable {T L : Type} [LinearOrder T] [LinearOrder L] {M : Frame T}
    {D : ℕ → Query} {p : List T} {b : T} {s : Scale T L} {r : Reading T L}

theorem Sketch.Computes.split {a c : Sketch} {u v w : List T}
    (h : (a.join c).Computes M D p (u ++ v) w) (hu : u.length = a.arity) :
    ∃ x y, a.Computes M D p u x ∧ c.Computes M D p v y ∧ w = x ++ y := by
  unfold Computes at h
  rw [Run, ← hu, List.take_left, List.drop_left] at h
  exact ⟨_, _, h.1, h.2, (List.take_append_drop _ _).symm⟩

theorem Sketch.Computes.middle {a c e : Sketch} {u v w x y : List T}
    (hu : c.Computes M D p u x) (hw : e.Computes M D p w y)
    (j : ℕ) (t : T) (hv : v.length = a.arity) :
    (Check.rel j).pull M D p (c.join (input.join (a.join e))) (u ++ t :: v ++ w) ↔
      ∃ z, a.Computes M D p v z ∧ M.rel j (x ++ t :: z ++ y) := by
  have ht : input.Computes M D p [t] [t] := ⟨rfl, rfl⟩
  simp only [List.append_assoc, List.cons_append]
  constructor
  · rintro ⟨z, hz, hh⟩
    obtain ⟨_, _, hx, hr, rfl⟩ := hz.split hu.shape.1
    obtain rfl := hu.unique hx
    obtain ⟨_, _, hx', hr', rfl⟩ := Sketch.Computes.split (u := [t]) (v := v ++ w) hr rfl
    obtain rfl := ht.unique hx'
    obtain ⟨_, _, ha, hy, rfl⟩ := hr'.split hv
    obtain rfl := hw.unique hy
    exact ⟨_, ha, hh⟩
  · rintro ⟨z, hz, hh⟩
    exact ⟨_, hu.join (ht.join (hz.join hw)), hh⟩

theorem Recorded.along (hr : Recorded M s r) (hc : Covers M D p b)
    {a : Sketch} (ha : a.width = r.arity) :
    Recorded (chart M D p b) s (r.along M D p a) := by
  refine ⟨hr.along_unique hc a, ?_, ?_⟩
  · rintro v hv y ⟨w, hw, he⟩
    exact hr.below _ (hw.inside hc.params (hv.mono hc.sub)) _ he
  intro d hd ht
  obtain ⟨j, x, y, hx, hy, he⟩ := hr.test d hd ht
  obtain ⟨c, u, hu, hc'⟩ := hc.word hx
  obtain ⟨e, w, hw, he'⟩ := hc.word hy
  obtain ⟨i, hi⟩ := chart_test M D p b (c.join (input.join (a.join e))) (.rel j)
  refine ⟨i, u, w, hu, hw, fun t ht' v hv hm ↦ ?_⟩
  rw [hi, hc'.middle (a := a) he' j t hv]
  exact exists_congr fun z ↦ and_congr_right fun hz ↦
    he t ht' z (hz.shape.2.trans ha) (hz.inside hc.params (hm.mono hc.sub))

end TopologyByExample.Approachability
