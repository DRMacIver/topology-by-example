/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinSteer

/-!
# Variation as an open dense requirement

Freeze one trajectory and choose another avoiding its terminal level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {G : Subgroup Motion} {T : Table} {a : G} {w : Steps G}
  {m : Mode} {U : Set Motion} {f : Motion}

theorem varies_dense (hG : Admissible G) (hr : Room m T U f)
    (hw : Reduced w) (hn : Need m a w) :
    ∃ g, Room m T U g ∧ Varies (word a w g) := by
  obtain ⟨x, hx, W, hW, g, hg, y, _, hey⟩ := steer_word hG hr hw hn 0
  obtain ⟨z, hz, R, hR, h, hh, v, hv, hev⟩ := steer_word hG hg hw hn y.1
  have hf : Fits h W := fun _ hp ↦ hh.fits _ (hR hp)
  have hr' : Room m T U h := ⟨hh.ok, fun _ hp ↦ hf _ (hW hp), hh.openU, hh.mem⟩
  exact ⟨h, hr', _, ⟨z, hz, congrArg Prod.fst (hev _ hh.fits)⟩,
    _, ⟨x, hx, congrArg Prod.fst (hey _ hf)⟩, hv⟩

theorem continuous_test (a : G) (w : Steps G) (x : V) :
    Continuous (fun f ↦ word a w f x) :=
  Motion.continuous_apply (continuous_word _ _) continuous_const

theorem open_test (a : G) (w : Steps G) : IsOpen {f | Varies (word a w f)} := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro f ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hn⟩
  have h := isOpen_ne_fun (continuous_test a w x).fst (continuous_test a w y).fst
  exact mem_of_superset (h.mem_nhds hn) fun g hg ↦
    ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hg⟩

theorem admissible_word (hG : Admissible G) (hf : f ∈ m.permits)
    (he : ∀ (a : G) w, Reduced w → Need m a w → Varies (word a w f))
    (a : G) (hw : Reduced w) : Vertical (word a w f) ∨ Varies (word a w f) := by
  induction w generalizing a with
  | nil => rw [word_nil]; exact hG _ a.property
  | cons l w ih =>
    obtain ⟨b, g⟩ := l
    by_cases hn : Need m a ((b, g) :: w)
    · exact .inr (he a _ hw hn)
    have hh := not_or.mp (mt (And.intro (List.cons_ne_nil _ _)) hn)
    have ha : Vertical a.val := not_not.mp hh.2
    have hg : Vertical (act b f) := by
      cases m with
      | free => exact (hh.1 rfl).elim
      | scale c =>
        cases b
        · exact ⟨_, (show Scales c f from hf).inv⟩
        · exact ⟨c, hf⟩
    rw [word_cons]
    exact (ih g hw.2).imp (fun hv ↦ hv.mul (hg.mul ha))
      (fun hv ↦ hv.mul_right (hg.mul ha))

theorem admissible_enlarged (hG : Admissible G) (hf : f ∈ m.permits)
    (he : ∀ (a : G) w, Reduced w → Need m a w → Varies (word a w f)) :
    Admissible (enlarged G f) := by
  intro h hh
  obtain ⟨a, w, hw, rfl⟩ := reduced_form hh
  exact admissible_word hG hf he a hw

end TopologyByExample.VerticalBernstein
