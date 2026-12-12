/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SpikeTarget

/-!
# Marked graphs in a Polish hedgehog

A family of nonnegative coordinates with at most one positive coordinate lifts
to the hedgehog. At the marked points the lift can be prescribed to take the
unit endpoint of the corresponding axis. The graph over any subset of the
marked points is closed in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Conj5Spikes

variable {X ι : Type*} {e : ι → X}

/-- Nonnegative coordinates supported on at most one axis give a hedgehog-valued
lift, with prescribed unit endpoints on an injectively marked set. -/
theorem exists_lift [Nonempty ι] (he : Function.Injective e) (f : ι → X → ℝ)
    (hn : ∀ i x, 0 ≤ f i x) (hs : ∀ i j x, 0 < f i x → 0 < f j x → i = j) :
    ∃ g : X → J ι, (∀ i, g (e i) = axis i 1) ∧
      (∀ x ∉ range e, ∀ i, coord i (g x) = f i x) ∧
      (∀ x, ∃ i a, 0 ≤ a ∧ g x = axis i a) := by
  classical
  let b : ι := Classical.choice ‹Nonempty ι›
  let g (x : X) : J ι :=
    if hm : x ∈ range e then axis hm.choose 1
    else if hp : ∃ i, 0 < f i x then axis hp.choose (f hp.choose x)
    else axis b 0
  have hmarked {x : X} (hm : x ∈ range e) : g x = axis hm.choose 1 := by
    simp only [g, dite_eq_left hm]
  have hpositive {x : X} (hm : x ∉ range e) (hp : ∃ i, 0 < f i x) :
      g x = axis hp.choose (f hp.choose x) := by simp only [g, dite_eq_right hm, dite_eq_left hp]
  have hzero {x : X} (hm : x ∉ range e) (hp : ¬∃ i, 0 < f i x) :
      g x = axis b 0 := by simp only [g, dite_eq_right hm, dite_eq_right hp]
  refine ⟨g, ?_, ?_, ?_⟩
  · intro i
    have hm : e i ∈ range e := mem_range_self i
    exact (hmarked hm).trans (congrArg (fun j ↦ axis j 1) (he hm.choose_spec))
  · intro x hm i
    by_cases hp : ∃ k, 0 < f k x
    · rw [hpositive hm hp, coord_axis i hp.choose _ (hn _ x)]
      by_cases hi : i = hp.choose
      · simp [hi]
      · have hz : f i x = 0 :=
          le_antisymm (le_of_not_gt fun h ↦ hi (hs _ _ x h hp.choose_spec)) (hn i x)
        simp [hi, hz]
    · have hz : f i x = 0 := le_antisymm (le_of_not_gt fun h ↦ hp ⟨i, h⟩) (hn i x)
      rw [hzero hm hp, coord_axis i b 0 le_rfl, hz]
      simp
  · intro x
    by_cases hm : x ∈ range e
    · exact ⟨hm.choose, 1, zero_le_one, hmarked hm⟩
    by_cases hp : ∃ i, 0 < f i x
    · exact ⟨hp.choose, _, hn _ x, hpositive hm hp⟩
    · exact ⟨b, 0, le_rfl, hzero hm hp⟩

/-- The graph over any subset of the marked points is closed. -/
theorem closed_marked [TopologicalSpace X] [T1Space X] {g : X → J ι}
    (hg : ∀ i, g (e i) = axis i 1) (S : Set ι) :
    IsClosed ((fun i ↦ (e i, g (e i))) '' S) := by
  classical
  let C (i : ι) : Set (X × J ι) :=
    {p | coord i p.2 ≤ 0} ∪ {p | p.1 = e i}
  have heq : (fun i ↦ (e i, g (e i))) '' S =
      Prod.snd ⁻¹' ((fun i ↦ axis i 1) '' S) ∩ ⋂ i, C i := by
    ext z
    constructor
    · rintro ⟨i, hi, rfl⟩
      refine ⟨⟨i, hi, (hg i).symm⟩, mem_iInter.mpr fun j ↦ ?_⟩
      by_cases hji : j = i
      · exact Or.inr (congrArg e hji.symm)
      · exact Or.inl (by change coord j (g (e i)) ≤ 0; simp [hg, coord_axis, hji])
    · rintro ⟨⟨i, hi, hiz⟩, hC⟩
      have hcoord : coord i z.2 = 1 := by rw [← hiz, coord_axis _ _ _ zero_le_one]; simp
      have hx : z.1 = e i := (mem_iInter.mp hC i).resolve_left fun hn ↦ by
        change coord i z.2 ≤ 0 at hn
        exact (not_le_of_gt zero_lt_one) (hcoord ▸ hn)
      exact ⟨i, hi, Prod.ext hx.symm ((hg i).trans hiz)⟩
  rw [heq]
  exact ((isClosed_axes S).preimage continuous_snd).inter
    (isClosed_iInter fun i ↦ (isClosed_le ((continuous_coord i).comp continuous_snd)
      continuous_const).union (isClosed_singleton.preimage continuous_fst))

/-- Coordinatewise limits away from the marked points give a Polish graph. -/
theorem polish_graph [TopologicalSpace X] [PolishSpace X] [Countable ι] {g : X → J ι}
    (hg : ∀ i, g (e i) = axis i 1)
    (u : ι → ℕ → X → ℝ) (hu : ∀ i n, Continuous (u i n))
    (ht : ∀ x ∉ range e, ∀ i, Tendsto (fun n ↦ u i n x) atTop (𝓝 (coord i (g x)))) :
    PolishSpace (Function.graph g) := by
  have heq : {z : X × J ι | z.1 ∈ range e ∧ g z.1 = z.2} =
      (fun i ↦ (e i, g (e i))) '' univ := by
    ext z
    constructor
    · rintro ⟨⟨i, hi⟩, hz⟩
      exact ⟨i, mem_univ _, Prod.ext hi ((congrArg g hi).trans hz)⟩
    · rintro ⟨i, _, rfl⟩
      exact ⟨mem_range_self i, rfl⟩
  exact polishSpace_graph_of_tendsto_coordinates (countable_range e)
    (heq.symm ▸ closed_marked hg univ) continuous_coord (fun _ _ ↦ coord_ext) hu ht

end TopologyByExample.Conj5Spikes
