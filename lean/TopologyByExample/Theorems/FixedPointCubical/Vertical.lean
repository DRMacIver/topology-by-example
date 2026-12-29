/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Fibres

/-!
# The load near a single boundary lift

At a point where a single horizontal face is crossed, the load
changes by one. The same calculation will also detect crossings
of an individual wall with a chosen local side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

open Seam

variable {p : Bits} {f : Mask} {u : Dir → Prop} {d : Dir}

/-- A vertical line with prescribed transverse coordinates. -/
def vertical (a : Pt) (t : ℝ) : Pt := Function.update a 2 t

@[simp] theorem vertical_height (a : Pt) (t : ℝ) : vertical a t 2 = t := by
  simp [vertical]

theorem vertical_other (a : Pt) (t : ℝ) {i : Axis} (h : i ≠ 2) : vertical a t i = a i :=
  Function.update_of_ne h ..

@[simp] theorem vertical_start (a : Pt) : vertical a (a 2) = a := Function.update_eq_self ..

theorem vertical_mem (h : a 2 ≤ t) : vertical a t ∈ column a :=
  ⟨fun _ hi ↦ vertical_other a t hi, by rwa [vertical_height]⟩

theorem vertical_eq (h : b ∈ column a) : vertical a (b 2) = b := by
  ext i
  by_cases hi : i = 2
  · subst i
    exact vertical_height ..
  exact (vertical_other _ _ hi).trans (h.1 _ hi).symm

theorem continuous_vertical (a : Pt) : Continuous (vertical a) := by
  rw [continuous_pi_iff]
  intro i
  by_cases hi : i = 2
  · subst i
    simp only [vertical_height]
    exact continuous_id
  simp only [vertical_other _ _ hi]
  exact continuous_const

theorem Sheet.load_model (hp : Sheet π) (hs : IsCompact S) (hm : Model π S x u)
    (hu : ∀ y ∈ frontier S, π y = π x → y = x) :
    ∃ b : Bit, ∀ᶠ c in 𝓝 (π x),
      loadAt π S c = b + bit (Set.ofPred u) (dir (π x) c) := by
  classical
  obtain ⟨r, hr⟩ := hp x
  have ht := half_lt_self hr.pos
  have hd := hr.shrink (half_pos hr.pos) ht.le
  have hi : layer π (S \ ball x (r / 2)) (π x) ⊆ interior (S \ ball x (r / 2)) := by
    intro y hy
    have hn : y ∉ closedBall x (r / 2) := fun hz ↦ hy.1.2
      ((hr.inj (closedBall_subset_ball ht hz)
        (mem_ball_self hr.pos) hy.2).symm ▸ mem_ball_self hd.pos)
    have hh : y ∈ interior S := by_contra fun h ↦ hy.1.2
      ((hu y ⟨subset_closure hy.1.1, h⟩ hy.2).symm ▸ mem_ball_self hd.pos)
    rw [mem_interior_iff_mem_nhds, Set.sdiff_eq]
    exact inter_mem (mem_interior_iff_mem_nhds.mp hh)
      (mem_of_superset (isClosed_closedBall.isOpen_compl.mem_nhds hn)
        (compl_subset_compl.mpr ball_subset_closedBall))
  have hh := hp.constant_load (hs.diff isOpen_ball) hi
  have hc : Tendsto (pick π x) (𝓝 (π x)) (𝓝 x) := by
    simpa only [hd.pick_apply (mem_ball_self hd.pos)] using
      (hd.pick_continuousOn.continuousAt (ball_mem_nhds _ hd.pos)).tendsto
  refine ⟨loadAt π (S \ ball x (r / 2)) (π x), ?_⟩
  filter_upwards [hh, hc.eventually hm, ball_mem_nhds (π x) hd.pos] with c h₁ h₂ h₃
  rw [(hd.pick_spec h₃).1] at h₂
  simp only [hd.load hp hs h₃, h₁, bit, mem_ofPred_eq, h₂]

theorem Mask.Inc.single (hi : f.Inc p) (hw : f.wall center)
    (hu : ∀ i, f.uses i → i = 2) {c : Bool} (hd : d 2 = some c) :
    f.meets d ↔ c = p 2 := by
  have hf : f p ∧ ¬f (neg p) := hi.boundary.mp hw
  rw [hi.test]
  constructor
  · intro h
    refine (either_sign _ _).resolve_right fun hc ↦ hf.2 ((Mask.agrees ?_).mp h)
    intro i h'
    rw [hu i h', fill_some p hd, neg_apply, hc]
  intro he
  refine (Mask.agrees ?_).mpr hf.1
  intro i h'
  rwa [hu i h', fill_some p hd]

theorem Mask.Inc.jump (hi : f.Inc p) (hw : f.wall center)
    (hu : ∀ i, f.uses i → i = 2) (a : Pt) (t : ℝ) {q : Prop} (hq : q) :
    Jump (fun v ↦ bit (Set.ofPred f.meets) (dir (vertical a t) (vertical a v))) t q := by
  classical
  refine ⟨if false = p 2 then 1 else 0, if true = p 2 then 1 else 0, ?_, ?_⟩
  · cases h : p 2 <;> simp [hq]
  filter_upwards with v
  have hd (c : Bool) (h : side t v = some c) :
      dir (vertical a t) (vertical a v) 2 = some c := by
    simpa only [dir, vertical_height] using h
  constructor
  · intro h
    simp only [bit, mem_ofPred_eq, hi.single hw hu (hd false (side_neg.mpr h))]
  intro h
  simp only [bit, mem_ofPred_eq, hi.single hw hu (hd true (side_pos.mpr h))]

end TopologyByExample.FixedPointIndex.Cubical
