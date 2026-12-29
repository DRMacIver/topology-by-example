/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Span
public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Fresh

/-!
# Adding generators for cuts, markers and countable families of boxes

At a marker stage choose a point on the vertical ray at each
coordinate with no sign request. At a feasible box stage replace
countably many coordinates of an ordinary extension. The exceptional
set for each sign requirement remains countable.

The construction adapts code written by Codex under the direction of
Deklan Webster in `TopologyByExample.Spaces.BiconnectedGroups.Example`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

/-- A request to handle a cut, insert a marker or meet a task. -/
abbrev Kind := Cut I Plane ⊕ ℝ ⊕ Task

/-- The new point takes the prescribed marker values on all unassigned coordinates. -/
def Marks (u : I → Row) (k : ℝ → ℕ) (r : ℝ) (a : Stage) (x : Row) :=
  ∀ i, wish i a = none → ∃ t ∈ entry ℝ (k r) i, x i = above u i t

/-- The extension conditions at one stage of the recursion. -/
structure Step (u : I → Row) (k : ℝ → ℕ) (T : Kind) (a : Stage)
    (H : GroupSpace) (x : Row) : Prop where
  fresh : ∀ i, Fresh parabola H i (x i)
  signs : ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours parabola (q • x + y) a r
  cut : ∀ C, T = Sum.inl C →
    (∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right) ∨ (x ∉ C.left ∧ x ∉ C.right)
  mark : ∀ r, T = Sum.inr (Sum.inl r) → Marks u k r a x
  task : ∀ b, T = Sum.inr (Sum.inr b) → Feasible b → Meets b x

variable {d : ℕ → Row} (h : Supply parabola d) (hd : DenseRange d)
  (u : I → Row) (k : ℝ → ℕ)

private theorem reference_cut (hd : DenseRange d) : Nonempty (Cut I Plane) := by
  by_contra hn
  have hp := preconnected_of_cuts (G := range d) hd (fun C ↦ (hn ⟨C⟩).elim)
  have : Nonempty I := mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  let i := Classical.arbitrary I
  have ht : ¬ (range d).Subsingleton := by
    intro hs
    have hf : Continuous (fun x : Row ↦ (x i).1) := continuous_fst.comp (continuous_apply i)
    obtain ⟨n,hn'⟩ := hd.exists_mem_open (isOpen_lt hf (continuous_const (y := (0 : ℝ))))
      ⟨fun _ ↦ (-1,0),by simp⟩
    obtain ⟨m,hm⟩ := hd.exists_mem_open (isOpen_lt (continuous_const (y := (0 : ℝ))) hf)
      ⟨fun _ ↦ (1,0),by simp⟩
    rw [hs (mem_range_self n) (mem_range_self m)] at hn'
    exact (show (d m i).1 < 0 from hn').not_ge (le_of_lt hm)
  exact aleph0_lt_continuum.not_ge ((continuum_le_of_connected plane_separates hp ht).trans
    (mk_range_le.trans_eq mk_nat))

include h hd

private theorem step_exists (T : Kind) (a : Stage) (H : GroupSpace) (hh : #H < 𝔠)
    (hs : ∀ n, d n ∈ H) : ∃ x, Step u k T a H x := by
  classical
  have aux := h.extend hd continuous_parabola parabola_sign H hh hs a
  rcases T with C | T
  · obtain ⟨x,hx,hg,hc⟩ := aux C
    exact ⟨x,hx,hg,fun _ he ↦ (Sum.inl.inj he) ▸ hc,(fun _ he ↦ nomatch he),
      fun _ he ↦ nomatch he⟩
  obtain ⟨x,hx,hg,-⟩ := aux (reference_cut hd).some
  rcases T with r | b
  · choose t ht hf using fun i ↦ single_fresh u H hh i (k r)
    let z (i : I) := if wish i a = none then above u i (t i) else x i
    refine ⟨z,?_,?_,(fun _ he ↦ nomatch he),?_,fun _ he ↦ nomatch he⟩
    · intro i
      unfold z
      split
      · exact hf i
      exact hx i
    · intro y hy q hq
      obtain ⟨s,E,he,he'⟩ := hg y hy q hq
      refine ⟨s,E,he,fun i hi c hc ↦ ?_⟩
      simpa [z,hc] using he' i hi c hc
    intro r' he i hi
    obtain rfl := Sum.inl.inj (Sum.inr.inj he)
    exact ⟨t i,ht i,by simp [z,hi]⟩
  by_cases hb : Feasible b
  · obtain ⟨v,hv,hm⟩ := hb H hh
    choose m hm' using hm
    let J : Set I := ⋃ n, ((b n (m n)).1 : Set I)
    have hj : J.Countable := countable_iUnion fun _ ↦ Finset.countable_toSet _
    let z := J.piecewise v x
    refine ⟨z,?_,?_,(fun _ he ↦ nomatch he),(fun _ he ↦ nomatch he),?_⟩
    · intro i
      by_cases hi : i ∈ J
      · simpa [z,hi] using hv i
      simpa [z,hi] using hx i
    · intro y hy q hq
      obtain ⟨s,E,he,he'⟩ := hg y hy q hq
      refine ⟨s,E ∪ J,he.union hj,fun i hi c hc ↦ ?_⟩
      rw [mem_union,not_or] at hi
      simpa [z,hi.2] using he' i hi.1 c hc
    intro b' he _ n
    obtain rfl := Sum.inr.inj (Sum.inr.inj he)
    refine ⟨m n,fun i hi ↦ ?_⟩
    have hij : i ∈ J := mem_iUnion.mpr ⟨n,hi⟩
    simpa [z,hij] using hm' n i hi
  refine ⟨x,hx,hg,(fun _ he ↦ nomatch he),(fun _ he ↦ nomatch he),?_⟩
  intro b' he
  obtain rfl := Sum.inr.inj (Sum.inr.inj he)
  exact fun h ↦ (hb h).elim

theorem stages (T : Stage → Kind) :
    ∃ p : Stage → Row, ∀ a, Step u k (T a) a (generated d p (Iio a)) (p a) := by
  let next (a : Stage) (old : ∀ b, b < a → Row) :=
    step_exists h hd u k (T a) a (prior d a old) (prior_small d a old)
      (fun n ↦ Submodule.subset_span (Or.inl (mem_range_self n)))
  let p : Stage → Row :=
    wellFounded_lt.fix (C := fun _ : Stage ↦ Row) fun a old ↦ (next a old).choose
  refine ⟨p,fun a ↦ ?_⟩
  have hh := (next a (fun b _ ↦ p b)).choose_spec
  have he : p a = (next a (fun b _ ↦ p b)).choose := by
    unfold p
    rw [WellFounded.fix_eq]
  rwa [← he,prior_generated] at hh

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
