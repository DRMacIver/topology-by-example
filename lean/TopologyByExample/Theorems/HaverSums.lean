/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HaverSelections
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Countable unions of metric subspaces with property C

Each subspace can use a separate subsequence of covers. Disjoint open
families in a subspace extend to disjoint open families refining the
original ambient cover. This applies to countable unions of
ultraparacompact subspaces, in particular to second countable
countable-dimensional metric spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Metric TopologicalSpace

namespace TopologyByExample.HasPropertyC

/-- A space with disjoint open refinements has property C. -/
theorem of_ultraparacompact {X : Type*} [TopologicalSpace X] [h : UltraparacompactSpace X] :
    HasPropertyC X := by
  intro U hu
  choose V hv hd using fun n ↦ h.refineCover (U n) (hu n).1 (hu n).2
  refine ⟨fun n ↦ V n 0, fun n ↦ ⟨fun v hm ↦ ⟨(hv n 0).isOpen v hm,
    (hv n 0).refines v hm⟩, ?_⟩, ?_⟩
  · intro v hv w hw hne
    exact disjoint_left.mpr fun x hx hy ↦ hne (hd n x ⟨hv, hx⟩ ⟨hw, hy⟩)
  exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr
    ⟨0, (hv 0 0).cover.symm.subset (mem_univ x)⟩

variable {X : Type*} [MetricSpace X]

private theorem extend {S : Set X} {W : Set (Set S)} {U : Set (Set X)}
    (hu : ∀ u ∈ U, IsOpen u) (hw : ∀ w ∈ W, IsOpen w ∧
      ∃ u ∈ U, w ⊆ (Subtype.val : S → X) ⁻¹' u) (hd : W.PairwiseDisjoint id) :
    ∃ V : Set (Set X), ((∀ v ∈ V, IsOpen v ∧ ∃ u ∈ U, v ⊆ u) ∧ V.PairwiseDisjoint id) ∧
      ∀ x : S, x ∈ ⋃₀ W → x.val ∈ ⋃₀ V := by
  choose u hm hs using fun w : W ↦ (hw w w.property).2
  let V (w : W) := {x : X | ∃ y ∈ w.val, ∃ r : ℝ, 0 < r ∧ ball y.val (r + r) ⊆ u w ∧
    ball y (r + r) ⊆ w.val ∧ x ∈ ball y.val r}
  refine ⟨range V, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨w, rfl⟩
    refine ⟨isOpen_iff_forall_mem_open.mpr ?_, u w, hm w, ?_⟩
    · rintro x ⟨y, hy, r, hr, ha, hb, hx⟩
      exact ⟨_, fun z hz ↦ ⟨y, hy, r, hr, ha, hb, hz⟩, isOpen_ball, hx⟩
    rintro x ⟨y, -, r, hr, ha, -, hx⟩
    exact ha (ball_subset_ball (le_add_of_nonneg_right hr.le) hx)
  · rintro _ ⟨v, rfl⟩ _ ⟨w, rfl⟩ hne
    refine disjoint_left.mpr ?_
    rintro x ⟨y, hy, r, -, -, hr, hxy⟩ ⟨z, hz, s, -, -, hs, hxz⟩
    have hne' : v.val ≠ w.val := fun e ↦ hne (congrArg V (Subtype.ext e))
    have hd' := disjoint_left.mp (hd v.property w.property hne')
    have hdist : dist y z < r + s := (dist_triangle_left _ _ x).trans_lt
      (add_lt_add (mem_ball.mp hxy) (mem_ball.mp hxz))
    rcases le_total r s with h | h
    · exact hd' hy (hs (mem_ball.mpr (hdist.trans_le (add_le_add_left h s))))
    exact hd' (hr (mem_ball.mpr (by
      rw [dist_comm]
      exact hdist.trans_le (add_le_add_right h r)))) hz
  intro x hx
  obtain ⟨w, hw', hxw⟩ := mem_sUnion.mp hx
  let i : W := ⟨w, hw'⟩
  obtain ⟨r, hr, ha⟩ := Metric.mem_nhds_iff.mp ((hu _ (hm i)).mem_nhds (hs i hxw))
  obtain ⟨s, hs', hb⟩ := Metric.mem_nhds_iff.mp ((hw _ hw').1.mem_nhds hxw)
  have ht := half_pos (lt_min hr hs')
  refine mem_sUnion.mpr ⟨V i, mem_range_self i, x, hxw, _, ht, ?_, ?_, mem_ball_self ht⟩
  · rw [add_halves]
    exact (ball_subset_ball (min_le_left _ _)).trans ha
  rw [add_halves]
  exact (ball_subset_ball (min_le_right _ _)).trans hb

/-- A metric space covered by countably many subspaces with property C
has property C. The subspaces need not be closed. -/
theorem of_countable_cover (S : ℕ → Set X) (hc : ⋃ m, S m = univ)
    (hs : ∀ m, HasPropertyC (S m)) : HasPropertyC X := by
  intro U hu
  let A (m n : ℕ) := Set.preimage (Subtype.val : S m → X) '' U (Nat.pair m n)
  have ha (m n) : (∀ u ∈ A m n, IsOpen u) ∧ ⋃₀ A m n = univ := by
    refine ⟨?_, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact ((hu _).1 _ hv).preimage continuous_subtypeVal
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp
      ((hu (Nat.pair m n)).2.symm.subset (mem_univ x.val))
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv, hx⟩
  choose W hw hcov using fun m ↦ hs m (A m) (ha m)
  have hrow (m n) (w) (hm : w ∈ W m n) : IsOpen w ∧
      ∃ u ∈ U (Nat.pair m n), w ⊆ (Subtype.val : S m → X) ⁻¹' u := by
    obtain ⟨ho, _, ⟨u, hv, rfl⟩, hsub⟩ := (hw m n).1 _ hm
    exact ⟨ho, u, hv, hsub⟩
  choose V hv he using fun m n ↦ extend (hu _).1 (hrow m n) (hw m n).2
  refine ⟨fun n ↦ V n.unpair.1 n.unpair.2, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hv n.unpair.1 n.unpair.2
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ x))
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hcov m).symm.subset (mem_univ ⟨x, hm⟩))
  exact mem_iUnion.mpr ⟨Nat.pair m n, by
    simpa only [Nat.unpair_pair] using he m n ⟨x, hm⟩ hn⟩

/-- Second countable countable-dimensional metric spaces have property C. -/
theorem of_countableDimensional [SecondCountableTopology X] [CountableDimensionalSpace X] :
    HasPropertyC X := by
  obtain ⟨S, hs, hz⟩ := CountableDimensionalSpace.out (X := X)
  refine of_countable_cover S hs fun m ↦ ?_
  let _ := hz m
  let _ : UltraparacompactSpace (S m) := ultra_of_zero_lindelof
  exact of_ultraparacompact

/-- In particular every second countable finite-dimensional metric space
has property C. -/
theorem of_finiteDimensional [SecondCountableTopology X] [FiniteDimensionalSpace X] :
    HasPropertyC X := by
  let _ : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact of_countableDimensional

end TopologyByExample.HasPropertyC
