/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinVertices

/-!
# Trajectories avoiding a final level

A free edge with acceptable input coordinate admits another such edge until the trajectory ends.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {G : Subgroup Motion} {T : Table} {x : V} {w : Steps G} {β : ℂ}
  {m : Mode} {U : Set Motion} {f : Motion}

theorem steer (hr : Room m T U f) (hw : Reduced w) (hv : Available T x w)
    (ha : Accept m β w x.1) :
    Freeze m T U (fun g ↦ run g w x) (fun z ↦ z.1 ≠ β) := by
  classical
  induction w generalizing x T f with
  | nil => exact hr.freeze ha
  | cons l w ih =>
    obtain ⟨b, g⟩ := l
    have h := next_free hw.1 (m.output b x.1) T x
    have hf : ∀ᶠ y in (m.region (act b f x)).generic,
        Available (insert (edge b x y) T) (g.val y) w ∧ Accept m β w (g.val y).1 := by
      rw [Mode.region_act hr.ok]
      exact (h.and ha).mono fun _ hy ↦ ⟨hy.1 hy.2.1, hy.2.2⟩
    obtain ⟨y, u, ⟨hy, he⟩, hu⟩ := hr.place (b := b) hv hf
    have hi := ih hu hw.2 hy he
    apply hi.relax (Finset.subset_insert _ _)
    intro v h'
    simp only [run, Motion.mul_apply, (fits_insert.mp h').1]

/-- Words whose leading letter and signs require a direct variation test. -/
def Need (m : Mode) (a : G) (w : Steps G) : Prop :=
  w ≠ [] ∧ (m = .free ∨ ¬ Vertical a.val)

theorem acceptable_start (hG : Admissible G) {a : G} (hn : Need m a w) (β : ℂ) :
    ∀ᶠ p in Region.generic (some 0), Accept m β w (a.val p).1 := by
  cases m with
  | free =>
    cases w with
    | nil => exact (hn.1 rfl).elim
    | cons l w =>
      obtain ⟨b, g⟩ := l
      exact Eventually.of_forall fun _ ↦ accept_all β _ b g w
  | scale c =>
    have hv := (hG a.val a.property).resolve_left (hn.2.resolve_left (by simp))
    exact through_varies hv (accept_scale hG c β w)

theorem steer_word (hG : Admissible G) (hr : Room m T U f)
    {a : G} (hw : Reduced w) (hn : Need m a w) (β : ℂ) :
    ∃ p ∈ B, Freeze m T U (fun g ↦ word a w g p) (fun z ↦ z.1 ≠ β) := by
  have h := (available (g := a.val) (some 0) T w).and (acceptable_start hG hn β)
  obtain ⟨p, _, hp, hv, ha⟩ := Region.realize h
    (show (0 : V) ∈ Region.carrier (some 0) from rfl) univ_mem
  exact ⟨p, hp, steer hr hw hv ha⟩

end TopologyByExample.VerticalBernstein
