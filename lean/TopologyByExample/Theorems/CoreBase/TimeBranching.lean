/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.TimeExtension
import Mathlib.Tactic.NormNum

/-!
# Branching and absence of isolated points with extended time

Specializations in the original grid preserve time. All chains and
branching witnesses can therefore be lifted at a fixed extra coordinate.
On the final interval the original time line rules out isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CoreBase.TimeExtension

variable {F Z : Type} [TopologicalSpace F] [TopologicalSpace Z] (E : TimeExtension Z)
  {v : F × Grid} {P C Q : Bool} (x : E.Space v P C Q)

private def liftAt (y : CoreBase.Space v P C Q) (hy : x.val.1 ⤳ y) : E.Space v P C Q :=
  ⟨(y, x.val.2), by
    change x.val.2 ∈ E.fibre y.time
    rw [← CoreBase.Space.spec_time hy]
    exact x.property⟩

private theorem liftAt_spec {y z : CoreBase.Space v P C Q}
    (hy : x.val.1 ⤳ y) (hz : x.val.1 ⤳ z) (h : y ⤳ z) :
    E.liftAt x y hy ⤳ E.liftAt x z hz :=
  (subtype_specializes_iff _ _).mpr (h.prod specializes_rfl)

private theorem liftAt_live {y : CoreBase.Space v P C Q} (hy : x.val.1 ⤳ y) (h : Live y) :
    Live (E.liftAt x y hy) := by
  obtain ⟨f, rfl, hf⟩ := h
  have hm : ∀ n, x.val.1 ⤳ f n :=
    Nat.rec hy fun n ih ↦ ih.trans (hf n).1
  refine ⟨fun n ↦ E.liftAt x (f n) (hm n), rfl, fun n ↦
    ⟨E.liftAt_spec x _ _ (hf n).1, fun he ↦ (hf n).2 ?_⟩⟩
  exact congrArg (fun w : E.Space v P C Q ↦ w.val.1) he

/-- Each point is maximal or has two incomparable live specializations. -/
theorem branching [T1Space Z] : (∀ y, x ⤳ y → x = y) ∨ Rich x := by
  rcases CoreBase.Space.branching x.val.1 with h | ⟨y, z, hy, hz, hyz, hzy, ly, lz⟩
  · left
    intro y hs
    have ht : x.val.2 ⤳ y.val.2 := ((subtype_specializes_iff _ _).mp hs).snd
    exact Subtype.ext (Prod.ext (h _ (hs.map E.continuous_proj)) (specializes_iff_eq.mp ht))
  · exact Or.inr ⟨E.liftAt x y hy, E.liftAt x z hz,
      (subtype_specializes_iff _ _).mpr (hy.prod specializes_rfl),
      (subtype_specializes_iff _ _).mpr (hz.prod specializes_rfl),
      fun h ↦ hyz (h.map E.continuous_proj), fun h ↦ hzy (h.map E.continuous_proj),
      E.liftAt_live x hy ly, E.liftAt_live x hz lz⟩

/-- No singleton is open, for any topology on either auxiliary space. -/
theorem not_isOpen_singleton : ¬ IsOpen ({x} : Set (E.Space v P C Q)) := by
  intro ho
  by_cases h : Q = true ∧ 3 < x.val.1.time
  · have hm : x.val.1 ∈ E.incl ⁻¹' ({x} : Set (E.Space v P C Q)) :=
      Subtype.ext (Prod.ext rfl (E.late _ h.2 _ x.property).symm)
    have hd := Rat.denseRange_cast.sdiff_finite (finite_singleton x.val.1.time)
    obtain ⟨y, hy, hd', _⟩ := CoreBase.Space.nearby (ho.preimage E.continuous_incl) hm hd
      (fun ht ↦ False.elim (h.2.not_ge ((x.val.1.extra ht).2.trans_le (by norm_num))))
    exact hd'.2 (congrArg (fun w : E.Space v P C Q ↦ w.val.1.time)
      (show E.incl y = x from hy))
  · let g := x.val.1.vertex.2
    let b : CoreBase.Space v P C Q :=
      ⟨(x.val.1.time, (x.val.1.vertex.1, Grid.cap g g), x.val.1.tag),
        x.val.1.allowed, fun hQ h3 ↦ (h ⟨hQ, h3⟩).elim, x.val.1.extra⟩
    let y : E.Space v P C Q := ⟨(b, x.val.2), x.property⟩
    have hs : b ⤳ x.val.1 := CoreBase.Space.spec.mpr
      ⟨rfl, specializes_rfl.prod (Grid.cap_spec g g), id⟩
    have ht : y ⤳ x := (subtype_specializes_iff _ _).mpr (hs.prod specializes_rfl)
    have he : y = x := ht.mem_open ho (mem_singleton _)
    exact Grid.cap_ne g g (congrArg (fun w : E.Space v P C Q ↦ w.val.1.vertex.2) he)

end TopologyByExample.CoreBase.TimeExtension
