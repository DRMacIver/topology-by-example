/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Rays
public import TopologyByExample.Spaces.PolygonCover.Edges.Edges

/-!
# Realising the edge relations

Reversal uses a single segment and interchange uses a square. The
whiskers for the projected edges cancel between consecutive edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Path.Homotopic.Quotient

namespace TopologyByExample.PolygonCover

/-- Based loops associated with edges. -/
def step (x : Corner) (i : V) : Loops base :=
  close (frame x) (ray x i) (frame (x + label i))

theorem step_frame (x : Corner) (i : V) (hi : i ∈ pivots) : step x i = 1 := by
  have h := (frame_sent x).trans (ray_pivot x i)
  have k : Inside pivots (run (piv x) i) :=
    (run_inside _ _).mono (Finset.singleton_subset_iff.mpr hi)
  have e : vertex (piv x + bit i) = vertex (piv (x + label i)) := by
    rw [piv_add, piv_bit i hi]
  have t := ((spoke_inside x).trans k).send (spoke_inside (x + label i)) pivot_clique rfl e h
  rw [step, close, t.image (frame_sent _), trans_symm]
  rfl

private theorem close_eq {a b c : Full} {x y z : Corner} {s : Finset V}
    {p : Arc a b} {q : Arc a c} {r : Arc (corner x) (corner y)} {t : Arc (corner x) (corner z)}
    (h : Sent project p r) (k : Sent project q t) (hp : Inside s p) (hq : Inside s q)
    (hs : Clique s) (e : b = c) (f : y = z) :
    close (frame x) r (frame y) = close (frame x) t (frame z) := by
  subst z
  rw [(hp.send hq hs rfl e h).image k]

private theorem second (x : Corner) (i j : V) :
    Sent project (run (piv x + bit i) j) (ray (x + label i) j) :=
  ray_sent _ _ (by rw [colour_add, colour_piv, colour_bit])

theorem step_reverse (x : Corner) (i : V) : step x i * step (x + label i) i = 1 := by
  have h := (ray_pivot x i).trans (second x i i)
  have k : Sent project (refl (vertex (piv x))) (refl (corner x)) := Sent.direct _ _
  have hr : Inside {i} (refl (vertex (piv x))) :=
    ⟨Path.refl _, rfl, fun _ ↦ changes_vertex fun _ _ ↦ rfl⟩
  have e : vertex (piv x + bit i + bit i) = vertex (piv x) := by
    rw [add_assoc, show bit i + bit i = 0 from funext fun _ ↦ add_same _, add_zero]
  rw [step, step, close_mul, close_eq h k ((run_inside _ _).trans (run_inside _ _)) hr
    (single_clique i) e (pair_cancel x _), close_refl]

theorem step_swap (x : Corner) (i j : V) (h : graph i j) :
    step x i * step (x + label i) j = step x j * step (x + label j) i := by
  have hi (u : Bits) := (run_inside u i).mono
    (Finset.singleton_subset_iff.mpr (show i ∈ ({i, j} : Finset V) by simp))
  have hj (u : Bits) := (run_inside u j).mono
    (Finset.singleton_subset_iff.mpr (show j ∈ ({i, j} : Finset V) by simp))
  rw [step, step, step, step, close_mul, close_mul]
  exact close_eq ((ray_pivot x i).trans (second x i j))
    ((ray_pivot x j).trans (second x j i)) ((hi _).trans (hj _)) ((hj _).trans (hi _))
    (pair_clique h) (congrArg vertex (add_right_comm _ _ _)) (add_right_comm _ _ _)

/-- The edge system on the fundamental group. -/
def edgeSystem : Edges (Loops base) :=
  ⟨step, step_frame, step_reverse, step_swap⟩

private theorem join_sent {a b c d : Full} {x y z : Space}
    {p : Arc a b} {q : Arc c d} {r : Arc x y} {t : Arc y z}
    (hp : Sent project p r) (hq : Sent project q t) (e : b = c) :
    ∃ l : Arc a d, Sent project l (r.trans t) := by
  subst c
  exact ⟨_, hp.trans hq⟩

theorem read_step (i : V) : read (step 0 i) = word i := by
  let g : group := ⟨flips (word i), flips_mem _ (colour_word i)⟩
  have h := (frame_sent 0).trans (ray_pivot 0 i)
  have k := ((frame_sent (0 + label i)).symm).pre (shift g) (project_shift g)
  have e : vertex (piv 0 + bit i) = shift g (vertex (piv (0 + label i))) := by
    change vertex _ = flips (word i) • vertex _
    rw [← vertex_add, word, zero_add, piv_zero, zero_add, add_assoc,
      show piv (label i) + piv (label i) = 0 from funext fun _ ↦ add_same _, add_zero]
  obtain ⟨p, hp⟩ := join_sent h k e
  exact read_vertex _ hp (colour_word i)

end TopologyByExample.PolygonCover
