/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Times
public import TopologyByExample.Theorems.Banach.Selection.Cover.Cone

/-!
# Selections from local contractions on a C-space

Enlarge an initially empty compact field by recording all points
visited along the contractions on successive covers. Property C
supplies continuous times and locally constant choices where those
times act. At each point some contraction runs all the way to its
endpoint. From then on the iterate remains inside the increasing
compact fields, and eventually it is locally unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E]

/-- A sequence of continuous maps which is eventually unchanged
in a neighborhood of every point has a continuous eventual value. -/
theorem exists_continuous_of_locally_stable {f : ℕ → X → E}
    (hc : ∀ n, Continuous (f n))
    (hs : ∀ x, ∃ m, ∀ᶠ y in 𝓝 x, ∀ n ≥ m, f (n + 1) y = f n y) :
    ∃ g : X → E, Continuous g ∧ ∀ x, ∀ᶠ n in atTop, f n x = g x := by
  choose m hm using hs
  let g (x : X) := f (m x) x
  have stable (y : X) (k n : ℕ) (hy : ∀ i ≥ k, f (i + 1) y = f i y) (hn : k ≤ n) :
      f n y = f k y := by
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n h ih => exact (hy n h).trans ih
  have he (x : X) (n : ℕ) (h : m x ≤ n) : f n x = g x :=
    stable x _ _ (hm x).self_of_nhds h
  refine ⟨g, continuous_iff_continuousAt.mpr fun x ↦ ?_,
    fun x ↦ (eventually_ge_atTop _).mono (he x)⟩
  apply (hc (m x)).continuousAt.congr
  filter_upwards [hm x] with y hy
  exact (stable y _ _ hy (le_max_left (m x) (m y))).symm.trans (he y _ (le_max_right _ _))

private structure ConeLevel (G : X → Set E) where
  field : X → Set E
  upper : UpperHemicontinuous field
  compact : ∀ x, IsCompact (field x)
  sub : ∀ x, field x ⊆ G x

variable {G : X → Set E} [ParacompactSpace X] [T2Space X]

private theorem next_level (h : HasLocalSelectionCones G) (a : ConeLevel G) :
    ∃ b : ConeLevel G, (∀ x, a.field x ⊆ b.field x) ∧
      ∃ (U : X → Set X) (c : X → SelectionCone X E),
        (∀ i, IsOpen (U i)) ∧ (⋃ i, U i = univ) ∧
          ∀ i, ∀ x ∈ U i, (c i).trace a.field x ⊆ b.field x := by
  obtain ⟨L, hu, hk, hs, hsub, ht⟩ := h.enlarge a.upper a.compact a.sub
  exact ⟨⟨L, hu, hk, hs⟩, hsub, ht⟩

/-- On a paracompact Hausdorff space with property C, local contractions
of upper semicontinuous compact-valued subfields give a selection. -/
theorem HasLocalSelectionCones.exists_selection [Nonempty E] (h : HasLocalSelectionCones G)
    (hc : HasHaverPropertyC X) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ G x := by
  choose step hstep using next_level h
  let z : ConeLevel G :=
    ⟨fun _ ↦ ∅, UpperHemicontinuous.of_forall_isOpen
      (fun _ _ _ _ ↦ Eventually.of_forall fun _ ↦ empty_subset _),
      fun _ ↦ isCompact_empty, fun _ ↦ empty_subset _⟩
  let L : ℕ → ConeLevel G := Nat.rec z fun _ ↦ step
  choose U c ho hcov htr using fun n ↦ (hstep (L n)).2
  obtain ⟨b, a, hb, ht, hone, hfin, hloc⟩ := hc.exists_times id U ho hcov
  let f : ℕ → X → E := Nat.rec (fun _ ↦ Classical.arbitrary E)
    fun n g x ↦ (c n (a n x)).move x (g x) (b n x)
  have he (n x) : f (n + 1) x = (c n (a n x)).move x (f n x) (b n x) := rfl
  have hz (n x) (h : b n x = 0) : f (n + 1) x = f n x := by
    rw [he, h, SelectionCone.start]
  have hf (n) : Continuous (f n) := by
    induction n with
    | zero => exact continuous_const
    | succ n ih =>
      apply continuous_iff_continuousAt.mpr
      intro x
      rcases hloc n x with h | ⟨_, h⟩
      · exact ih.continuousAt.congr (h.mono fun y hy ↦ (hz n y hy).symm)
      · have hc := (c n (a n x)).continuous_move.comp
          (continuous_id.prodMk (ih.prodMk (hb n)))
        apply hc.continuousAt.congr
        filter_upwards [h] with y hy
        rw [he, hy]
        rfl
  obtain ⟨g, hg, heq⟩ := exists_continuous_of_locally_stable hf fun x ↦ by
    obtain ⟨m, hm⟩ := hfin x
    exact ⟨m, hm.mono fun y hy n hn ↦ hz n y (hy n hn)⟩
  refine ⟨g, hg, fun x ↦ ?_⟩
  obtain ⟨m, hm⟩ := hone x
  have hmem (n) (hn : m + 1 ≤ n) : f n x ∈ (L n).field x := by
    induction n, hn using Nat.le_induction with
    | base =>
      have hx : x ∈ U m (a m x) := ((hloc m x).resolve_left fun h0 ↦
        zero_ne_one ((h0.self_of_nhds).symm.trans hm)).1
      rw [he, hm, SelectionCone.finish]
      exact htr m _ _ hx ((c m (a m x)).apex_mem _ _)
    | succ n _ ih =>
      rcases hloc n x with h | ⟨hx, _⟩
      · rw [hz n x h.self_of_nhds]
        exact (hstep (L n)).1 x ih
      · exact htr n _ _ hx ((c n (a n x)).move_mem ih (ht n x))
  obtain ⟨n, hn, he'⟩ := ((eventually_ge_atTop (m + 1)).and (heq x)).exists
  exact he' ▸ (L n).sub x (hmem n hn)

end TopologyByExample.Banach
