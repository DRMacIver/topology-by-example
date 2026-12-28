/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Priority
public import TopologyByExample.Theorems.Approachability.Witnesses

/-!
# Least witnesses for finite blocks of variables

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T : Type} [LinearOrder T] {M : Frame T} {q : Query} {k n : ℕ}
    {u v w z : List T} {H : Set T}

/-- Insert w into the parameter list after the first k positions. -/
def splice {Y : Type} (k : ℕ) (v w : List Y) : List Y := v.take k ++ w ++ v.drop k

@[simp] theorem splice_append {Y : Type} (u v w : List Y) :
    splice u.length (u ++ v) w = u ++ w ++ v := by simp [splice]

omit [LinearOrder T] in
theorem inside_splice (hv : Inside H v) (hw : Inside H w) : Inside H (splice k v w) :=
  inside_append.mpr ⟨inside_append.mpr ⟨fun _ hx ↦ hv _ (List.mem_of_mem_take hx), hw⟩,
    fun _ hx ↦ hv _ (List.mem_of_mem_drop hx)⟩

/-- The first witness of its length. -/
structure First (M : Frame T) (q : Query) (k : ℕ) (v w : List T) : Prop where
  inside : Inside M.carrier w
  holds : q.eval M (splice k v w)
  least : ¬∃ z : List T, z.length = w.length ∧ Inside M.carrier z ∧
    priority z < priority w ∧ q.eval M (splice k v z)

theorem First.unique (h : First M q k v w) (h' : First M q k v z)
    (he : w.length = z.length) : w = z :=
  priority_inj (le_antisymm
    (le_of_not_gt fun hl ↦ h.least ⟨z, he.symm, h'.inside, hl, h'.holds⟩)
    (le_of_not_gt fun hl ↦ h'.least ⟨w, he, h.inside, hl, h.holds⟩))

theorem first_exists [WellFoundedLT T] (hw : Inside M.carrier w)
    (hp : q.eval M (splice k v w)) : ∃ z, z.length = w.length ∧ First M q k v z := by
  let s := {z : List T | z.length = w.length ∧ Inside M.carrier z ∧ q.eval M (splice k v z)}
  have hn : s.Nonempty := ⟨w, rfl, hw, hp⟩
  let wf : WellFounded (fun x y : List T ↦ priority x < priority y) :=
    InvImage.wf priority wellFounded_lt
  obtain ⟨he, hi, hh⟩ := wf.min_mem s hn
  refine ⟨_, he, hi, hh, ?_⟩
  rintro ⟨z, hz, ht, hl, hh⟩
  exact wf.not_lt_min s (show z ∈ s from ⟨hz.trans he, ht, hh⟩) hl

/-- The list of tests specifies which choices must belong to a hull. -/
def ClosedFor (M : Frame T) (D : ℕ → Query) (H : Set T) : Prop :=
  ∀ j k v w, Inside H v → First M (D j) k v w → Inside H w

variable {D : ℕ → Query}

theorem ClosedFor.witnesses [WellFoundedLT T] (h : ClosedFor M D H)
    (hd : ∀ i, Query.relation i ∈ range D) : Witnesses M H := by
  intro i u w v hu hw hv hp
  obtain ⟨j, hj⟩ := hd i
  have hq : (D j).eval M (splice u.length (u ++ v) w) := by
    rw [hj, splice_append]; exact hp
  obtain ⟨z, hz, h'⟩ := first_exists hw hq
  refine ⟨z, hz, h j _ _ _ (inside_append.mpr ⟨hu, hv⟩) h', ?_⟩
  simpa only [hj, splice_append, Query.eval] using h'.holds

end TopologyByExample.Approachability
