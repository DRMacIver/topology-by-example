/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Parabola
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.BiconnectedGroups.DiscreteMark
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Uncountable tightness from a family of generators

Each marker is close to zero on a designated finite set of coordinates and lies
above the parabola elsewhere, subject to the sign requests for its stage.
Repeated choices let the markers approach zero on any finite set. A single
coordinate keeps every member of a given countable subfamily above the parabola.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal Filter Metric

namespace TopologyByExample.BiconnectedGroups

open Classical in
/-- Each marker is near zero on the indicated finite set and otherwise lies
above the parabola, except where a sign request takes priority. -/
def tightOpen (a : Finset Coordinate × ℕ × ℝ) (i : Coordinate) : Set (ℝ × ℝ) :=
  if i ∈ a.1 then ball 0 (1 / ((a.2.1 : ℝ) + 1)) else {x | 0 < parabola x}

/-- Marker conditions specify open sets. -/
theorem tightOpen_open (a : Finset Coordinate × ℕ × ℝ) (i : Coordinate) :
    IsOpen (tightOpen a i) := by
  unfold tightOpen
  split
  · exact isOpen_ball
  exact isOpen_lt continuous_const continuous_parabola

/-- Each of the two marker conditions can be satisfied. -/
theorem tightOpen_nonempty (a : Finset Coordinate × ℕ × ℝ) (i : Coordinate) :
    (tightOpen a i).Nonempty := by
  unfold tightOpen
  split
  · exact ⟨0, mem_ball_self (by positivity)⟩
  exact parabola_sign true

variable (G : Space (ℝ × ℝ)) (s : (Finset Coordinate × ℕ × ℝ) ↪ Stage)
    (p : (Finset Coordinate × ℕ × ℝ) → G)
    (h : ∀ a i, wish i (s a) = none → (p a).val i ∈ tightOpen a i)

private theorem free_repetition (F : Finset Coordinate) (n : ℕ) :
    ∃ r : ℝ, ∀ i ∈ F, wish i (s (F, n, r)) = none := by
  let requested (i : Coordinate) : Set Stage := {b | wish i b ≠ none}
  have hc : (⋃ i ∈ F, requested i).Countable :=
    F.finite_toSet.countable.biUnion fun i _ ↦ (finite_wish i).countable
  let f (r : ℝ) := s (F, n, r)
  have hf : Injective f := fun _ _ he ↦ congrArg (fun a ↦ a.2.2) (s.injective he)
  obtain ⟨r, -, hr⟩ := not_subset.mp (show ¬ (univ : Set ℝ) ⊆ f ⁻¹' (⋃ i ∈ F, requested i)
    from fun h' ↦ not_countable_univ ((hc.preimage hf).mono h'))
  refine ⟨r, fun i hi ↦ ?_⟩
  have hn : s (F, n, r) ∉ requested i := fun hm ↦ hr (mem_iUnion₂.mpr ⟨i, hi, hm⟩)
  exact not_not.mp hn

include h in
private theorem zero_mem_closure_markers : (0 : G) ∈ closure (range p) := by
  apply closure_subtype.mpr
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp ho 0 hu
  have he (i : F) : ∀ᶠ n : ℕ in atTop, ball (0 : ℝ × ℝ) (1 / ((n : ℝ) + 1)) ⊆ V i := by
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp (hV i i.property).1 0 (hV i i.property).2
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds hε)] with n hn
    exact (ball_subset_ball (le_of_lt hn)).trans hb
  obtain ⟨n, hn⟩ := (eventually_all.mpr he).exists
  obtain ⟨r, hr⟩ := free_repetition s F n
  refine ⟨(p (F, n, r)).val, hsub ?_, _, mem_range_self _, rfl⟩
  intro i hi
  apply hn ⟨i, hi⟩
  have hm := h (F, n, r) i (hr i hi)
  simpa [tightOpen, show i ∈ F from hi] using hm

include h in
/-- No countable subfamily of the markers can witness their accumulation at zero. -/
theorem marker_not_countablyTight : ¬ CountablyTightSpace G := by
  intro ht
  obtain ⟨C, hC, hc, hz⟩ := ht.out (range p) 0 (zero_mem_closure_markers G s p h)
  have : Countable C := hc.to_subtype
  choose a ha using fun z : C ↦ hC z.property
  have : Uncountable Stage := by
    rw [← aleph0_lt_mk_iff, BernsteinRecursion.cardinal_index]
    exact aleph0_lt_continuum
  obtain ⟨b, -, hb⟩ := not_subset.mp (show ¬ (univ : Set Stage) ⊆ range (s ∘ a)
    from fun h' ↦ not_countable_univ ((countable_range _).mono h'))
  let req : Request := (b, 0, false)
  let idx (r : ℝ) : Coordinate := (∅, req, req, req, req, r)
  have hi : Injective idx := fun _ _ he ↦ congrArg (fun i : Coordinate ↦ i.2.2.2.2.2) he
  let F : Set Coordinate := ⋃ z : C, ((a z).1 : Set Coordinate)
  have hF : F.Countable := countable_iUnion fun z ↦ (a z).1.finite_toSet.countable
  obtain ⟨r, -, hr⟩ := not_subset.mp (show ¬ (univ : Set ℝ) ⊆ idx ⁻¹' F from
    fun h' ↦ not_countable_univ ((hF.preimage hi).mono h'))
  let f (x : G) := parabola (x.val (idx r))
  have hf : Continuous f :=
    continuous_parabola.comp ((continuous_apply (idx r)).comp continuous_subtypeVal)
  have hzero : f 0 < 0 := by norm_num [f, parabola]
  obtain ⟨x, hx, hxC⟩ := mem_closure_iff.mp hz _ (isOpen_lt hf continuous_const) hzero
  let z : C := ⟨x, hxC⟩
  have hn : s (a z) ≠ b := fun he ↦ hb ⟨z, he⟩
  have hn' : idx r ∉ (a z).1 := fun hm ↦ hr (mem_iUnion.mpr ⟨z, hm⟩)
  have hw : wish (idx r) (s (a z)) = none := by simp [wish, idx, req, hn]
  have hm := h (a z) (idx r) hw
  rw [tightOpen, ite_eq_right hn', ha z] at hm
  exact (show f x < 0 from hx).not_ge (le_of_lt hm)

end TopologyByExample.BiconnectedGroups
