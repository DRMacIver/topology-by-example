/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.MaskSupport

/-!
# Restriction and uniqueness of an oriented mask

At a nearby point fix all signs already specified in its direction.
The restricted predicate retains the same preferred signs. The
oriented wall determines its solid mask unless the wall is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

/-- Freeze the signs of d and vary only the remaining coordinates. -/
def slice (f : Mask) (d : Dir) : Mask := fun b ↦ f (fill d b)

theorem fill_refine (d e : Dir) (b : Bits) :
    fill (refineDir d e) b = fill d (fill e b) := by
  funext i
  simp only [fill, refineDir]
  cases d i <;> rfl

theorem Inc.slice (hf : f.Inc p) (d : Dir) : (f.slice d).Inc p := by
  intro b hb i
  unfold Mask.slice at hb ⊢
  cases hi : d i with
  | none =>
    have he : fill d (update b i (p i)) = update (fill d b) i (p i) := by
      funext j
      by_cases hj : j = i
      · subst j
        rw [fill_none _ hi, update_self, update_self]
      rw [update_of_ne hj, fill, fill, update_of_ne hj]
    rw [he]
    exact hf hb _
  | some t =>
    have he : fill d (update b i (p i)) = fill d b := by
      funext j
      by_cases hj : j = i
      · subst j
        rw [fill_some _ hi, fill_some _ hi]
      rw [fill, fill, update_of_ne hj]
    rwa [he]

theorem Inc.slice_meets (hf : f.Inc p) :
    (f.slice d).meets e ↔ f.meets (refineDir d e) := by
  rw [(hf.slice d).test, hf.test, fill_refine]
  rfl

theorem Inc.slice_wall (hf : f.Inc p) :
    (f.slice d).wall e ↔ f.wall (refineDir d e) :=
  and_congr hf.slice_meets hf.opp.slice_meets

theorem Inc.slice_active (hf : f.Inc p) (hi : (f.slice d).uses i) :
    f.uses i ∧ d i = none := by
  have he := active_wall.mpr hi
  have ht : (f.slice d).wall = fun e ↦ f.wall (refineDir d e) :=
    funext fun _ ↦ propext hf.slice_wall
  rw [ht] at he
  exact ⟨active_wall.mp he.restrict.1, he.restrict.2⟩

private theorem implication (hf : f.Inc p) (hg : g.Inc p)
    (h : f.wall = g.wall) (hw : g.wall center) (hb : f b) : g b := by
  by_contra hn
  let m : Mask := fun x ↦ f x ∧ ¬g x
  have hm : m.Inc p := by
    intro c hc i
    have ht := hf hc.1 i
    refine ⟨ht, fun he ↦ ?_⟩
    have hh : g.wall (quad i c) :=
      ⟨⟨_, quad_part.mpr (fun _ hj ↦ update_of_ne hj ..), he⟩,
        ⟨_, quad_part.mpr (fun _ _ ↦ rfl), hc.2⟩⟩
    rw [← h, hf.quad_test] at hh
    rcases either_sign (c i) (p i) with h' | h'
    · rw [← h', update_eq_self] at he
      exact hc.2 he
    have hx : update c i (neg p i) = c := by rw [neg_apply, ← h', update_eq_self]
    exact hh.2 (hx.symm ▸ hc.1)
  exact (hm.all (b := b) ⟨hb, hn⟩ (c := p) fun _ ↦ .inr rfl).2 (hg.boundary.mp hw).1

theorem Inc.unique (hf : f.Inc p) (hg : g.Inc p)
    (h : f.wall = g.wall) (hw : f.wall center) : f = g := by
  ext b
  exact ⟨implication hf hg h (h ▸ hw), implication hg hf h.symm hw⟩

end TopologyByExample.FixedPointIndex.Cubical.Mask
