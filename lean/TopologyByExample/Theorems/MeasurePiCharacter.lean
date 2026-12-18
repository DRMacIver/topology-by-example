/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces

/-!
# Local π-bases in the Stone space of the measure algebra

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology MeasureTheory
open scoped ENNReal NNReal

namespace TopologyByExample.MeasureAlgebraStoneSpace

/-- Every nonempty open set contains a nonempty clopen set missing any given
countable set of ultrafilters. Cover the latter with dyadic intervals whose
total length is less than the measure of a basic open set. -/
theorem exists_clopen_avoiding {D U : Set Space} (hD : D.Countable) (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ V ⊆ U, IsClopen V ∧ V.Nonempty ∧ Disjoint V D := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨_, ⟨a, rfl⟩, ha, hsub⟩ := isTopologicalBasis_clopen.isOpen_iff.1 hU x hx
  have ha0 : μ (MeasureAlg.rep a) ≠ 0 := by
    intro hz
    have he := (MeasureAlg.val_eq_zero_iff a).1 (by rw [MeasureAlg.val, hz]; simp)
    rw [he, clopen_bot] at ha
    exact ha
  let : Countable D := hD.to_subtype
  obtain ⟨δ, hδ, hsum⟩ := ENNReal.exists_pos_sum_of_countable ha0 D
  have tiny (p : D) : ∃ S : Set ℝ, ∃ hs : MeasurableSet S,
      p.val ∈ clopen (MeasureAlg.mk S hs) ∧ μ S ≤ (δ p : ℝ≥0∞) := by
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (NNReal.coe_pos.mpr (hδ p))
      (by norm_num : (1 / 2 : ℝ) < 1)
    obtain ⟨c, d, _, _, _, hlen, hp⟩ := exists_dyadic_interval_mem p.val k
    refine ⟨Icc c d, measurableSet_Icc, hp, ?_⟩
    have hle : μ (Icc c d) ≤ volume (Icc c d) := Measure.restrict_le_self _
    rw [Real.volume_Icc, hlen] at hle
    exact hle.trans (by simpa using ENNReal.ofReal_le_ofReal hk.le)
  choose S hS hmem hsmall using tiny
  let E := ⋃ p, S p
  have hE : MeasurableSet E := MeasurableSet.iUnion hS
  have hlt : μ E < μ (MeasureAlg.rep a) :=
    ((measure_iUnion_le S).trans (tsum_le_tsum hsmall)).trans_lt hsum
  let b := MeasureAlg.mk E hE
  have hb (p : D) : p.val ∈ clopen b := by
    refine clopen_mono (a := MeasureAlg.mk (S p) (hS p)) ?_ (hmem p)
    rw [MeasureAlg.le_iff_measure_diff_eq_zero, sdiff_eq_empty.2 (subset_iUnion S p), measure_empty]
  have hne' : MeasureAlg.inf a (MeasureAlg.compl b) ≠ MeasureAlg.bot := by
    rw [ne_eq, ← MeasureAlg.le_iff_inf_compl_eq_bot]
    intro h
    have hle : μ (MeasureAlg.rep a) ≤ μ (MeasureAlg.rep b) := by
      have hu : MeasureAlg.rep a ⊆ MeasureAlg.rep b ∪ (MeasureAlg.rep a \ MeasureAlg.rep b) := by
        grind
      exact ((measure_mono hu).trans (measure_union_le _ _)).trans (by rw [h, add_zero])
    rw [measure_congr (MeasureAlg.rep_mk_ae E hE)] at hle
    exact hlt.not_ge hle
  obtain ⟨y, hy⟩ := exists_mem_clopen hne'
  rw [clopen_inf, clopen_compl] at hy
  exact ⟨clopen a ∩ (clopen b)ᶜ, inter_subset_left.trans hsub,
    (isClopen_clopen a).inter (isClopen_clopen b).compl, ⟨y, hy⟩,
    disjoint_left.2 fun z hz hzd ↦ hz.2 (hb ⟨z, hzd⟩)⟩

/-- No singleton in the Stone space of the measure algebra is open. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨x, hx⟩
  obtain ⟨_, hsub, _, ⟨y, hy⟩, hd⟩ :=
    exists_clopen_avoiding (countable_singleton x) hx (singleton_nonempty _)
  exact disjoint_left.1 hd hy (hsub hy)

end TopologyByExample.MeasureAlgebraStoneSpace

namespace TopologyByExample

/-- In an extremally disconnected space a countable local π-base is impossible
if each nonempty open set contains a nonempty clopen avoiding any countable set.
Protect one point of each π-basic set while choosing disjoint clopens in two colours. -/
theorem not_isLocalPiBase_of_clopen_avoidance {X : Type} [TopologicalSpace X]
    [ExtremallyDisconnected X] (avoid : ∀ {D U : Set X}, D.Countable → IsOpen U →
      U.Nonempty → ∃ V ⊆ U, IsClopen V ∧ V.Nonempty ∧ Disjoint V D)
    (x : X) {B : Set (Set X)} (hc : B.Countable) : ¬ Sapirovskii.IsLocalPiBase x B := by
  classical
  rintro ⟨hb, href⟩
  obtain ⟨u, hu, _⟩ := href univ isOpen_univ (mem_univ _)
  have : Nonempty B := ⟨⟨u, hu⟩⟩
  have : Countable B := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  choose p hp using fun n ↦ (hb _ (e n).property).2
  let S := {A : Set X // IsClopen A ∧ Disjoint A (range p)}
  have step (A : S) (n : ℕ) : ∃ V ⊆ (e (n / 2)).val ∩ A.valᶜ, IsClopen V ∧
      V.Nonempty ∧ Disjoint V (range p) := by
    refine avoid (countable_range p) ((hb _ (e (n / 2)).property).1.inter
      A.property.1.compl.isOpen) ⟨p (n / 2), hp _, ?_⟩
    exact fun h ↦ disjoint_left.1 A.property.2 h (mem_range_self _)
  choose V hsub hcl hne hd using step
  let F : ℕ → S := Nat.rec ⟨∅, isClopen_empty, (disjoint_empty _).symm⟩ fun n A ↦
    ⟨A.val ∪ V A n, A.property.1.union (hcl A n), disjoint_union_left.2 ⟨A.property.2, hd A n⟩⟩
  let W := fun n ↦ V (F n) n
  have hm : Monotone fun n ↦ (F n).val := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hdlt {i j : ℕ} (hij : i < j) : Disjoint (W i) (W j) := by
    have hi : W i ⊆ (F (i + 1)).val := subset_union_right
    exact disjoint_left.2 fun y hy hz ↦ (hsub (F j) j hz).2 (hm hij (hi hy))
  let U := fun k : ℕ ↦ ⋃ n : ℕ, W (2 * n + k)
  have ho (k : ℕ) : IsOpen (U k) := isOpen_iUnion fun n ↦ (hcl _ _).isOpen
  have hclos (k : ℕ) (hk : k ≤ 1) : x ∈ closure (U k) := by
    rw [mem_closure_iff]
    intro T hT hx
    obtain ⟨b, hb', hbt⟩ := href T hT hx
    obtain ⟨n, hn⟩ := he ⟨b, hb'⟩
    obtain ⟨z, hz⟩ := hne (F (2 * n + k)) (2 * n + k)
    refine ⟨z, hbt ?_, mem_iUnion.2 ⟨n, hz⟩⟩
    have h := (hsub (F (2 * n + k)) (2 * n + k) hz).1
    rwa [show (2 * n + k) / 2 = n by omega, hn] at h
  have hdis : Disjoint (U 0) (U 1) := by
    refine disjoint_iUnion_left.2 fun i ↦ disjoint_iUnion_right.2 fun j ↦ ?_
    by_cases h : i ≤ j
    · exact hdlt (i := 2 * i + 0) (j := 2 * j + 1) (by omega)
    · exact (hdlt (i := 2 * j + 1) (j := 2 * i + 0) (by omega)).symm
  exact disjoint_left.1 (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hdis (ho 0) (ho 1)) (hclos 0 (by decide)) (hclos 1 le_rfl)

namespace MeasureAlgebraStoneSpace

/-- No point of the measure-algebra Stone space has a countable local π-base. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  let : ExtremallyDisconnected Space := extremallyDisconnected
  intro h
  obtain ⟨x⟩ := nonempty
  obtain ⟨B, hb, hc⟩ := h.out x
  exact not_isLocalPiBase_of_clopen_avoidance exists_clopen_avoiding x hc hb

end MeasureAlgebraStoneSpace
end TopologyByExample
