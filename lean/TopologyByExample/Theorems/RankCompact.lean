/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankLabels
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Order.Interval.Finset.Nat

/-!
# Compact neighbourhoods for labellings of bounded rank

A fixed level is a finite union of continuous images of closed sets
of pairs of rank sequences. Each positive test bounds the level, so
nonempty families of positive tests give compact intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RankLabels

variable {G : Type} [Finite G]

/-- For any topology on the alphabet, the words of a fixed level are compact
in the product topology. -/
theorem compact_valid [TopologicalSpace (Option G)] (m : ℕ) :
    IsCompact {w : Word G | Valid w m} := by
  let D := Fin (m + 1)
  let : TopologicalSpace D := ⊥
  let : DiscreteTopology D := ⟨rfl⟩
  let P := (ℕ → D) × (ℕ → D)
  let S : Set P := {p | (∀ n, p.1 n ≤ p.2 n) ∧ ∀ n, p.2 n ≤ p.1 (n + 1)}
  have hl (n : ℕ) : Continuous (fun p : P ↦ p.1 n) :=
    (continuous_apply n).comp continuous_fst
  have hh (n : ℕ) : Continuous (fun p : P ↦ p.2 n) :=
    (continuous_apply n).comp continuous_snd
  have hs : IsClosed S := by
    simp only [S, ofPred_and, ofPred_forall]
    have hc := isClosed_discrete {q : D × D | q.1 ≤ q.2}
    exact (isClosed_iInter fun n ↦ hc.preimage ((hl n).prodMk (hh n))).inter
      (isClosed_iInter fun n ↦ hc.preimage ((hh n).prodMk (hl (n + 1))))
  let read (c : D → G) (q : D × D) : Option G :=
    if q.1 = q.2 then some (c q.1) else none
  let f (c : D → G) (p : P) : Word G :=
    fun n ↦ if n < m then none else read c (p.1 n, p.2 n)
  have hf (c : D → G) : Continuous (f c) := by
    refine continuous_pi fun n ↦ ?_
    by_cases h : n < m
    · simp only [f, ite_eq_left h]
      exact continuous_const
    · simp only [f, ite_eq_right h]
      exact (continuous_of_discreteTopology (f := read c)).comp ((hl n).prodMk (hh n))
  have he : {w : Word G | Valid w m} = ⋃ c, f c '' S := by
    ext w
    constructor
    · rintro ⟨hw, c, l, h, hl', hh', hw'⟩
      refine mem_iUnion.mpr ⟨c, (l, h), ⟨hl', hh'⟩, ?_⟩
      funext n
      by_cases hn : n < m
      · exact (ite_eq_left hn).trans (hw n hn).symm
      · exact (ite_eq_right hn).trans (hw' n (le_of_not_gt hn)).symm
    · intro hw
      obtain ⟨c, p, ⟨hl', hh'⟩, rfl⟩ := mem_iUnion.mp hw
      exact ⟨fun n hn ↦ ite_eq_left hn, c, p.1, p.2, hl', hh', fun n hn ↦ ite_eq_right hn.not_gt⟩
  rw [he]
  exact isCompact_iUnion fun c ↦ hs.isCompact.image (hf c)

private theorem compact_level_tests (m : ℕ) {S : Set (Set (Total G))}
    (hs : ∀ U ∈ S, ∃ n g, U = slice n g) :
    IsCompact ({x : Total G | Valid x.val m} ∩ ⋂₀ S) := by
  let : TopologicalSpace (Option G) := ⊥
  let : DiscreteTopology (Option G) := ⟨rfl⟩
  let P := {x : Word G | Valid x m}
  have : CompactSpace P := isCompact_iff_compactSpace.mp (compact_valid m)
  let f : P → Total G := fun x ↦ ⟨x.val, m, x.property⟩
  have hc (n : ℕ) : Continuous (fun y : P ↦ y.val n) :=
    (continuous_apply n).comp continuous_subtypeVal
  have hf : Continuous f := by
    refine (continuous_generateFrom_iff (b := {U | ∃ n g, U = slice n g})).mpr ?_
    rintro _ ⟨n, g, rfl⟩
    exact (isOpen_discrete {some g}).preimage (hc n)
  have hcl : IsClosed (f ⁻¹' ⋂₀ S) := by
    rw [preimage_sInter]
    apply isClosed_biInter
    intro U hU
    obtain ⟨n, g, rfl⟩ := hs U hU
    exact (isClosed_discrete {some g}).preimage (hc n)
  have hr : range f = {x : Total G | Valid x.val m} := by
    ext x
    exact ⟨fun ⟨y, hy⟩ ↦ hy ▸ y.property, fun hx ↦ ⟨⟨x.val, hx⟩, rfl⟩⟩
  simpa only [image_preimage_eq_inter_range, hr, inter_comm] using hcl.isCompact.image hf

/-- A prescribed entry bounds the levels of all words passing the tests. -/
theorem compact_tests {S : Set (Set (Total G))} (hne : S.Nonempty)
    (hs : ∀ U ∈ S, ∃ n g, U = slice n g) : IsCompact (⋂₀ S) := by
  obtain ⟨U, hU⟩ := hne
  obtain ⟨n, g, rfl⟩ := hs U hU
  have h : ⋂₀ S = ⋃ m ∈ Iic n, {x : Total G | Valid x.val m} ∩ ⋂₀ S := by
    ext x
    constructor
    · intro hx
      obtain ⟨m, hm⟩ := x.property
      have he : x.val n = some g := hx _ hU
      have hmn : m ≤ n := le_of_not_gt fun hn ↦
        Option.some_ne_none g (he.symm.trans (hm.1 n hn))
      exact mem_iUnion₂.mpr ⟨m, hmn, hm, hx⟩
    · intro hx
      obtain ⟨_, _, _, h⟩ := mem_iUnion₂.mp hx
      exact h
  rw [h]
  exact (finite_Iic n).isCompact_biUnion fun m _ ↦ compact_level_tests m hs

/-- Each chart mentioning at least one entry is compact. -/
theorem compact_chart {T : Finset ℕ} (a : ℕ → G) (hne : T.Nonempty) :
    IsCompact (chart T a) := by
  let f (n : ℕ) := slice n (a n)
  have h : chart T a = ⋂₀ (f '' (T : Set ℕ)) := by
    ext x
    rw [sInter_image, mem_iInter₂]
    rfl
  rw [h]
  refine compact_tests (hne.to_set.image f) ?_
  rintro _ ⟨n, _, rfl⟩
  exact ⟨n, a n, rfl⟩

/-- Finite intersections of positive tests give a basis of compact neighbourhoods. -/
theorem total_locallyCompact : LocallyCompactSpace (Total G) where
  local_compact_nhds := by
    intro x U hU
    obtain ⟨m, g, hg⟩ := tail x
    have ht : (inferInstance : TopologicalSpace (Total G)) =
        generateFrom {V | ∃ n g, V = slice n g} := rfl
    have hb := isTopologicalBasis_of_subbasis ht
    obtain ⟨V, hV, hxV, hsub⟩ := hb.mem_nhds_iff.mp hU
    refine ⟨slice m g ∩ V, inter_mem ((open_slice m g).mem_nhds (hg m le_rfl))
      ((hb.isOpen hV).mem_nhds hxV), inter_subset_right.trans hsub, ?_⟩
    obtain ⟨S, ⟨_, hs⟩, rfl⟩ := hV
    rw [← sInter_insert]
    refine compact_tests (insert_nonempty ..) ?_
    rintro _ (rfl | h)
    · exact ⟨m, g, rfl⟩
    · exact hs h

end TopologyByExample.RankLabels
