/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Algebra.Module.BigOperators
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Analysis.Normed.Group.Subgroup
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Combinatorics.Compactness
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Fin.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Image
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.List.Basic
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Logic.Encodable.Basic
public import Mathlib.Logic.Equiv.List
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.MeasurableSpace.Card
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Monotone.Basic
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.ContinuousOn
public import Mathlib.Topology.EMetricSpace.Lipschitz
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.Polish.Bundle02

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart06`

Consolidated from 21 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2849/Limit.lean
section _Consolidated_001

/-!
# A Fraïssé limit of finite `ℕ`-valued submeasures: the construction

We build a submeasure `ρ` on the finite subsets of `ℕ`, with natural-number values, which has the
one-point extension property: whenever a finite set `a` and values `w B` for the sets `B ∪ {z}`
(`B ⊆ a`, `z` a new point) describe a submeasure on `a ∪ {z}` extending `ρ` on `a`, some
`l ∉ a` realises them, `ρ (B ∪ {l}) = w B` for all `B ⊆ a`.

The submeasure is the union of a chain of submeasures `stage n` on the initial segments
`{0, …, n - 1}`. At step `n` the new point `n` is attached by the amalgamation
`ν X = min {μ Y + ψ Z : X ⊆ Y ∪ Z}` of the submeasure `μ` built so far and a one-point extension
`ψ` of `μ` on a subset of the segment; the extensions to be realised are enumerated so that
each is considered at infinitely many steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2849

/-- `μ` is a submeasure on the subsets of the finite set `S`. -/
def IsSubmeasureOn (S : Finset ℕ) (μ : Finset ℕ → ℕ) : Prop :=
  μ ∅ = 0 ∧ (∀ A B, A ⊆ B → B ⊆ S → μ A ≤ μ B) ∧
    (∀ A B, A ⊆ S → B ⊆ S → μ (A ∪ B) ≤ μ A + μ B)

lemma IsSubmeasureOn.congr {S : Finset ℕ} {μ ν : Finset ℕ → ℕ} (h : IsSubmeasureOn S μ)
    (hμν : ∀ C ⊆ S, μ C = ν C) : IsSubmeasureOn S ν := by
  obtain ⟨h0, hm, hs⟩ := h
  refine ⟨(hμν ∅ (empty_subset _)) ▸ h0, fun A B hAB hB => ?_, fun A B hA hB => ?_⟩
  · rw [← hμν A (hAB.trans hB), ← hμν B hB]
    exact hm A B hAB hB
  · rw [← hμν _ (union_subset hA hB), ← hμν A hA, ← hμν B hB]
    exact hs A B hA hB

/-- The amalgamation of a submeasure `μ` on the subsets of `M` with a submeasure `ψ` on the subsets
of `S`: the least value of `μ Y + ψ Z` over covers `X ⊆ Y ∪ Z` with `Y ⊆ M`, `Z ⊆ S`. -/
noncomputable def amalg (M S : Finset ℕ) (μ ψ : Finset ℕ → ℕ) (X : Finset ℕ) : ℕ :=
  sInf {k | ∃ Y ⊆ M, ∃ Z ⊆ S, X ⊆ Y ∪ Z ∧ k = μ Y + ψ Z}

lemma amalg_le {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} {X Y Z : Finset ℕ} (hY : Y ⊆ M)
    (hZ : Z ⊆ S) (hX : X ⊆ Y ∪ Z) : amalg M S μ ψ X ≤ μ Y + ψ Z :=
  Nat.sInf_le ⟨Y, hY, Z, hZ, hX, rfl⟩

lemma exists_amalg_eq {M S : Finset ℕ} (μ ψ : Finset ℕ → ℕ) {X : Finset ℕ} (hX : X ⊆ M ∪ S) :
    ∃ Y ⊆ M, ∃ Z ⊆ S, X ⊆ Y ∪ Z ∧ amalg M S μ ψ X = μ Y + ψ Z :=
  Nat.sInf_mem (s := {k | ∃ Y ⊆ M, ∃ Z ⊆ S, X ⊆ Y ∪ Z ∧ k = μ Y + ψ Z})
    ⟨_, X ∩ M, inter_subset_right, X ∩ S, inter_subset_right, fun x hx => by
      rcases mem_union.1 (hX hx) with h | h
      · exact mem_union_left _ (mem_inter.2 ⟨hx, h⟩)
      · exact mem_union_right _ (mem_inter.2 ⟨hx, h⟩), rfl⟩

lemma amalg_comm (M S : Finset ℕ) (μ ψ : Finset ℕ → ℕ) :
    amalg M S μ ψ = amalg S M ψ μ := by
  funext X
  unfold amalg
  congr 1
  ext k
  constructor
  · rintro ⟨Y, hY, Z, hZ, hX, rfl⟩
    exact ⟨Z, hZ, Y, hY, union_comm Y Z ▸ hX, add_comm _ _⟩
  · rintro ⟨Y, hY, Z, hZ, hX, rfl⟩
    exact ⟨Z, hZ, Y, hY, union_comm Y Z ▸ hX, add_comm _ _⟩

/-- Two functions agree on the subsets of `M ∩ S`. -/
def AgreeOn (M S : Finset ℕ) (μ ψ : Finset ℕ → ℕ) : Prop :=
  ∀ C, C ⊆ M → C ⊆ S → μ C = ψ C

lemma amalg_eq_left {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} (hμ : IsSubmeasureOn M μ)
    (hψ : IsSubmeasureOn S ψ) (h : AgreeOn M S μ ψ) {X : Finset ℕ} (hX : X ⊆ M) :
    amalg M S μ ψ X = μ X := by
  apply le_antisymm
  · simpa [hψ.1] using amalg_le (μ := μ) (ψ := ψ) hX (empty_subset S) (by simp)
  · obtain ⟨Y, hY, Z, hZ, hXYZ, he⟩ := exists_amalg_eq μ ψ (hX.trans subset_union_left)
    rw [he]
    have h1 : X ⊆ Y ∪ (Z ∩ M) := fun x hx => by
      rcases mem_union.1 (hXYZ hx) with h' | h'
      · exact mem_union_left _ h'
      · exact mem_union_right _ (mem_inter.2 ⟨h', hX hx⟩)
    have hZM : Z ∩ M ⊆ M := inter_subset_right
    calc μ X ≤ μ (Y ∪ (Z ∩ M)) := hμ.2.1 _ _ h1 (union_subset hY hZM)
      _ ≤ μ Y + μ (Z ∩ M) := hμ.2.2 _ _ hY hZM
      _ = μ Y + ψ (Z ∩ M) := by rw [h _ hZM (inter_subset_left.trans hZ)]
      _ ≤ μ Y + ψ Z := by
        gcongr
        exact hψ.2.1 _ _ inter_subset_left hZ

lemma amalg_eq_right {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} (hμ : IsSubmeasureOn M μ)
    (hψ : IsSubmeasureOn S ψ) (h : AgreeOn M S μ ψ) {X : Finset ℕ} (hX : X ⊆ S) :
    amalg M S μ ψ X = ψ X := by
  rw [amalg_comm]
  exact amalg_eq_left hψ hμ (fun C h1 h2 => (h C h2 h1).symm) hX

lemma amalg_isSubmeasureOn {M S : Finset ℕ} {μ ψ : Finset ℕ → ℕ} (hμ : IsSubmeasureOn M μ)
    (hψ : IsSubmeasureOn S ψ) : IsSubmeasureOn (M ∪ S) (amalg M S μ ψ) := by
  refine ⟨?_, fun A B hAB hB => ?_, fun A B hA hB => ?_⟩
  · have := amalg_le (μ := μ) (ψ := ψ) (X := ∅) (empty_subset M) (empty_subset S) (by simp)
    rw [hμ.1, hψ.1] at this
    omega
  · obtain ⟨Y, hY, Z, hZ, hXYZ, he⟩ := exists_amalg_eq μ ψ hB
    rw [he]
    exact amalg_le hY hZ (hAB.trans hXYZ)
  · obtain ⟨Y, hY, Z, hZ, hXYZ, he⟩ := exists_amalg_eq μ ψ hA
    obtain ⟨Y', hY', Z', hZ', hXYZ', he'⟩ := exists_amalg_eq μ ψ hB
    rw [he, he']
    calc amalg M S μ ψ (A ∪ B) ≤ μ (Y ∪ Y') + ψ (Z ∪ Z') :=
          amalg_le (union_subset hY hY') (union_subset hZ hZ') (by
            intro x hx
            rcases mem_union.1 hx with h | h
            · rcases mem_union.1 (hXYZ h) with h' | h' <;> simp [h']
            · rcases mem_union.1 (hXYZ' h) with h' | h' <;> simp [h'])
      _ ≤ (μ Y + μ Y') + (ψ Z + ψ Z') := add_le_add (hμ.2.2 _ _ hY hY') (hψ.2.2 _ _ hZ hZ')
      _ = μ Y + ψ Z + (μ Y' + ψ Z') := by omega

/-- The one-point extension of `μ` by a point `z` with prescribed values `w B` on the sets
`insert z B`. -/
def extendBy (μ : Finset ℕ → ℕ) (z : ℕ) (w : Finset ℕ → ℕ) (C : Finset ℕ) : ℕ :=
  if z ∈ C then w (C.erase z) else μ C

/-- Read a function on finite sets off a finite table of pairs. -/
def wOf (g : Finset (Finset ℕ × ℕ)) (B : Finset ℕ) : ℕ :=
  (g.filter (fun p => p.1 = B)).sup Prod.snd

lemma wOf_table (a : Finset ℕ) (w : Finset ℕ → ℕ) {B : Finset ℕ} (hB : B ⊆ a) :
    wOf (a.powerset.image fun B => (B, w B)) B = w B := by
  unfold wOf
  have : ((a.powerset.image fun B => (B, w B)).filter fun p => p.1 = B) = {(B, w B)} := by
    ext ⟨C, k⟩
    simp only [mem_filter, mem_image, mem_powerset, Prod.mk.injEq, mem_singleton]
    constructor
    · rintro ⟨⟨D, -, rfl, rfl⟩, rfl⟩
      exact ⟨rfl, rfl⟩
    · rintro ⟨rfl, rfl⟩
      exact ⟨⟨C, hB, rfl, rfl⟩, rfl⟩
  rw [this, sup_singleton]

/-- The data of a one-point extension task: a finite set `a` and a table of values. -/
abbrev Task : Type := Finset ℕ × Finset (Finset ℕ × ℕ)

/-- An enumeration of all tasks. -/
noncomputable def task : ℕ → Task := Classical.choose (exists_surjective_nat Task)

lemma task_surjective : Function.Surjective task :=
  Classical.choose_spec (exists_surjective_nat Task)

/-- A task is usable at step `n` for the current submeasure `μ`. -/
def Valid (μ : Finset ℕ → ℕ) (n : ℕ) (t : Task) : Prop :=
  t.1 ⊆ range n ∧ IsSubmeasureOn (insert n t.1) (extendBy μ n (wOf t.2))

open Classical in
/-- The task used at step `n`: the enumerated one if usable, otherwise a trivial one. -/
noncomputable def stepTask (μ : Finset ℕ → ℕ) (n : ℕ) : Task :=
  if Valid μ n (task n.unpair.1) then task n.unpair.1 else (∅, ∅)

/-- The chain of submeasures on the initial segments. -/
noncomputable def stage : ℕ → Finset ℕ → ℕ
  | 0 => fun _ => 0
  | n + 1 => amalg (range n) (insert n (stepTask (stage n) n).1) (stage n)
      (extendBy (stage n) n (wOf (stepTask (stage n) n).2))

lemma valid_trivial (μ : Finset ℕ → ℕ) (hμ : μ ∅ = 0) (n : ℕ) : Valid μ n (∅, ∅) := by
  refine ⟨empty_subset _, ?_⟩
  have h0 : ∀ C ⊆ insert n (∅ : Finset ℕ), extendBy μ n (wOf ∅) C = 0 := by
    intro C hC
    unfold extendBy
    split_ifs with h
    · simp [wOf]
    · have : C = ∅ := by
        refine eq_empty_of_forall_notMem fun x hx => h ?_
        have := hC hx
        rw [insert_empty, mem_singleton] at this
        exact this ▸ hx
      rw [this, hμ]
  refine ⟨h0 _ (empty_subset _), fun A B hAB hB => ?_, fun A B hA hB => ?_⟩
  · rw [h0 B hB]
    exact (h0 A (hAB.trans hB)).le
  · rw [h0 _ (union_subset hA hB)]
    exact Nat.zero_le _

lemma stepTask_valid (μ : Finset ℕ → ℕ) (hμ : μ ∅ = 0) (n : ℕ) :
    Valid μ n (stepTask μ n) := by
  unfold stepTask
  split_ifs with h
  · exact h
  · exact valid_trivial μ hμ n

lemma stage_spec (n : ℕ) : IsSubmeasureOn (range n) (stage n) := by
  induction n with
  | zero =>
    refine ⟨rfl, fun _ _ _ _ => le_rfl, fun _ _ _ _ => Nat.zero_le _⟩
  | succ n ih =>
    have hv := stepTask_valid (stage n) ih.1 n
    have := amalg_isSubmeasureOn ih hv.2
    have hr : range n ∪ insert n (stepTask (stage n) n).1 = range (n + 1) := by
      rw [range_add_one]
      ext x
      simp only [mem_union, mem_insert]
      constructor
      · rintro (h | h | h)
        · exact Or.inr h
        · exact Or.inl h
        · exact Or.inr (hv.1 h)
      · rintro (h | h)
        · exact Or.inr (Or.inl h)
        · exact Or.inl h
    rw [hr] at this
    exact this

lemma agree_step (n : ℕ) (t : Task) :
    AgreeOn (range n) (insert n t.1) (stage n) (extendBy (stage n) n (wOf t.2)) := by
  intro C hC _
  have : n ∉ C := fun h => by simpa using hC h
  simp [extendBy, this]

lemma stage_succ_eq {n : ℕ} {X : Finset ℕ} (hX : X ⊆ range n) :
    stage (n + 1) X = stage n X := by
  have hv := stepTask_valid (stage n) (stage_spec n).1 n
  exact amalg_eq_left (stage_spec n) hv.2 (agree_step n _) hX

lemma stage_eq_of_le {n m : ℕ} (hnm : n ≤ m) {X : Finset ℕ} (hX : X ⊆ range n) :
    stage m X = stage n X := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hnm ih =>
    rw [stage_succ_eq (hX.trans (range_subset_range.2 hnm)), ih]

lemma stage_succ_insert {n : ℕ} {B : Finset ℕ} (hB : B ⊆ (stepTask (stage n) n).1) :
    stage (n + 1) (insert n B) = wOf (stepTask (stage n) n).2 B := by
  have hv := stepTask_valid (stage n) (stage_spec n).1 n
  have hnB : n ∉ B := fun h => by simpa using hv.1 (hB h)
  rw [stage, amalg_eq_right (stage_spec n) hv.2 (agree_step n _) (insert_subset_insert n hB)]
  simp [extendBy, erase_insert hnB]

/-- The universal submeasure: the union of the chain `stage`. -/
noncomputable def univSubmeasure (X : Finset ℕ) : ℕ :=
  stage (X.sup id + 1) X

lemma subset_range_sup (X : Finset ℕ) : X ⊆ range (X.sup id + 1) := fun _ hx =>
  mem_range.2 (Nat.lt_succ_of_le (le_sup (f := id) hx))

lemma univSubmeasure_eq {n : ℕ} {X : Finset ℕ} (hX : X ⊆ range n) :
    univSubmeasure X = stage n X := by
  unfold univSubmeasure
  rcases le_total n (X.sup id + 1) with h | h
  · exact stage_eq_of_le h hX
  · exact (stage_eq_of_le h (subset_range_sup X)).symm

lemma exists_subset_range (X : Finset ℕ) : ∃ n, X ⊆ range n := ⟨_, subset_range_sup X⟩

theorem univSubmeasure_empty : univSubmeasure ∅ = 0 := by
  rw [univSubmeasure_eq (n := 0) (empty_subset _)]
  rfl

theorem univSubmeasure_mono {A B : Finset ℕ} (h : A ⊆ B) :
    univSubmeasure A ≤ univSubmeasure B := by
  obtain ⟨n, hn⟩ := exists_subset_range B
  rw [univSubmeasure_eq hn, univSubmeasure_eq (h.trans hn)]
  exact (stage_spec n).2.1 _ _ h hn

theorem univSubmeasure_union (A B : Finset ℕ) :
    univSubmeasure (A ∪ B) ≤ univSubmeasure A + univSubmeasure B := by
  obtain ⟨n, hn⟩ := exists_subset_range (A ∪ B)
  rw [univSubmeasure_eq hn, univSubmeasure_eq (subset_union_left.trans hn),
    univSubmeasure_eq (subset_union_right.trans hn)]
  exact (stage_spec n).2.2 _ _ (subset_union_left.trans hn) (subset_union_right.trans hn)

/-- The values `w` describe a one-point extension of `ρ` on `a`: for any new point `z`, the
extension of `ρ` by `z` with values `w` is a submeasure on `a ∪ {z}`. -/
def ExtOK (ρ : Finset ℕ → ℕ) (a : Finset ℕ) (w : Finset ℕ → ℕ) : Prop :=
  ∀ z ∉ a, IsSubmeasureOn (insert z a) (extendBy ρ z w)

/-- The one-point extension property of the universal submeasure. -/
theorem univSubmeasure_extension (a : Finset ℕ) (w : Finset ℕ → ℕ)
    (hw : ExtOK univSubmeasure a w) :
    ∃ l ∉ a, ∀ B ⊆ a, univSubmeasure (insert l B) = w B := by
  obtain ⟨k, hk⟩ := task_surjective (a, a.powerset.image fun B => (B, w B))
  set n := Nat.pair k (a.sup id + 1) with hn
  have hna : a ⊆ range n := (subset_range_sup a).trans
    (range_subset_range.2 (Nat.right_le_pair _ _))
  have hnot : n ∉ a := fun h => by simpa using hna h
  have htask : task n.unpair.1 = (a, a.powerset.image fun B => (B, w B)) := by
    rw [hn, Nat.unpair_pair, hk]
  have hvalid : Valid (stage n) n (task n.unpair.1) := by
    rw [htask]
    refine ⟨hna, (hw n hnot).congr fun C hC => ?_⟩
    unfold extendBy
    split_ifs with h
    · have : C.erase n ⊆ a := fun x hx => by
        obtain ⟨hxn, hxC⟩ := mem_erase.1 hx
        rcases mem_insert.1 (hC hxC) with h' | h'
        · exact absurd h' hxn
        · exact h'
      exact (wOf_table a w this).symm
    · have : C ⊆ a := fun x hx => by
        rcases mem_insert.1 (hC hx) with h' | h'
        · exact absurd (h' ▸ hx) h
        · exact h'
      exact univSubmeasure_eq (this.trans hna)
  have hst : stepTask (stage n) n = (a, a.powerset.image fun B => (B, w B)) := by
    unfold stepTask
    exact (ite_eq_left_of_eq_true _ _ (eq_true hvalid)).trans htask
  refine ⟨n, hnot, fun B hB => ?_⟩
  have hsub : insert n B ⊆ range (n + 1) := by
    rw [range_add_one]
    exact insert_subset_insert n (hB.trans hna)
  rw [univSubmeasure_eq hsub, stage_succ_insert (hst ▸ hB), hst]
  exact wOf_table a w hB

end TopologyByExample.OpenProblems.Solutions.TbeOp2849

end
end _Consolidated_001

-- Source: TbeOp2878/Split.lean
section _Consolidated_002

/-!
# Splitting a neighbourhood by a reflection

Let `G` be a countable Hausdorff topological group with no elements of order `2`. For `x : G`
the reflection `y ↦ x y⁻¹ x` is a continuous involution of `G` whose only fixed point is `x`.
This file proves that every open set `P ∋ x` contains a clopen set `U ∋ x`, invariant under the
reflection `t`, together with an open set `D` such that `U \ {x}` is the disjoint union of `D`
and `t '' D`.

The space `G` is completely regular and countable, hence zero-dimensional, so it has a sequence
of clopen sets separating its points. For a point `y ≠ x` of `U`, let `n` be the first index at
which the clopen sets of the sequence distinguish `y` from `t y`; the set `D` consists of those
`y` lying in the `n`-th clopen set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ResolvableSplit

/-- The data of a split of an open set `P` at `x`: a clopen set `U ∋ x` inside `P`, invariant
under the continuous involution `t` fixing `x`, and an open set `D` with
`U \ {x} = D ∪ t '' D`, the two pieces being disjoint. -/
structure IsSplit {X : Type*} [TopologicalSpace X] (P : Set X) (x : X) (t : C(X, X))
    (U D : Set X) : Prop where
  /-- `U` is clopen. -/
  isClopen_U : IsClopen U
  /-- `x ∈ U`. -/
  mem_U : x ∈ U
  /-- `U ⊆ P`. -/
  U_subset : U ⊆ P
  /-- `D` is open. -/
  isOpen_D : IsOpen D
  /-- `t` fixes `x`. -/
  t_x : t x = x
  /-- `t` is an involution. -/
  t_t : ∀ y, t (t y) = y
  /-- `U` is `t`-invariant. -/
  t_U : ∀ y ∈ U, t y ∈ U
  /-- `D ⊆ U \ {x}`. -/
  D_subset : ∀ d ∈ D, d ∈ U ∧ d ≠ x
  /-- `D` and `t '' D` are disjoint. -/
  t_D : ∀ d ∈ D, t d ∉ D
  /-- `U \ {x} ⊆ D ∪ t '' D`. -/
  cover : ∀ y ∈ U, y ≠ x → y ∈ D ∨ t y ∈ D

section Separating

variable {X : Type*} [TopologicalSpace X]

/-- A countable zero-dimensional `T₁` space has a sequence of clopen sets separating points. -/
theorem exists_clopen_separating [T1Space X] [ZeroDimensionalSpace X] [Countable X]
    [Nonempty X] :
    ∃ C : ℕ → Set X, (∀ n, IsClopen (C n)) ∧ ∀ a b, a ≠ b → ∃ n, a ∈ C n ∧ b ∉ C n := by
  classical
  have hsep : ∀ p : X × X, ∃ V : Set X, IsClopen V ∧ (p.1 ≠ p.2 → p.1 ∈ V ∧ p.2 ∉ V) := by
    intro p
    by_cases h : p.1 = p.2
    · exact ⟨univ, isClopen_univ, fun h' => (h' h).elim⟩
    · obtain ⟨V, hV, hpV, hVs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
        (show p.1 ∈ ({p.2}ᶜ : Set X) from h) isOpen_compl_singleton
      exact ⟨V, hV, fun _ => ⟨hpV, fun h2 => hVs h2 rfl⟩⟩
  choose V hV hVsep using hsep
  obtain ⟨e, he⟩ := exists_surjective_nat (X × X)
  refine ⟨fun n => V (e n), fun n => hV _, fun a b hab => ?_⟩
  obtain ⟨n, hn⟩ := he (a, b)
  refine ⟨n, ?_⟩
  simpa [hn] using hVsep (a, b) hab

/-- Given clopen sets separating points and a continuous involution `t` without fixed points
on a `t`-invariant open set `O`, there is an open `D ⊆ O` containing exactly one point of each
pair `{y, t y}` with `y ∈ O`. -/
theorem exists_half {C : ℕ → Set X} (hC : ∀ n, IsClopen (C n))
    (hsep : ∀ a b, a ≠ b → ∃ n, a ∈ C n ∧ b ∉ C n) (t : C(X, X)) (htt : ∀ y, t (t y) = y)
    {O : Set X} (hO : IsOpen O) (htO : ∀ y ∈ O, t y ∈ O) (hfix : ∀ y ∈ O, t y ≠ y) :
    ∃ D : Set X, IsOpen D ∧ D ⊆ O ∧ ∀ y ∈ O, (y ∈ D ↔ t y ∉ D) := by
  classical
  -- `dif j y`: the `j`-th clopen set distinguishes `y` from `t y`.
  let dif : ℕ → X → Prop := fun j y => (y ∈ C j ↔ t y ∉ C j)
  have hdif_t : ∀ j y, dif j (t y) ↔ dif j y := by
    intro j y
    simp only [dif, htt]
    tauto
  have hdif_clopen : ∀ j, IsClopen {y | dif j y} := by
    intro j
    have : {y | dif j y} = (C j ∩ (t ⁻¹' C j)ᶜ) ∪ ((C j)ᶜ ∩ t ⁻¹' C j) := by
      ext y
      simp only [dif, mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff, mem_preimage]
      tauto
    rw [this]
    exact ((hC j).inter ((hC j).preimage t.continuous).compl).union
      ((hC j).compl.inter ((hC j).preimage t.continuous))
  have hex : ∀ y ∈ O, ∃ n, dif n y := by
    intro y hy
    obtain ⟨n, h1, h2⟩ := hsep y (t y) (hfix y hy).symm
    exact ⟨n, by simp only [dif]; tauto⟩
  -- least indices are unique
  have huniq : ∀ y k k', (∀ j < k, ¬ dif j y) → dif k y → (∀ j < k', ¬ dif j y) →
      dif k' y → k = k' := by
    intro y k k' h1 h2 h3 h4
    rcases lt_trichotomy k k' with h | h | h
    · exact (h3 k h h2).elim
    · exact h
    · exact (h1 k' h h4).elim
  let D : Set X := {y | y ∈ O ∧ ∃ k, (∀ j < k, ¬ dif j y) ∧ dif k y ∧ y ∈ C k}
  refine ⟨D, ?_, fun y hy => hy.1, ?_⟩
  · have hD : D = ⋃ k, O ∩ ((⋂ j ∈ Iio k, {y | ¬ dif j y}) ∩ ({y | dif k y} ∩ C k)) := by
      ext y
      simp [D]
    rw [hD]
    refine isOpen_iUnion fun k => hO.inter (IsOpen.inter ?_ ((hdif_clopen k).isOpen.inter
      (hC k).isOpen))
    exact (finite_Iio k).isOpen_biInter fun j _ => (hdif_clopen j).compl.isOpen
  · intro y hy
    have hty := htO y hy
    let k := Nat.find (hex y hy)
    have hk : dif k y := Nat.find_spec (hex y hy)
    have hkmin : ∀ j < k, ¬ dif j y := fun j hj => Nat.find_min (hex y hy) hj
    constructor
    · rintro ⟨-, k₁, hk₁min, hk₁, hyk₁⟩ ⟨-, k₂, hk₂min, hk₂, hyk₂⟩
      have e₁ := huniq y k₁ k hk₁min hk₁ hkmin hk
      have e₂ := huniq y k₂ k (fun j hj => (hdif_t j y).not.1 (hk₂min j hj))
        ((hdif_t k₂ y).1 hk₂) hkmin hk
      subst e₁
      rw [e₂] at hyk₂
      exact hk₁.1 hyk₁ hyk₂
    · intro hnot
      by_cases hyk : y ∈ C k
      · exact ⟨hy, k, hkmin, hk, hyk⟩
      · refine (hnot ⟨hty, k, fun j hj => (hdif_t j y).not.2 (hkmin j hj),
          (hdif_t k y).2 hk, ?_⟩).elim
        by_contra h
        exact hyk (hk.2 h)

end Separating

section Group

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The reflection `y ↦ x y⁻¹ x` of a topological group through `x`. -/
def reflection (x : G) : C(G, G) :=
  ⟨fun y => x * y⁻¹ * x, by fun_prop⟩

/-- The formula for the reflection. -/
@[simp] theorem reflection_apply (x y : G) : reflection x y = x * y⁻¹ * x := rfl

/-- The reflection is an involution. -/
theorem reflection_reflection (x y : G) : reflection x (reflection x y) = y := by
  simp [mul_assoc]

/-- The reflection through `x` fixes `x`. -/
theorem reflection_self (x : G) : reflection x x = x := by
  simp

/-- In a group without elements of order `2`, the reflection through `x` fixes only `x`. -/
theorem eq_of_reflection_eq (hG : ∀ g : G, g * g = 1 → g = 1) {x y : G}
    (h : reflection x y = y) : y = x := by
  have h' : x * y⁻¹ * x = y := h
  have h2 : x⁻¹ * y = y⁻¹ * x :=
    calc x⁻¹ * y = x⁻¹ * (x * y⁻¹ * x) := by rw [h']
      _ = y⁻¹ * x := by group
  have h1 : (x⁻¹ * y) * (x⁻¹ * y) = 1 := by
    nth_rewrite 2 [h2]
    group
  have := hG _ h1
  rw [inv_mul_eq_one] at this
  exact this.symm

/-- The split lemma: in a countable Hausdorff topological group with no elements of order `2`,
every open set `P ∋ x` has a split at `x` along the reflection through `x`. -/
theorem exists_isSplit [T2Space G] [Countable G] (hG : ∀ g : G, g * g = 1 → g = 1)
    {P : Set G} (hP : IsOpen P) {x : G} (hx : x ∈ P) :
    ∃ U D : Set G, IsSplit P x (reflection x) U D := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨C, hC, hsep⟩ := exists_clopen_separating (X := G)
  set t := reflection x with ht_def
  have htt : ∀ y, t (t y) = y := reflection_reflection x
  have htx : t x = x := reflection_self x
  obtain ⟨B, hB, hxB, hBP⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hP
  let U := B ∩ t ⁻¹' B
  have hU : IsClopen U := hB.inter (hB.preimage t.continuous)
  have htU : ∀ y ∈ U, t y ∈ U := fun y hy => ⟨hy.2, by simpa [htt] using hy.1⟩
  obtain ⟨D, hD, hDO, hDiff⟩ := exists_half hC hsep t htt (hU.isOpen.sdiff isClosed_singleton)
    (fun y hy => ⟨htU y hy.1, fun h => hy.2 (by
      rw [mem_singleton_iff] at h ⊢
      rw [← htt y, h, htx])⟩)
    (fun y hy h => hy.2 (eq_of_reflection_eq hG h))
  refine ⟨U, D, ⟨hU, ⟨hxB, by simpa [htx] using hxB⟩, fun y hy => hBP hy.1, hD, htx, htt, htU,
    fun d hd => ⟨(hDO hd).1, (hDO hd).2⟩, fun d hd => (hDiff d (hDO hd)).1 hd, ?_⟩⟩
  intro y hy hyx
  by_cases h : y ∈ D
  · exact Or.inl h
  · exact Or.inr (by
      by_contra h'
      exact h ((hDiff y ⟨hy, hyx⟩).2 h'))

end Group

end TopologyByExample.ResolvableSplit

end
end _Consolidated_002

-- Source: TbeOp2893/Combinatorics.lean
section _Consolidated_003

/-!
# Selections on an `(n + 1)`-element set: the combinatorial core

Let `S` be a finite set with `n + 1` elements and let `sel` choose a point of every nonempty
subset of `S` with at most `n` elements. A *contraction* of `S` is a map `ρ` which sends `S` onto
at most `n` points and is compatible with `sel`: if two such subsets `A` and `B` have the same
image under `ρ`, then so do `sel A` and `sel B`. A contraction induces a selection on the
subsets of `ρ '' S`, and its *targets* are the points `z ∈ S` with `ρ z` equal to the value of
this induced selection at the whole of `ρ '' S`.

The main result, `exists_adm`, says that some point of `S` is a target of every contraction.
The proof shows that the target sets of two contractions are nested (`target_nested`), first
showing that they meet (`exists_common`). Then the smallest target set lies inside all of them.

The topological application (in `TbeOp2893.lean`) uses `pick`: the chosen point is a common
target, and the choice is transported along bijections compatible with `sel` (`pick_map`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2893

variable {α : Type*} [DecidableEq α]

/-- `ρ` is a *contraction* of `S` for `sel`: it sends `S` onto at most `n` points and the images
under `ρ` of the selected points depend only on the images of the subsets. -/
def IsContraction (sel : Finset α → α) (n : ℕ) (S : Finset α) (ρ : α → α) : Prop :=
  (S.image ρ).card ≤ n ∧ ∀ A ⊆ S, ∀ B ⊆ S, A.Nonempty → B.Nonempty → A.card ≤ n → B.card ≤ n →
    A.image ρ = B.image ρ → ρ (sel A) = ρ (sel B)

/-- `z` is a *target* of `ρ`: a point of `S` whose image is the image of `sel A` for every
`A ⊆ S` with at most `n` points and with the same image as `S`. -/
def IsTarget (sel : Finset α → α) (n : ℕ) (S : Finset α) (ρ : α → α) (z : α) : Prop :=
  z ∈ S ∧ ∀ A ⊆ S, A.card ≤ n → A.image ρ = S.image ρ → ρ z = ρ (sel A)

open scoped Classical in
/-- The points of `S` that are targets of every contraction. -/
def adm (sel : Finset α → α) (n : ℕ) (S : Finset α) : Finset α :=
  S.filter fun z => ∀ ρ, IsContraction sel n S ρ → IsTarget sel n S ρ z

theorem mem_adm {sel : Finset α → α} {n : ℕ} {S : Finset α} {z : α} :
    z ∈ adm sel n S ↔ z ∈ S ∧ ∀ ρ, IsContraction sel n S ρ → IsTarget sel n S ρ z := by
  classical
  unfold adm; exact mem_filter

theorem adm_subset (sel : Finset α → α) (n : ℕ) (S : Finset α) : adm sel n S ⊆ S :=
  fun _ hz => (mem_adm.1 hz).1

/-- Removing a point that shares its image with another point does not change the image. -/
theorem image_erase_eq {S : Finset α} {ρ : α → α} {g g' : α} (hg' : g' ∈ S) (hne : g' ≠ g)
    (hρ : ρ g' = ρ g) : (S.erase g).image ρ = S.image ρ := by
  apply Subset.antisymm (image_subset_image (erase_subset _ _))
  intro v hv
  obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
  by_cases hwg : w = g
  · subst hwg
    exact mem_image.2 ⟨g', mem_erase.2 ⟨hne, hg'⟩, hρ⟩
  · exact mem_image.2 ⟨w, mem_erase.2 ⟨hwg, hw⟩, rfl⟩

/-- A subset with the same nonempty image as `S` is nonempty. -/
theorem nonempty_of_image_eq {S A : Finset α} {ρ : α → α} (hS : S.Nonempty)
    (h : A.image ρ = S.image ρ) : A.Nonempty := by
  rw [← image_nonempty (f := ρ), h]
  exact hS.image ρ

variable {sel : Finset α → α} {n : ℕ} {S : Finset α}

/-- A target stays a target when replaced by a point of `S` with the same image. -/
theorem IsTarget.of_eq {ρ : α → α} {y z : α} (hy : IsTarget sel n S ρ y) (hz : z ∈ S)
    (h : ρ z = ρ y) : IsTarget sel n S ρ z :=
  ⟨hz, fun A hA hc hi => h.trans (hy.2 A hA hc hi)⟩

/-- A map that is not injective on `S` has two points of `S` with the same image. -/
theorem exists_pair (hS : S.card = n + 1) {ρ : α → α} (h : (S.image ρ).card ≤ n) :
    ∃ s₁ ∈ S, ∃ s₂ ∈ S, s₁ ≠ s₂ ∧ ρ s₁ = ρ s₂ :=
  exists_ne_map_eq_of_card_lt_of_maps_to (t := S.image ρ) (by omega)
    fun a ha => mem_image_of_mem ρ ha

/-- The target sets of two contractions meet. -/
theorem exists_common (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ₁ ρ₂ : α → α}
    (h₁ : IsContraction sel n S ρ₁) (h₂ : IsContraction sel n S ρ₂) {x y : α}
    (hx : IsTarget sel n S ρ₁ x) (hy : IsTarget sel n S ρ₂ y) :
    ∃ z ∈ S, ρ₁ z = ρ₁ x ∧ ρ₂ z = ρ₂ y := by
  by_contra hne
  push Not at hne
  have hSne : S.Nonempty := card_pos.1 (by omega)
  -- no subset of size at most `n` covers both images
  have key : ∀ A ⊆ S, A.card ≤ n → A.image ρ₁ = S.image ρ₁ → A.image ρ₂ = S.image ρ₂ →
      False := by
    intro A hA hc h1 h2
    have hAne := nonempty_of_image_eq hSne h1
    have hm := hsel A hA hAne hc
    exact hne _ (hA hm) (hx.2 A hA hc h1).symm (hy.2 A hA hc h2).symm
  -- no point has both a `ρ₁`-partner and a `ρ₂`-partner
  have lonely : ∀ c ∈ S, ∀ b ∈ S, b ≠ c → ρ₁ b = ρ₁ c → ∀ a ∈ S, a ≠ c → ρ₂ a = ρ₂ c →
      False := by
    intro c hc b hb hbc hb1 a ha hac ha2
    refine key (S.erase c) (erase_subset _ _) ?_ (image_erase_eq hb hbc hb1)
      (image_erase_eq ha hac ha2)
    rw [card_erase_of_mem hc]; omega
  obtain ⟨s₁, hs₁, s₂, hs₂, hs, hs12⟩ := exists_pair hS h₁.1
  obtain ⟨r₁, hr₁, r₂, hr₂, hr, hr12⟩ := exists_pair hS h₂.1
  have hsr : s₁ ≠ r₁ := by
    rintro rfl
    exact lonely s₁ hs₁ s₂ hs₂ (Ne.symm hs) hs12.symm r₂ hr₂ (Ne.symm hr) hr12.symm
  have hs2r : s₂ ≠ r₁ := by
    rintro rfl
    exact lonely s₂ hs₂ s₁ hs₁ hs hs12 r₂ hr₂ (Ne.symm hr) hr12.symm
  have hr2s : r₂ ≠ s₁ := by
    rintro rfl
    exact lonely r₂ hr₂ s₂ hs₂ (Ne.symm hs) hs12.symm r₁ hr₁ hr hr12
  -- the three selected points
  have hA₁ : (S.erase s₁).image ρ₁ = S.image ρ₁ := image_erase_eq hs₂ (Ne.symm hs) hs12.symm
  have hB₂ : (S.erase r₁).image ρ₂ = S.image ρ₂ := image_erase_eq hr₂ (Ne.symm hr) hr12.symm
  have hcA : (S.erase s₁).card ≤ n := by rw [card_erase_of_mem hs₁]; omega
  have hcB : (S.erase r₁).card ≤ n := by rw [card_erase_of_mem hr₁]; omega
  set a := sel (S.erase s₁) with ha_def
  set b := sel (S.erase r₁) with hb_def
  have ha1 : ρ₁ a = ρ₁ x := (hx.2 _ (erase_subset _ _) hcA hA₁).symm
  have hb2 : ρ₂ b = ρ₂ y := (hy.2 _ (erase_subset _ _) hcB hB₂).symm
  have haS : a ∈ S := erase_subset _ _
    (hsel _ (erase_subset _ _) (nonempty_of_image_eq hSne hA₁) hcA)
  have hbS : b ∈ S := erase_subset _ _
    (hsel _ (erase_subset _ _) (nonempty_of_image_eq hSne hB₂) hcB)
  set C := (S.erase s₁).erase r₁ with hC_def
  have hCS : C ⊆ S := (erase_subset _ _).trans (erase_subset _ _)
  have hs₂C : s₂ ∈ C := mem_erase.2 ⟨hs2r, mem_erase.2 ⟨Ne.symm hs, hs₂⟩⟩
  have hCne : C.Nonempty := ⟨s₂, hs₂C⟩
  have hcC : C.card ≤ n := (card_le_card (erase_subset _ _)).trans hcA
  have hC1 : C.image ρ₁ = (S.erase r₁).image ρ₁ := by
    rw [hC_def, erase_right_comm]
    exact image_erase_eq (mem_erase.2 ⟨hs2r, hs₂⟩) (Ne.symm hs) hs12.symm
  have hC2 : C.image ρ₂ = (S.erase s₁).image ρ₂ :=
    image_erase_eq (mem_erase.2 ⟨hr2s, hr₂⟩) (Ne.symm hr) hr12.symm
  have hc1 : ρ₁ (sel C) = ρ₁ b :=
    h₁.2 C hCS _ (erase_subset _ _) hCne (nonempty_of_image_eq hSne hB₂) hcC hcB hC1
  have hc2 : ρ₂ (sel C) = ρ₂ a :=
    h₂.2 C hCS _ (erase_subset _ _) hCne (nonempty_of_image_eq hSne hA₁) hcC hcA hC2
  have hcS : sel C ∈ S := hCS (hsel C hCS hCne hcC)
  have hac : a ≠ sel C := by
    intro h
    exact hne b hbS (by rw [← hc1, ← h, ha1]) hb2
  have hbc : b ≠ sel C := by
    intro h
    exact hne a haS ha1 (by rw [← hc2, ← h, hb2])
  exact lonely _ hcS b hbS hbc hc1.symm a haS hac hc2.symm

/-- The target sets of two contractions are nested. -/
theorem target_nested (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ₁ ρ₂ : α → α}
    (h₁ : IsContraction sel n S ρ₁) (h₂ : IsContraction sel n S ρ₂) :
    (∀ z, IsTarget sel n S ρ₁ z → IsTarget sel n S ρ₂ z) ∨
      (∀ z, IsTarget sel n S ρ₂ z → IsTarget sel n S ρ₁ z) := by
  by_contra hne
  push Not at hne
  obtain ⟨⟨x, hx1, hx2⟩, ⟨y, hy2, hy1⟩⟩ := hne
  have hxy2 : ρ₂ x ≠ ρ₂ y := fun h => hx2 (hy2.of_eq hx1.1 h)
  have hyx1 : ρ₁ y ≠ ρ₁ x := fun h => hy1 (hx1.of_eq hy2.1 h)
  obtain ⟨z₀, hz₀, hz₁, hz₂⟩ := exists_common hS hsel h₁ h₂ hx1 hy2
  classical
  set A := S.filter fun z => ¬(ρ₁ z = ρ₁ x ∧ ρ₂ z = ρ₂ y) with hA_def
  have hAS : A ⊆ S := filter_subset _ _
  have hxA : x ∈ A := mem_filter.2 ⟨hx1.1, fun h => hxy2 h.2⟩
  have hyA : y ∈ A := mem_filter.2 ⟨hy2.1, fun h => hyx1 h.1⟩
  have hcA : A.card ≤ n := by
    have : A.card < S.card :=
      card_lt_card (filter_ssubset.2 ⟨z₀, hz₀, fun h => h ⟨hz₁, hz₂⟩⟩)
    omega
  have hA1 : A.image ρ₁ = S.image ρ₁ := by
    apply Subset.antisymm (image_subset_image hAS)
    intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
    by_cases hp : ρ₁ w = ρ₁ x ∧ ρ₂ w = ρ₂ y
    · exact mem_image.2 ⟨x, hxA, hp.1.symm⟩
    · exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hp⟩, rfl⟩
  have hA2 : A.image ρ₂ = S.image ρ₂ := by
    apply Subset.antisymm (image_subset_image hAS)
    intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
    by_cases hp : ρ₁ w = ρ₁ x ∧ ρ₂ w = ρ₂ y
    · exact mem_image.2 ⟨y, hyA, hp.2.symm⟩
    · exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hp⟩, rfl⟩
  have hm := hsel A hAS ⟨x, hxA⟩ hcA
  exact (mem_filter.1 hm).2 ⟨(hx1.2 A hAS hcA hA1).symm, (hy2.2 A hAS hcA hA2).symm⟩

/-- A subset of `S` with the same image as `S` and with at most as many points as the image. -/
theorem exists_transversal (S : Finset α) (ρ : α → α) :
    ∃ A ⊆ S, A.image ρ = S.image ρ ∧ A.card ≤ (S.image ρ).card := by
  classical
  have hch : ∀ v ∈ S.image ρ, ∃ w ∈ S, ρ w = v := fun v hv => mem_image.1 hv
  choose! c hcS hcρ using hch
  refine ⟨(S.image ρ).image c, ?_, ?_, card_image_le⟩
  · intro w hw
    obtain ⟨v, hv, rfl⟩ := mem_image.1 hw
    exact hcS v hv
  · rw [image_image]
    apply Subset.antisymm
    · intro v hv
      obtain ⟨u, hu, rfl⟩ := mem_image.1 hv
      simpa [Function.comp, hcρ u hu] using hu
    · intro v hv
      exact mem_image.2 ⟨v, hv, hcρ v hv⟩

/-- Every contraction has a target. -/
theorem exists_target (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ : α → α}
    (h : IsContraction sel n S ρ) : ∃ z, IsTarget sel n S ρ z := by
  have hSne : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨A, hAS, hAi, hAc⟩ := exists_transversal S ρ
  have hAne := nonempty_of_image_eq hSne hAi
  have hAc' : A.card ≤ n := hAc.trans h.1
  refine ⟨sel A, hAS (hsel A hAS hAne hAc'), fun B hBS hBc hBi => ?_⟩
  exact h.2 A hAS B hBS hAne (nonempty_of_image_eq hSne hBi) hAc' hBc (hAi.trans hBi.symm)

/-- Some point of `S` is a target of every contraction. -/
theorem exists_adm (hn : 1 ≤ n) (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) : (adm sel n S).Nonempty := by
  classical
  have hSne : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨x₀, hx₀⟩ := hSne
  let tgt : (α → α) → Finset α := fun ρ => S.filter (IsTarget sel n S ρ)
  have hP : ∃ k, ∃ ρ, IsContraction sel n S ρ ∧ (tgt ρ).card = k := by
    refine ⟨_, fun _ => x₀, ⟨?_, fun A _ B _ hA hB _ _ _ => rfl⟩, rfl⟩
    calc (S.image fun _ => x₀).card ≤ ({x₀} : Finset α).card :=
          card_le_card fun v hv => by
            obtain ⟨w, -, rfl⟩ := mem_image.1 hv; exact mem_singleton_self _
      _ ≤ n := by simpa using hn
  obtain ⟨ρ₀, hρ₀, hk⟩ := Nat.find_spec hP
  obtain ⟨z, hz⟩ := exists_target hS hsel hρ₀
  refine ⟨z, mem_adm.2 ⟨hz.1, fun ρ hρ => ?_⟩⟩
  rcases target_nested hS hsel hρ₀ hρ with h | h
  · exact h z hz
  · have hsub : tgt ρ ⊆ tgt ρ₀ := fun w hw =>
      mem_filter.2 ⟨(mem_filter.1 hw).1, h w (mem_filter.1 hw).2⟩
    have hle : (tgt ρ₀).card ≤ (tgt ρ).card := hk ▸ Nat.find_min' hP ⟨ρ, hρ, rfl⟩
    have heq := eq_of_subset_of_card_le hsub hle
    have hz' : z ∈ tgt ρ₀ := mem_filter.2 ⟨hz.1, hz⟩
    rw [← heq] at hz'
    exact (mem_filter.1 hz').2

/-- Transport of common targets along a bijection `S' → S` compatible with `sel`. -/
theorem map_mem_adm {S' : Finset α} {ρ : α → α} (hinj : Set.InjOn ρ S')
    (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ)) {z : α}
    (hz : z ∈ adm sel n S') : ρ z ∈ adm sel n S := by
  classical
  obtain ⟨hzS', hz⟩ := mem_adm.1 hz
  have hzS : ρ z ∈ S := himg ▸ mem_image_of_mem ρ hzS'
  refine mem_adm.2 ⟨hzS, fun κ hκ => ⟨hzS, ?_⟩⟩
  have himg' : ∀ A' ⊆ S', A'.image ρ ⊆ S := fun A' hA' => himg ▸ image_subset_image hA'
  have hcomp : IsContraction sel n S' (κ ∘ ρ) := by
    refine ⟨by rw [← image_image, himg]; exact hκ.1, ?_⟩
    intro A' hA' B' hB' hA'ne hB'ne hA'c hB'c hi
    rw [← image_image, ← image_image (s := B')] at hi
    have := hκ.2 _ (himg' A' hA') _ (himg' B' hB') (hA'ne.image ρ) (hB'ne.image ρ)
      (card_image_le.trans hA'c) (card_image_le.trans hB'c) hi
    simp only [Function.comp, hhom A' hA' hA'ne hA'c, hhom B' hB' hB'ne hB'c]
    exact this
  intro A hAS hAc hAi
  set A' := S'.filter fun w => ρ w ∈ A with hA'_def
  have hA'S : A' ⊆ S' := filter_subset _ _
  have hA'i : A'.image ρ = A := by
    apply Subset.antisymm
    · intro v hv
      obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
      exact (mem_filter.1 hw).2
    · intro v hv
      have : v ∈ S'.image ρ := himg ▸ hAS hv
      obtain ⟨w, hw, rfl⟩ := mem_image.1 this
      exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hv⟩, rfl⟩
  have hA'c : A'.card ≤ n := by
    rw [← card_image_of_injOn (hinj.mono (coe_subset.2 hA'S)), hA'i]; exact hAc
  have hSne : S.Nonempty := ⟨_, hzS⟩
  have hAne : A.Nonempty := nonempty_of_image_eq hSne hAi
  have hA'ne : A'.Nonempty := by
    rw [← image_nonempty (f := ρ), hA'i]; exact hAne
  have hA'i' : A'.image (κ ∘ ρ) = S'.image (κ ∘ ρ) := by
    rw [← image_image, ← image_image, hA'i, himg, hAi]
  have := (hz _ hcomp).2 A' hA'S hA'c hA'i'
  simp only [Function.comp] at this
  rw [this, hhom A' hA'S hA'ne hA'c, hA'i]

/-- The common targets correspond under a bijection `S' → S` compatible with `sel`. -/
theorem image_adm {S' : Finset α} {ρ : α → α} (hinj : Set.InjOn ρ S')
    (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ))
    (hsel : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → sel A ∈ A) :
    (adm sel n S').image ρ = adm sel n S := by
  classical
  apply Subset.antisymm
  · intro v hv
    obtain ⟨z, hz, rfl⟩ := mem_image.1 hv
    exact map_mem_adm hinj himg hhom hz
  · -- the inverse bijection
    intro v₀ hv₀
    have : Nonempty α := ⟨v₀⟩
    set σ := Function.invFunOn ρ (S' : Set α) with hσ
    have hmapsS : ∀ v ∈ S, σ v ∈ S' ∧ ρ (σ v) = v := by
      intro v hv
      have : v ∈ ρ '' (S' : Set α) := by
        rw [← coe_image, himg]; exact hv
      exact ⟨Function.invFunOn_mem this, Function.invFunOn_eq this⟩
    have hσρ : ∀ w ∈ S', σ (ρ w) = w := fun w hw => hinj.leftInvOn_invFunOn hw
    have hinjσ : Set.InjOn σ S := fun v hv w hw h => by
      rw [← (hmapsS v hv).2, ← (hmapsS w hw).2, h]
    have himgσ : S.image σ = S' := by
      apply Subset.antisymm
      · intro w hw
        obtain ⟨v, hv, rfl⟩ := mem_image.1 hw
        exact (hmapsS v hv).1
      · intro w hw
        exact mem_image.2 ⟨ρ w, himg ▸ mem_image_of_mem ρ hw, hσρ w hw⟩
    have hσS' : ∀ A ⊆ S, A.image σ ⊆ S' := fun A hA => himgσ ▸ image_subset_image hA
    have hρσ : ∀ A ⊆ S, (A.image σ).image ρ = A := by
      intro A hA
      rw [image_image]
      conv_rhs => rw [← image_id (s := A)]
      exact image_congr fun v hv => (hmapsS v (hA hv)).2
    have hhomσ : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → σ (sel A) = sel (A.image σ) := by
      intro A hA hAne hAc
      have h1 := hhom (A.image σ) (hσS' A hA) (hAne.image σ) (card_image_le.trans hAc)
      rw [hρσ A hA] at h1
      rw [← h1, hσρ _ (hσS' A hA (hsel _ (hσS' A hA) (hAne.image σ)
        (card_image_le.trans hAc)))]
    have hvS := adm_subset sel n S hv₀
    exact mem_image.2 ⟨σ v₀, map_mem_adm hinjσ himgσ hhomσ hv₀, (hmapsS v₀ hvS).2⟩

/-- The point chosen in `S`: the default `d` when every point of `S` is a common target,
and otherwise `sel` of the common targets. -/
def pick (sel : Finset α → α) (n : ℕ) (S : Finset α) (d : α) : α :=
  if adm sel n S = S then d else sel (adm sel n S)

/-- The chosen point is a common target. -/
theorem pick_mem_adm (hn : 1 ≤ n) (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {d : α} (hd : d ∈ S) :
    pick sel n S d ∈ adm sel n S := by
  unfold pick
  split_ifs with h
  · rw [h]; exact hd
  · have hsub : adm sel n S ⊂ S := ssubset_of_subset_of_ne (adm_subset _ _ _) h
    have hc := card_lt_card hsub
    exact hsel _ (adm_subset _ _ _) (exists_adm hn hS hsel) (by omega)

/-- The choice is transported along a bijection `S' → S` compatible with `sel`. -/
theorem pick_map (hn : 1 ≤ n) {S' : Finset α} {ρ : α → α} (hS' : S'.card = n + 1)
    (hinj : Set.InjOn ρ S') (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ))
    (hsel : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → sel A ∈ A) (d : α) :
    ρ (pick sel n S' d) = pick sel n S (ρ d) := by
  have hadm := image_adm hinj himg hhom hsel
  have hiff : adm sel n S' = S' ↔ adm sel n S = S := by
    constructor
    · intro h; rw [← hadm, h, himg]
    · intro h
      apply eq_of_subset_of_card_le (adm_subset _ _ _)
      rw [← card_image_of_injOn (hinj.mono (coe_subset.2 (adm_subset _ _ _))), hadm, h,
        ← himg]
      exact (card_image_of_injOn hinj).ge
  unfold pick
  split_ifs with h h'
  · rfl
  · exact absurd (hiff.1 h) h'
  · exact absurd (hiff.2 ‹adm sel n S = S›) h
  · have hsub : adm sel n S' ⊂ S' := ssubset_of_subset_of_ne (adm_subset _ _ _) h
    have hc := card_lt_card hsub
    have hne : (adm sel n S').Nonempty := exists_adm hn hS' hsel
    rw [hhom _ (adm_subset _ _ _) hne (by omega), hadm]

end TopologyByExample.OpenProblems.Solutions.TbeOp2893

end
end _Consolidated_003

-- Source: TbeOp3062/FreeSets.lean
section _Consolidated_004

/-!
# Countably many free sets for a finite set mapping

A *set mapping* on a set `ι` assigns to each `a : ι` a set `A a` with `a ∉ A a`; a set `H` is
*free* if no element of `H` lies in `A a` for some `a ∈ H`. For set mappings with finite values,
`ι` is the union of countably many free sets (a special case of a theorem of G. Fodor). In the
language of colourings: there is `c : ι → ℕ` with `c b ≠ c a` whenever `b ∈ A a`
(`exists_coloring`).

The proof here is the standard compactness argument. On a finite set, the vertices with
`#(A a) = k` span a graph oriented with out-degrees at most `k`, which has a vertex of
in-degree at most `k`; removing it and colouring greedily gives a colouring with colours at most
`2k` (`exists_finite_coloring`). Rado's selection lemma (`Finset.rado_selection`) glues these
finite colourings, and pairing the colour with `#(A a)` separates vertices of different
out-degree.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

variable {ι : Type*}

/-- The colouring condition on a finite set, restricted to vertices of equal out-degree. -/
private def GoodOn (A : ι → Finset ι) (s : Finset ι) (g : ι → ℕ) : Prop :=
  (∀ a, g a ≤ 2 * (A a).card) ∧
    ∀ a ∈ s, ∀ b ∈ s, b ∈ A a → (A a).card = (A b).card → g a ≠ g b

/-- A finite set has a vertex whose in-degree, counted among vertices of the same out-degree,
is at most its out-degree. -/
private theorem exists_low_indegree [DecidableEq ι] (A : ι → Finset ι) (s : Finset ι)
    (hs : s.Nonempty) :
    ∃ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card ≤ (A v).card := by
  classical
  have key : ∑ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card ≤
      ∑ v ∈ s, (A v).card := by
    calc ∑ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card
        = ∑ v ∈ s, ∑ u ∈ s, if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0 := by
          simp only [Finset.card_filter]
      _ = ∑ u ∈ s, ∑ v ∈ s, if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0 :=
          Finset.sum_comm
      _ ≤ ∑ u ∈ s, (A u).card := by
          refine Finset.sum_le_sum fun u _ => ?_
          calc ∑ v ∈ s, (if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0)
              ≤ ∑ v ∈ s, (if v ∈ A u then 1 else 0) :=
                Finset.sum_le_sum fun v _ => by split_ifs <;> simp_all
            _ = (s.filter (· ∈ A u)).card := by simp [Finset.card_filter]
            _ ≤ (A u).card := Finset.card_le_card fun v hv => (Finset.mem_filter.1 hv).2
  obtain ⟨v, hv, h⟩ := Finset.exists_le_of_sum_le hs key
  exact ⟨v, hv, h⟩

private theorem exists_good (A : ι → Finset ι) (hA : ∀ a, a ∉ A a) :
    ∀ s : Finset ι, ∃ g, GoodOn A s g := by
  classical
  intro s
  induction s using Finset.strongInduction with
  | H s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hs
    · exact ⟨fun _ => 0, fun _ => Nat.zero_le _, by simp⟩
    obtain ⟨v, hv, hin⟩ := exists_low_indegree A s hs
    obtain ⟨g, hgb, hg⟩ := ih (s.erase v) (Finset.erase_ssubset hv)
    set k := (A v).card
    let N := (s.erase v).filter fun u => (u ∈ A v ∨ v ∈ A u) ∧ (A u).card = k
    have hN : N.card ≤ 2 * k := by
      have hsub : N ⊆ (A v) ∪ (s.filter fun u => v ∈ A u ∧ (A u).card = k) := by
        intro u hu
        obtain ⟨hu, h1 | h1, h2⟩ := Finset.mem_filter.1 hu
        · exact Finset.mem_union_left _ h1
        · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨Finset.mem_of_mem_erase hu, h1, h2⟩)
      calc N.card ≤ _ := Finset.card_le_card hsub
        _ ≤ (A v).card + _ := Finset.card_union_le _ _
        _ ≤ k + k := Nat.add_le_add_left hin _
        _ = 2 * k := by omega
    obtain ⟨c, hc, hcN⟩ : ∃ c ∈ Finset.range (2 * k + 1), c ∉ N.image g := by
      apply Finset.exists_mem_notMem_of_card_lt_card
      calc (N.image g).card ≤ N.card := Finset.card_image_le
        _ < 2 * k + 1 := by omega
        _ = _ := (Finset.card_range _).symm
    refine ⟨Function.update g v c, fun a => ?_, ?_⟩
    · by_cases h : a = v
      · subst h; simpa [k, Nat.lt_succ_iff] using hc
      · simpa [h] using hgb a
    · intro a ha b hb hab hcard
      have hne : a ≠ b := fun h => hA a (h ▸ hab)
      by_cases hav : a = v
      · subst hav
        have hbv : b ≠ a := Ne.symm hne
        have hbN : b ∈ N := Finset.mem_filter.2
          ⟨Finset.mem_erase.2 ⟨hbv, hb⟩, Or.inl hab, hcard.symm⟩
        simp only [Function.update_self, Function.update_of_ne hbv]
        exact fun h => hcN (Finset.mem_image.2 ⟨b, hbN, h.symm⟩)
      · by_cases hbv : b = v
        · subst hbv
          have haN : a ∈ N := Finset.mem_filter.2
            ⟨Finset.mem_erase.2 ⟨hav, ha⟩, Or.inr hab, hcard⟩
          simp only [Function.update_self, Function.update_of_ne hav]
          exact fun h => hcN (Finset.mem_image.2 ⟨a, haN, h⟩)
        · simp only [Function.update_of_ne hav, Function.update_of_ne hbv]
          exact hg a (Finset.mem_erase.2 ⟨hav, ha⟩) b (Finset.mem_erase.2 ⟨hbv, hb⟩) hab hcard

/-- A finite set mapping has a colouring by natural numbers in which no point has the colour of
a point of its image: equivalently, its domain is a countable union of free sets. -/
theorem exists_coloring (A : ι → Finset ι) (hA : ∀ a, a ∉ A a) :
    ∃ c : ι → ℕ, ∀ a, ∀ b ∈ A a, c b ≠ c a := by
  classical
  have h := exists_good A hA
  choose g hg using h
  let g' : Finset ι → (a : ι) → Fin (2 * (A a).card + 1) :=
    fun s a => ⟨g s a, Nat.lt_succ_of_le ((hg s).1 a)⟩
  have : ∀ a, Finite (Fin (2 * (A a).card + 1)) := fun _ => Finite.of_fintype _
  obtain ⟨χ, hχ⟩ := Finset.rado_selection g'
  refine ⟨fun a => Nat.pair (A a).card (χ a), fun a b hb h => ?_⟩
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 h
  obtain ⟨t, hst, ht⟩ := hχ {a, b}
  have ha := ht a (by simp)
  have hb' := ht b (by simp)
  refine (hg t).2 a (hst (by simp)) b (hst (by simp)) hb h1.symm ?_
  have := congrArg Fin.val ha
  have := congrArg Fin.val hb'
  simp only [g'] at *
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp3062

end
end _Consolidated_004

-- Source: TbeOp3101/MichaelSpace.lean
section _Consolidated_005

/-!
# A Michael-type space over a family of functions `ℕ → ℕ`

Let `S` be a family of functions `ℕ → ℕ`, viewed inside the compact metrizable space
`K = ℕ → ℕ∞` through the coordinatewise inclusion `ℕ ⊆ ℕ∞`. The space `MichaelSpace S` has as
points the functions in `K` taking the value `⊤` somewhere, together with the points of `S`; its
topology is generated by the subspace topology from `K` and the singletons of the points of `S`.
So the points of `S` are isolated, and the other points keep their neighbourhoods from `K`. This
is the pattern of the general construction `TopologyByExample.Morita.MichaelType` (a space with
the points of a subset made isolated), applied here to a subspace of `K`.

The main result, `MichaelSpace.lindelofSpace`, says that this space is Lindelöf as soon as, for
every `g : ℕ → ℕ`, only countably many members of `S` lie pointwise below `g`. Indeed, countably
many open sets of `K` from the cover already cover the points taking the value `⊤`; what they
miss is a compact subset of `K` all of whose points are finite, hence lie below some `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3101

/-- The points `n ↦ σ n` of `ℕ → ℕ∞` given by the functions `σ ∈ S`. -/
def natPoints (S : Set (ℕ → ℕ)) : Set (ℕ → ℕ∞) := (fun σ n => (σ n : ℕ∞)) '' S

/-- The points of the Michael-type space: functions taking the value `⊤` somewhere, and the
points of `S`. -/
def michaelCarrier (S : Set (ℕ → ℕ)) : Set (ℕ → ℕ∞) := {y | ∃ n, y n = ⊤} ∪ natPoints S

/-- The Michael-type space over `S`: the set `michaelCarrier S`, with the topology generated by
the subspace topology and the singletons of the points of `S`. -/
def MichaelSpace (S : Set (ℕ → ℕ)) : Type := michaelCarrier S

namespace MichaelSpace

variable {S : Set (ℕ → ℕ)}

/-- The underlying point of `ℕ → ℕ∞`. -/
def val (y : MichaelSpace S) : ℕ → ℕ∞ := Subtype.val (p := (· ∈ michaelCarrier S)) y

/-- Build a point of the Michael-type space. -/
def mk (y : ℕ → ℕ∞) (hy : y ∈ michaelCarrier S) : MichaelSpace S := ⟨y, hy⟩

/-- The underlying point of `mk y hy` is `y`. -/
@[simp] theorem val_mk (y : ℕ → ℕ∞) (hy : y ∈ michaelCarrier S) : (mk y hy).val = y := rfl

/-- The underlying point of a point of `MichaelSpace S` lies in `michaelCarrier S`. -/
theorem val_mem (y : MichaelSpace S) : y.val ∈ michaelCarrier S :=
  Subtype.property (p := (· ∈ michaelCarrier S)) y

/-- Distinct points of `MichaelSpace S` have distinct underlying points. -/
theorem val_injective : Function.Injective (val (S := S)) :=
  Subtype.val_injective (p := (· ∈ michaelCarrier S))

/-- The singletons of the points of `S`, which generate the topology together with the subspace
topology. -/
def singletonOpens (S : Set (ℕ → ℕ)) : Set (Set (MichaelSpace S)) :=
  {s | ∃ y : MichaelSpace S, y.val ∈ natPoints S ∧ s = ({y} : Set (MichaelSpace S))}

/-- The topology of `MichaelSpace S`: the infimum of the topology induced from `ℕ → ℕ∞` and the
topology generated by the singletons of the points of `S`. -/
instance instTopologicalSpace : TopologicalSpace (MichaelSpace S) :=
  TopologicalSpace.induced (val (S := S)) inferInstance ⊓
    TopologicalSpace.generateFrom (singletonOpens S)

/-- Unfolding lemma for the topology of `MichaelSpace S`. -/
theorem topology_eq : (instTopologicalSpace : TopologicalSpace (MichaelSpace S)) =
    TopologicalSpace.induced (val (S := S)) inferInstance ⊓
      TopologicalSpace.generateFrom (singletonOpens S) := rfl

/-- The inclusion into `ℕ → ℕ∞` is continuous. -/
theorem continuous_val : Continuous (val (S := S)) :=
  continuous_iff_le_induced.2 (topology_eq ▸ inf_le_left)

/-- The points of `S` are isolated. -/
theorem isOpen_singleton {y : MichaelSpace S} (hy : y.val ∈ natPoints S) :
    IsOpen ({y} : Set (MichaelSpace S)) :=
  TopologicalSpace.le_def.1 (topology_eq ▸ inf_le_right) _
    (TopologicalSpace.isOpen_generateFrom_of_mem (g := singletonOpens S) ⟨y, hy, rfl⟩)

/-- At a point not coming from `S`, the neighbourhoods are those of the subspace topology. -/
theorem nhds_eq_comap {z : MichaelSpace S} (hz : z.val ∉ natPoints S) :
    𝓝 z = comap val (𝓝 z.val) := by
  have htop : (⨅ s ∈ {s : Set (MichaelSpace S) | z ∈ s ∧ s ∈ singletonOpens S}, 𝓟 s) = ⊤ := by
    refine iInf₂_eq_top.2 fun s hs => ?_
    obtain ⟨hzs, y, hy, rfl⟩ := hs
    rw [mem_singleton_iff.1 hzs] at hz
    exact absurd hy hz
  have h := @nhds_inf (MichaelSpace S) (TopologicalSpace.induced (val (S := S)) inferInstance)
    (TopologicalSpace.generateFrom (singletonOpens S)) z
  rw [nhds_induced, TopologicalSpace.nhds_generateFrom (g := singletonOpens S), htop,
    inf_top_eq] at h
  exact h

/-- The Michael-type space is Lindelöf when only countably many members of `S` lie below any
given function. -/
theorem lindelofSpace (hS : ∀ g : ℕ → ℕ, {σ ∈ S | ∀ n, σ n ≤ g n}.Countable) :
    LindelofSpace (MichaelSpace S) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hUo hcov => ?_⟩
  have hcov' : ∀ z : MichaelSpace S, ∃ i, z ∈ U i := fun z => mem_iUnion.1 (hcov (mem_univ z))
  choose i hi using hcov'
  have hW : ∀ z : MichaelSpace S, z.val ∉ natPoints S →
      ∃ W : Set (ℕ → ℕ∞), IsOpen W ∧ z.val ∈ W ∧ val ⁻¹' W ⊆ U (i z) := by
    intro z hz
    have hU : U (i z) ∈ 𝓝 z := (hUo _).mem_nhds (hi z)
    rw [nhds_eq_comap hz, mem_comap] at hU
    obtain ⟨t, ht, hsub⟩ := hU
    obtain ⟨W, hWt, hWo, hzW⟩ := mem_nhds_iff.1 ht
    exact ⟨W, hWo, hzW, (preimage_mono hWt).trans hsub⟩
  choose W hWo hzW hWU using hW
  let T : Set (ℕ → ℕ∞) := {y | ∃ n, y n = ⊤}
  have hTn : ∀ y ∈ T, y ∉ natPoints S := by
    rintro _ ⟨n, hn⟩ ⟨σ, -, rfl⟩
    exact ENat.natCast_ne_top _ hn
  have hT : T ⊆ ⋃ j : {z : MichaelSpace S // z.val ∉ natPoints S}, W j.val j.property := by
    intro y hy
    exact mem_iUnion.2 ⟨⟨mk y (Or.inl hy), hTn y hy⟩, hzW (mk y (Or.inl hy)) (hTn y hy)⟩
  obtain ⟨r, hr, hTr⟩ := (HereditarilyLindelofSpace.isLindelof T).elim_countable_subcover
    (fun j : {z : MichaelSpace S // z.val ∉ natPoints S} => W j.val j.property)
    (fun j => hWo j.val j.property) hT
  set Q : Set (ℕ → ℕ∞) := (⋃ j ∈ r, W j.val j.property)ᶜ with hQ
  have hQc : IsCompact Q :=
    (isClosed_compl_iff.2 (isOpen_biUnion fun j _ => hWo j.val j.property)).isCompact
  have hQT : ∀ y ∈ Q, ∀ n, y n ≠ ⊤ := fun y hy n hn => hy (hTr ⟨n, hn⟩)
  have hbound : ∀ n, ∃ m : ℕ, ∀ y ∈ Q, y n ≤ m := by
    intro n
    rcases Q.eq_empty_or_nonempty with he | hne
    · exact ⟨0, by simp [he]⟩
    obtain ⟨y, hyQ, hmax⟩ := hQc.exists_isMaxOn hne (continuous_apply n).continuousOn
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.1 (hQT y hyQ n)
    exact ⟨m, fun z hz => hm ▸ hmax hz⟩
  choose g hg using hbound
  let B : Set (MichaelSpace S) := {z | z.val ∈ Q}
  have hB : B.Countable := by
    refine (((hS g).image fun σ n => (σ n : ℕ∞)).preimage val_injective).mono ?_
    intro z hz
    rcases val_mem z with hzT | ⟨σ, hσ, hσz⟩
    · exact absurd hzT fun h => hTn _ h (by obtain ⟨n, hn⟩ := h; exact (hQT _ hz n hn).elim)
    · refine ⟨σ, ⟨hσ, fun n => ?_⟩, hσz⟩
      have := hg n _ hz
      rw [← hσz] at this
      simpa using this
  refine ⟨(fun j => i j.val) '' r ∪ i '' B, (hr.image _).union (hB.image _), fun z _ => ?_⟩
  by_cases hzQ : z.val ∈ Q
  · exact mem_biUnion (Or.inr (mem_image_of_mem i hzQ)) (hi z)
  · rw [hQ, notMem_compl_iff, mem_iUnion₂] at hzQ
    obtain ⟨j, hj, hzj⟩ := hzQ
    exact mem_biUnion (Or.inl (mem_image_of_mem _ hj)) (hWU j.val j.property hzj)

end MichaelSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3101

end
end _Consolidated_005

-- Source: TbeOp3116/BaireCopy.lean
section _Consolidated_006

/-!
# A closed copy of the Baire space in `c₀` with the pointwise topology

Let `c₀(ℕ × ℕ)` be the space of real functions on `ℕ × ℕ` tending to `0` along the cofinite filter,
with the topology of pointwise convergence. We give an explicit closed embedding of the Baire space
`ℕ → ℕ` into it: a sequence `α` goes to the function whose `n`-th row is `1 / (n + 1)` at the
places `m < α n` and `0` elsewhere. The image is closed because a pointwise limit of such
functions has rows of the form `1 / (n + 1)` times the indicator of an initial segment of `ℕ`, and
an infinite such row is incompatible with tending to `0`.

This is an explicit instance of Hurewicz's theorem that a non-`σ`-compact analytic space contains
a closed copy of the irrationals, the step used by Krupski and Marciszewski (arXiv:1503.04229,
proof of Proposition 5.4) for the function space of a convergent sequence; the explicit embedding
is the agents' own replacement for the appeal to Hurewicz's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

/-- The set of real functions on `ℕ × ℕ` tending to `0` along the cofinite filter. -/
def c0Set : Set (ℕ × ℕ → ℝ) := {x | Tendsto x cofinite (𝓝 0)}

/-- The space `c₀(ℕ × ℕ)` with the topology of pointwise convergence. -/
abbrev C0 : Type := ↥c0Set

/-- The height of the `n`-th row of the embedding, `1 / (n + 1)`. -/
noncomputable def coef (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The row heights are positive. -/
theorem coef_pos (n : ℕ) : 0 < coef n := by
  unfold coef; positivity

/-- The function attached to `α : ℕ → ℕ`: row `n` is `coef n` below `α n` and `0` elsewhere. -/
noncomputable def baireVec (α : ℕ → ℕ) : ℕ × ℕ → ℝ :=
  fun p => if p.2 < α p.1 then coef p.1 else 0

/-- The function attached to `α` tends to `0` along the cofinite filter. -/
theorem baireVec_mem (α : ℕ → ℕ) : baireVec α ∈ c0Set := by
  refine Metric.tendsto_nhds.2 fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  set B : ℕ := ∑ n ∈ Finset.range N, α n
  refine eventually_cofinite.2 ((Set.finite_Iio N).prod (Set.finite_Iio B) |>.subset ?_)
  rintro ⟨n, m⟩ hp
  simp only [mem_ofPred_eq, Real.dist_eq, sub_zero, not_lt, baireVec] at hp
  split_ifs at hp with hm
  · have hnN : n < N := by
      by_contra h
      have : coef n ≤ 1 / ((N : ℝ) + 1) := by
        unfold coef
        gcongr
        exact_mod_cast not_lt.1 h
      rw [abs_of_pos (coef_pos n)] at hp
      linarith
    refine ⟨hnN, ?_⟩
    have : α n ≤ B := Finset.single_le_sum (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.2 hnN)
    exact lt_of_lt_of_le hm this
  · simp at hp; linarith

/-- The embedding of the Baire space into `c₀(ℕ × ℕ)`. -/
noncomputable def baireEmb (α : ℕ → ℕ) : C0 := ⟨baireVec α, baireVec_mem α⟩

/-- `baireVec` is continuous for the product topologies. -/
theorem continuous_baireVec : Continuous baireVec := by
  refine continuous_pi fun p => ?_
  exact (continuous_of_discreteTopology (f := fun a : ℕ => if p.2 < a then coef p.1 else 0)).comp
    (continuous_apply p.1)

/-- Row `n` of `baireVec α` vanishes at the place `α n`. -/
theorem baireVec_apply_self (α : ℕ → ℕ) (n : ℕ) : baireVec α (n, α n) = 0 := by
  simp [baireVec]

private theorem eq_of_close {α β : ℕ → ℕ} {n : ℕ}
    (h1 : dist (baireVec β (n, α n)) (baireVec α (n, α n)) < coef n / 2)
    (h2 : dist (baireVec β (n, α n - 1)) (baireVec α (n, α n - 1)) < coef n / 2) :
    β n = α n := by
  have hc := coef_pos n
  rw [baireVec_apply_self, Real.dist_eq, sub_zero] at h1
  have hle : β n ≤ α n := by
    by_contra h
    have : baireVec β (n, α n) = coef n := by simp [baireVec, not_le.1 h]
    rw [this, abs_of_pos hc] at h1
    linarith
  rcases Nat.eq_zero_or_pos (α n) with h0 | hpos
  · omega
  · have hα : baireVec α (n, α n - 1) = coef n := by simp [baireVec]; omega
    rw [hα, Real.dist_eq] at h2
    have : α n - 1 < β n := by
      by_contra h
      have : baireVec β (n, α n - 1) = 0 := by simp [baireVec]; omega
      rw [this, zero_sub, abs_neg, abs_of_pos hc] at h2
      linarith
    omega

/-- `baireVec` is an inducing map. -/
theorem isInducing_baireVec : Topology.IsInducing baireVec := by
  refine Topology.isInducing_iff_nhds.2 fun α => le_antisymm
    (continuous_baireVec.tendsto α).le_comap ?_
  conv_rhs => rw [nhds_pi]
  rw [Filter.le_pi]
  intro n
  rw [nhds_discrete ℕ, tendsto_pure]
  have hc : 0 < coef n / 2 := by have := coef_pos n; positivity
  have e1 := Metric.tendsto_nhds.1 ((continuous_apply (n, α n)).tendsto (baireVec α)) _ hc
  have e2 := Metric.tendsto_nhds.1 ((continuous_apply (n, α n - 1)).tendsto (baireVec α)) _ hc
  exact ((e1.and e2).comap baireVec).mono fun β hβ => eq_of_close hβ.1 hβ.2

/-- `baireVec` is injective. -/
theorem baireVec_injective : Function.Injective baireVec :=
  isInducing_baireVec.injective

/-- The map `baireEmb` is a topological embedding. -/
theorem isEmbedding_baireEmb : Topology.IsEmbedding baireEmb := by
  refine ⟨?_, fun α β h => baireVec_injective (congrArg Subtype.val h)⟩
  exact (Topology.IsInducing.subtypeVal.of_comp_iff).1 isInducing_baireVec

/-- The rows of points of the image: `coef n` times the indicator of a down-closed set. -/
def goodSet : Set C0 :=
  ⋂ n : ℕ, ⋂ m : ℕ, ({x : C0 | x.val (n, m) = 0} ∪ {x | x.val (n, m) = coef n}) ∩
    ({x : C0 | x.val (n, m + 1) = 0} ∪ {x | x.val (n, m) = coef n})

/-- `goodSet` is closed in `c₀(ℕ × ℕ)`. -/
theorem isClosed_goodSet : IsClosed goodSet := by
  have hc : ∀ p : ℕ × ℕ, Continuous fun x : C0 => x.val p :=
    fun p => (continuous_apply p).comp continuous_subtypeVal
  refine isClosed_iInter fun n => isClosed_iInter fun m => ?_
  exact ((isClosed_eq (hc _) continuous_const).union (isClosed_eq (hc _) continuous_const)).inter
    ((isClosed_eq (hc _) continuous_const).union (isClosed_eq (hc _) continuous_const))

/-- The image of `baireEmb` is exactly `goodSet`. -/
theorem range_baireEmb : range baireEmb = goodSet := by
  ext x
  simp only [goodSet, mem_iInter, mem_inter_iff, mem_union, mem_ofPred_eq, mem_range]
  constructor
  · rintro ⟨α, rfl⟩ n m
    simp only [baireEmb, baireVec]
    refine ⟨by split_ifs <;> simp, ?_⟩
    by_cases h : m + 1 < α n
    · right; simp [show m < α n by omega]
    · left; simp [h]
  · intro hx
    have hrow : ∀ n, ∃ m, x.val (n, m) = 0 := by
      intro n
      by_contra! h
      have hall : ∀ m, x.val (n, m) = coef n := fun m => ((hx n m).1.resolve_left (h m))
      have hev := Metric.tendsto_nhds.1 x.property (coef n) (coef_pos n)
      have hfin := eventually_cofinite.1 hev
      apply (Set.infinite_of_injective_forall_mem (f := fun m : ℕ => (n, m))
        (fun a b h => by simpa using h) _) hfin
      intro m
      simp [hall m, abs_of_pos (coef_pos n)]
    classical
    let α : ℕ → ℕ := fun n => Nat.find (hrow n)
    refine ⟨α, Subtype.ext (funext fun ⟨n, m⟩ => ?_)⟩
    simp only [baireEmb, baireVec]
    split_ifs with hm
    · exact ((hx n m).1.resolve_left (Nat.find_min (hrow n) hm)).symm
    · have hz : ∀ k, α n ≤ k → x.val (n, k) = 0 := by
        intro k hk
        induction k, hk using Nat.le_induction with
        | base => exact Nat.find_spec (hrow n)
        | succ k _ ih =>
          refine (hx n k).2.resolve_right fun h => ?_
          rw [ih] at h
          exact (coef_pos n).ne h
      exact (hz m (not_lt.1 hm)).symm

/-- The Baire space embeds as a closed subspace of `c₀(ℕ × ℕ)`. -/
theorem isClosedEmbedding_baireEmb : Topology.IsClosedEmbedding baireEmb :=
  ⟨isEmbedding_baireEmb, by rw [range_baireEmb]; exact isClosed_goodSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end
end _Consolidated_006

-- Source: TbeOp3116/Dugundji.lean
section _Consolidated_007

/-!
# Dugundji extension theorem (normed-space values)

Let `A` be a closed subset of a metrizable space `M` and let `g : A → E` be a continuous map into
a real normed space. Then `g` extends to a continuous map `M → E`.

The proof is the standard one. Fix a compatible metric on `M` and put `U = Aᶜ`. For a point `i`
of `U` let `r i` be its (positive) distance to `A`. The balls of radius `r i / 4` about the points
of `U` cover `U`, and `U`, being a metric space, is paracompact and normal, so it carries a
partition of unity `ρ` subordinate to this cover. For each `i` choose a point `a i ∈ A` with
`dist i (a i) < 2 r i`, and define the extension off `A` by `y ↦ ∑ ρ i y • g (a i)`. This is
continuous on the open set `U`. At a point `x ∈ A`, any index `i` with `ρ i y ≠ 0` satisfies
`dist (a i) x < 4 dist y x`, so near `x` the extension is a convex combination of values of `g`
at points of `A` close to `x`, hence close to `g x`.

## Main results

* `exists_continuous_extension_of_isClosed_of_metricSpace`: the theorem for a metric space.
* `exists_continuous_extension_of_isClosed`: the theorem for a metrizable space.

## References

* J. Dugundji, *An extension of Tietze's theorem*, Pacific J. Math. 1 (1951), 353–367. (The
  standard proof is formalized here; the paper itself was not consulted for this file.)

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3116

private theorem exists_extension_of_nonempty {M E : Type*} [MetricSpace M]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M} (hA : IsClosed A) (hne : A.Nonempty)
    (g : A → E) (hg : Continuous g) : ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  classical
  have hUo : IsOpen (Aᶜ : Set M) := hA.isOpen_compl
  have hr : ∀ i : ↥(Aᶜ : Set M), 0 < infDist (i : M) A := fun i =>
    (hA.notMem_iff_infDist_pos hne).1 i.property
  let V : ↥(Aᶜ : Set M) → Set ↥(Aᶜ : Set M) :=
    fun i => {y | dist (y : M) i < infDist (i : M) A / 4}
  have hVo : ∀ i, IsOpen (V i) := fun i =>
    isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
  have hcov : (univ : Set ↥(Aᶜ : Set M)) ⊆ ⋃ i, V i := fun y _ =>
    mem_iUnion.2 ⟨y, by simp [V, hr y]⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ V hVo hcov
  have ha : ∀ i : ↥(Aᶜ : Set M), ∃ a ∈ A, dist (i : M) a < 2 * infDist (i : M) A := fun i =>
    (infDist_lt_iff hne).1 (by linarith [hr i])
  choose a haA hadist using ha
  let F : ↥(Aᶜ : Set M) → E := fun y => ∑ᶠ i, ρ i y • g ⟨a i, haA i⟩
  have hF : Continuous F := ρ.continuous_finsum_smul fun _ _ _ => continuousAt_const
  let G : M → E := fun x => if h : x ∈ A then g ⟨x, h⟩ else F ⟨x, h⟩
  refine ⟨G, ?_, fun x => by simp [G, x.property]⟩
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x ∈ A
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨δ, hδ, hδg⟩ := Metric.continuous_iff.1 hg ⟨x, hx⟩ (ε / 2) (half_pos hε)
    refine ⟨δ / 4, by positivity, ?_⟩
    intro y hy
    have hGx : G x = g ⟨x, hx⟩ := dite_eq_left hx
    rw [hGx]
    by_cases hyA : y ∈ A
    · have hGy : G y = g ⟨y, hyA⟩ := dite_eq_left hyA
      rw [hGy]
      refine (hδg ⟨y, hyA⟩ ?_).trans (half_lt_self hε)
      rw [Subtype.dist_eq]
      linarith [dist_nonneg (x := y) (y := x)]
    · have hGy : G y = F ⟨y, hyA⟩ := dite_eq_right hyA
      rw [hGy]
      refine lt_of_le_of_lt ?_ (half_lt_self hε)
      set y' : ↥(Aᶜ : Set M) := ⟨y, hyA⟩ with hy'
      have hfin := ρ.locallyFinite.point_finite y'
      have hsubρ : (Function.support fun i => ρ i y') ⊆ (hfin.toFinset : Set _) := by
        intro i hi
        simpa using hi
      have hsub : ∀ v : ↥(Aᶜ : Set M) → E,
          (Function.support fun i => ρ i y' • v i) ⊆ (hfin.toFinset : Set _) := by
        intro v i hi
        exact hsubρ (left_ne_zero_of_smul hi)
      have hsum1 : ∑ i ∈ hfin.toFinset, ρ i y' = 1 := by
        rw [← finsum_eq_sum_of_support_subset _ hsubρ]
        exact ρ.sum_eq_one (mem_univ _)
      have hFy : F y' = ∑ i ∈ hfin.toFinset, ρ i y' • g ⟨a i, haA i⟩ :=
        finsum_eq_sum_of_support_subset _ (hsub _)
      have hgx : g ⟨x, hx⟩ = ∑ i ∈ hfin.toFinset, ρ i y' • g ⟨x, hx⟩ := by
        rw [← Finset.sum_smul, hsum1, one_smul]
      have hterm : ∀ i ∈ hfin.toFinset,
          ‖ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ ≤ ρ i y' * (ε / 2) := by
        intro i _
        rw [norm_smul, Real.norm_of_nonneg (ρ.nonneg i y')]
        rcases eq_or_ne (ρ i y') 0 with h0 | h0
        · simp [h0]
        refine mul_le_mul_of_nonneg_left ?_ (ρ.nonneg i y')
        have hyV : y' ∈ V i := hρ i (subset_tsupport _ h0)
        have hyi : dist y (i : M) < infDist (i : M) A / 4 := hyV
        have hri : infDist (i : M) A ≤ dist (i : M) x := infDist_le_dist_of_mem hx
        have h1 := dist_triangle (i : M) y x
        have h2 := dist_triangle (a i) (i : M) x
        have h3 := hadist i
        rw [dist_comm (i : M) y] at h1
        rw [dist_comm (a i) (i : M)] at h2
        have hlt : dist (a i) x < δ := by linarith
        have := hδg ⟨a i, haA i⟩ (by rw [Subtype.dist_eq]; exact hlt)
        rw [dist_eq_norm] at this
        exact this.le
      calc dist (F y') (g ⟨x, hx⟩)
          = ‖∑ i ∈ hfin.toFinset, ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ := by
            rw [dist_eq_norm, hFy]
            conv_lhs => rw [hgx]
            simp only [smul_sub, Finset.sum_sub_distrib]
        _ ≤ ∑ i ∈ hfin.toFinset, ‖ρ i y' • (g ⟨a i, haA i⟩ - g ⟨x, hx⟩)‖ := norm_sum_le _ _
        _ ≤ ∑ i ∈ hfin.toFinset, ρ i y' * (ε / 2) := Finset.sum_le_sum hterm
        _ = ε / 2 := by rw [← Finset.sum_mul, hsum1, one_mul]
  · have hon : ContinuousOn G (Aᶜ : Set M) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hF using 1
      funext y
      exact dite_eq_right y.property
    exact hon.continuousAt (hUo.mem_nhds hx)

/-- **Dugundji extension theorem** for a metric space: a continuous map from a closed subset of
a metric space into a real normed space extends to a continuous map on the whole space. -/
theorem exists_continuous_extension_of_isClosed_of_metricSpace {M E : Type*} [MetricSpace M]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M} (hA : IsClosed A) (g : A → E)
    (hg : Continuous g) : ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  rcases A.eq_empty_or_nonempty with h | h
  · exact ⟨0, continuous_const, fun a => absurd a.property (by simp [h])⟩
  · exact exists_extension_of_nonempty hA h g hg

/-- **Dugundji extension theorem**: a continuous map from a closed subset of a metrizable space
into a real normed space extends to a continuous map on the whole space. -/
theorem exists_continuous_extension_of_isClosed {M E : Type*} [TopologicalSpace M]
    [TopologicalSpace.MetrizableSpace M] [NormedAddCommGroup E] [NormedSpace ℝ E] {A : Set M}
    (hA : IsClosed A) (g : A → E) (hg : Continuous g) :
    ∃ G : M → E, Continuous G ∧ ∀ a : A, G a = g a := by
  let := TopologicalSpace.metrizableSpaceMetric M
  exact exists_continuous_extension_of_isClosed_of_metricSpace hA g hg

end TopologyByExample.OpenProblems.Solutions.TbeOp3116

end
end _Consolidated_007

-- Source: TbeOp3187/Kernel.lean
section _Consolidated_008

/-!
# Condensation points of an uncountable first-countable compactum

A point of a space `X` is a *condensation point* if none of its neighbourhoods is countable. For
an uncountable compact Hausdorff first-countable space `X` the set of condensation points is
nonempty (`condensationPoints_nonempty`, which needs only compactness) and has no isolated points
in itself (`exists_mem_condensationPoints_ne`): every neighbourhood of a condensation point `x`
contains a condensation point other than `x`.

For the second fact: if a closed neighbourhood `C` of `x` contained no condensation point but
`x`, then removing from `C` the members of a countable neighbourhood base at `x` would leave
compact sets of non-condensation points, each countable, and `C` would be countable. Mathlib's
perfect-kernel results assume second countability, which is not available here. The argument is
the agents' own write-up; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3187

variable {X : Type*} [TopologicalSpace X]

/-- The condensation points of `X`: the points none of whose neighbourhoods is countable. -/
def condensationPoints (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ U ∈ 𝓝 x, ¬ U.Countable}

/-- A compact set all of whose points have a countable neighbourhood is countable. -/
theorem countable_of_isCompact_of_forall_nhds {K : Set X} (hK : IsCompact K)
    (h : ∀ y ∈ K, ∃ N ∈ 𝓝 y, N.Countable) : K.Countable := by
  choose! N hN hNc using h
  obtain ⟨t, htK, hcov⟩ := hK.elim_nhds_subcover N hN
  exact (t.countable_toSet.biUnion fun y hy ↦ hNc y (htK y hy)).mono hcov

/-- An uncountable compact space has a condensation point. -/
theorem condensationPoints_nonempty [CompactSpace X] (hX : ¬ Countable X) :
    (condensationPoints X).Nonempty := by
  by_contra h
  apply hX
  rw [← Set.countable_univ_iff]
  refine countable_of_isCompact_of_forall_nhds isCompact_univ fun x _ ↦ ?_
  by_contra hx
  push Not at hx
  exact h ⟨x, fun U hU hUc ↦ hx U hU hUc⟩

/-- In a compact Hausdorff first-countable space, every neighbourhood of a condensation point `x`
contains a condensation point other than `x`. -/
theorem exists_mem_condensationPoints_ne [CompactSpace X] [T2Space X] [FirstCountableTopology X]
    {x : X} (hx : x ∈ condensationPoints X) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ y ∈ U ∩ condensationPoints X, y ≠ x := by
  by_contra! h
  obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hcount : ∀ n, (C \ interior (V n)).Countable := by
    intro n
    refine countable_of_isCompact_of_forall_nhds (hCc.sdiff isOpen_interior).isCompact
      fun y hy ↦ ?_
    have hyx : y ≠ x := by
      rintro rfl
      exact hy.2 (mem_interior_iff_mem_nhds.2 (hV.mem n))
    have hyc : y ∉ condensationPoints X := fun hyc ↦ hyx (h y ⟨hCU hy.1, hyc⟩)
    simp only [condensationPoints, mem_ofPred_eq, not_forall, not_not] at hyc
    obtain ⟨N, hN, hNc⟩ := hyc
    exact ⟨N, hN, hNc⟩
  have hsub : C ⊆ insert x (⋃ n, C \ interior (V n)) := by
    intro y hy
    by_cases hyx : y = x
    · exact Or.inl hyx
    · right
      obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 (isOpen_compl_singleton.mem_nhds (Ne.symm hyx))
      exact mem_iUnion.2 ⟨n, hy, fun hy' ↦ hn (interior_subset hy') rfl⟩
  exact hx C hC (((countable_iUnion hcount).insert x).mono hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp3187

end
end _Consolidated_008

-- Source: TbeOp3190/Code.lean
section _Consolidated_009

/-!
# Codes for condensations of `C_p(X)`, `X ⊆ ℝ`

A *code* consists of a sequence `d` of reals, a sequence `W` of open subsets of `ℝ^ℕ` (each given
as a union of rational boxes), and a Borel subset `S` of the Cantor space `ℕ → Bool`. The code
encodes a point `z : ℕ → ℝ` by the sequence of truth values of `z ∈ W k`. For `A ⊆ ℝ`, the traces
of `A` are the sequences `h ∘ d` with `h` continuous on `A`; the code is *good* for `A` if the
encoding is injective on the traces of `A` and maps them onto `S`.

There are at most continuum many codes (`cardinal_code_le`). A condensation of `C_p(X)` onto a
Hausdorff `σ`-compact space yields a good code for `X`; the construction of `X` defeats every
code.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- The open box of `ℝ^ℕ` cut out by finitely many rational constraints `p < z n < q`. -/
def ratBox (b : Finset (ℕ × ℚ × ℚ)) : Set (ℕ → ℝ) :=
  {z | ∀ t ∈ b, ((t.2.1 : ℚ) : ℝ) < z t.1 ∧ z t.1 < ((t.2.2 : ℚ) : ℝ)}

/-- A code: a sequence of reals, a sequence of unions of rational boxes, and a Borel subset of
the Cantor space. -/
structure Code where
  /-- The sequence of points at which functions are evaluated. -/
  d : ℕ → ℝ
  /-- The `k`-th open set, as a family of rational boxes. -/
  W : ℕ → Set (Finset (ℕ × ℚ × ℚ))
  /-- The target set in the Cantor space. -/
  S : Set (ℕ → Bool)
  /-- The target set is Borel. -/
  measurableSet_S : MeasurableSet S

namespace Code

/-- The `k`-th open set of a code, as a subset of `ℝ^ℕ`. -/
def set (c : Code) (k : ℕ) : Set (ℕ → ℝ) := ⋃ b ∈ c.W k, ratBox b

open Classical in
/-- The encoding of a point of `ℝ^ℕ` by the membership pattern in the sets of a code. -/
def enc (c : Code) (z : ℕ → ℝ) : ℕ → Bool := fun k ↦ decide (z ∈ c.set k)

end Code

/-- The traces on `d` of the functions continuous on `A`. -/
def traces (A : Set ℝ) (d : ℕ → ℝ) : Set (ℕ → ℝ) :=
  {z | ∃ h : ℝ → ℝ, ContinuousOn h A ∧ h ∘ d = z}

/-- A code is good for `A` if its encoding is injective on the traces of `A` and maps them onto
its target set. -/
def Good (c : Code) (A : Set ℝ) : Prop :=
  InjOn c.enc (traces A c.d) ∧ c.enc '' traces A c.d = c.S

/-- Traces are antitone in the domain. -/
theorem traces_anti {A B : Set ℝ} (h : A ⊆ B) (d : ℕ → ℝ) : traces B d ⊆ traces A d := by
  rintro z ⟨g, hg, rfl⟩
  exact ⟨g, hg.mono h, rfl⟩

/-- The Cantor space has at most continuum many Borel sets. -/
theorem cardinal_measurableSet_cantor_le :
    #{S : Set (ℕ → Bool) // MeasurableSet S} ≤ continuum := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
  have hm : (inferInstance : MeasurableSpace (ℕ → Bool)) = MeasurableSpace.generateFrom b := by
    rw [← hb.borel_eq_generateFrom]; exact BorelSpace.measurable_eq
  have hle : #b ≤ continuum := (mk_le_aleph0_iff.mpr hbc.to_subtype).trans aleph0_le_continuum
  have h := MeasurableSpace.cardinal_measurableSet_le_continuum hle
  rw [← hm] at h
  exact h

/-- There are at most continuum many codes. -/
theorem cardinal_code_le : #Code ≤ continuum := by
  let F : Code → (ℕ → ℝ) × (ℕ → Set (Finset (ℕ × ℚ × ℚ))) ×
      {S : Set (ℕ → Bool) // MeasurableSet S} :=
    fun c ↦ (c.d, c.W, ⟨c.S, c.measurableSet_S⟩)
  have hF : Function.Injective F := by
    rintro ⟨d, W, S, hS⟩ ⟨d', W', S', hS'⟩ h
    simp only [F, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rfl
  have h1 : #(ℕ → ℝ) = continuum := by
    simp [Cardinal.mk_real, Cardinal.continuum_power_aleph0]
  have hfin : #(Finset (ℕ × ℚ × ℚ)) = ℵ₀ := by simp
  have h2 : #(ℕ → Set (Finset (ℕ × ℚ × ℚ))) = continuum := by
    simp only [Cardinal.mk_pi, Cardinal.mk_set, hfin, Cardinal.prod_const, Cardinal.lift_id,
      Cardinal.mk_nat, Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
  calc #Code ≤ #((ℕ → ℝ) × (ℕ → Set (Finset (ℕ × ℚ × ℚ))) ×
        {S : Set (ℕ → Bool) // MeasurableSet S}) := mk_le_of_injective hF
    _ = #(ℕ → ℝ) * (#(ℕ → Set (Finset (ℕ × ℚ × ℚ))) *
        #{S : Set (ℕ → Bool) // MeasurableSet S}) := by simp only [Cardinal.mk_prod, lift_id]
    _ ≤ continuum * (continuum * continuum) := by
        rw [h1, h2]; gcongr; exact cardinal_measurableSet_cantor_le
    _ = continuum := by simp

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end
end _Consolidated_009

-- Source: TbeOp3308/RowsNotGDeltaSigma.lean
section _Consolidated_010

/-!
# Matrices with finite rows do not form a `G_{δσ}` subset of Cantor space

View `x : ℕ → Bool` as a `0`–`1` matrix through the pairing `Nat.unpair`: the entry `x k` lies in
row `(Nat.unpair k).1`. The set `finiteRows` of those `x` all of whose rows are finite is not a
countable union of `G_δ` subsets of the Cantor space `ℕ → Bool`.

Suppose `finiteRows = ⋃ k, G k` with each `G k` a `G_δ`. A sequence of conditions is built: at
stage `k` the entries in rows `< k` and those of index `< n_k` are fixed to a template `a_k`
lying in `finiteRows`, and the remaining entries are free. The free entries form a copy of
Cantor space, through the continuous map `glue k n a`. In it the preimage of `G k` is not dense:
otherwise, by the Baire category theorem, it would contain a point that also has infinitely many
`true` entries in row `k`, outside `finiteRows`. A basic open set missing that preimage fixes
finitely many more entries; the next template fixes these, sets all other free entries of row
`k` to `false`, and the next condition misses `G k`. The limit of the templates lies in
`finiteRows` and in none of the `G k`.

The argument (coding the set of `0`–`1` matrices with finite rows into the circle, plus a
Baire-category proof that this set is not `G_{δσ}`) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FiniteRowsCoding

/-- Row `i` of the `0`–`1` matrix `x`: the indices `k` with `(Nat.unpair k).1 = i` and
`x k = true`. -/
def row (x : ℕ → Bool) (i : ℕ) : Set ℕ := {k | (Nat.unpair k).1 = i ∧ x k = true}

/-- The `0`–`1` matrices all of whose rows are finite. -/
def finiteRows : Set (ℕ → Bool) := {x | ∀ i, (row x i).Finite}

/-- The entries in rows `< k` and those of index `< n` are taken from `a`, the others from
`b`. -/
def glue (k n : ℕ) (a b : ℕ → Bool) : ℕ → Bool :=
  fun j => if (Nat.unpair j).1 < k ∨ j < n then a j else b j

/-- For fixed `a`, the map `glue k n a` is continuous. -/
theorem continuous_glue (k n : ℕ) (a : ℕ → Bool) : Continuous (glue k n a) := by
  refine continuous_pi fun j => ?_
  by_cases h : (Nat.unpair j).1 < k ∨ j < n
  · simp only [glue, h, ↓reduceIte]
    exact continuous_const
  · simp only [glue, h, ↓reduceIte]
    exact continuous_apply j

/-- The matrices with a `true` entry in row `k` at some index `≥ N`. -/
def rowHit (k N : ℕ) : Set (ℕ → Bool) := {y | ∃ j, N ≤ j ∧ (Nat.unpair j).1 = k ∧ y j = true}

/-- The set `rowHit k N` is open. -/
theorem isOpen_rowHit (k N : ℕ) : IsOpen (rowHit k N) := by
  have : rowHit k N = ⋃ j ∈ {j : ℕ | N ≤ j ∧ (Nat.unpair j).1 = k}, {y | y j = true} := by
    ext y
    simp [rowHit, and_assoc]
  rw [this]
  exact isOpen_biUnion fun j _ =>
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply j :
      Continuous fun y : ℕ → Bool => y j)

/-- The set `rowHit k N` is dense. -/
theorem dense_rowHit (k N : ℕ) : Dense (rowHit k N) := by
  intro y
  have ht : Tendsto (fun M => Function.update y (Nat.pair k (N + M)) true) atTop (𝓝 y) := by
    refine tendsto_pi_nhds.2 fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with M hM
    have : i ≠ Nat.pair k (N + M) := by
      have := Nat.right_le_pair k (N + M)
      omega
    exact (Function.update_of_ne this _ _).symm
  refine mem_closure_of_tendsto ht (Eventually.of_forall fun M => ?_)
  refine ⟨Nat.pair k (N + M), ?_, by simp [Nat.unpair_pair], by simp⟩
  have := Nat.right_le_pair k (N + M)
  omega

/-- One stage of the construction: a `G_δ` set `G` of matrices with finite rows is avoided by
fixing all of row `k` and finitely many further entries. -/
theorem exists_step {G : Set (ℕ → Bool)} (hG : IsGδ G) (hGR : G ⊆ finiteRows) (k n : ℕ)
    (a : ℕ → Bool) :
    ∃ n', n ≤ n' ∧ ∃ b : ℕ → Bool, (∀ j, n' ≤ j → b j = false) ∧
      ∀ x : ℕ → Bool, (∀ j, (Nat.unpair j).1 < k + 1 ∨ j < n' → x j = glue k n a b j) →
        x ∉ G := by
  set g := glue k n a with hg
  have hgc : Continuous g := continuous_glue k n a
  have hnd : ¬ Dense (g ⁻¹' G) := by
    intro hd
    obtain ⟨O, hO, rfl⟩ := hG.eq_iInter_nat
    have hall : Dense (⋂ i : ℕ ⊕ ℕ, Sum.elim (fun m => g ⁻¹' O m)
        (fun N => rowHit k (N + n)) i) := by
      refine dense_iInter_of_isOpen (fun i => ?_) (fun i => ?_)
      · cases i with
        | inl m => exact (hO m).preimage hgc
        | inr N => exact isOpen_rowHit k (N + n)
      · cases i with
        | inl m => exact hd.mono (preimage_mono (iInter_subset _ m))
        | inr N => exact dense_rowHit k (N + n)
    obtain ⟨y, hy⟩ := hall.nonempty
    rw [mem_iInter] at hy
    have hgy : g y ∈ ⋂ m, O m := mem_iInter.2 fun m => hy (Sum.inl m)
    obtain ⟨B, hB⟩ := (hGR hgy k).bddAbove
    obtain ⟨j, hj, hjk, hyj⟩ := hy (Sum.inr (B + 1))
    have hjrow : j ∈ row (g y) k := by
      refine ⟨hjk, ?_⟩
      have hn : ¬((Nat.unpair j).1 < k ∨ j < n) := by omega
      simpa only [hg, glue, hn, ↓reduceIte] using hyj
    have := hB hjrow
    omega
  obtain ⟨y0, hy0⟩ : ∃ y0, y0 ∉ closure (g ⁻¹' G) := by
    by_contra h
    exact hnd (dense_iff_closure_eq.2 (eq_univ_of_forall fun y => not_not.1 fun hy => h ⟨y, hy⟩))
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 isClosed_closure.isOpen_compl y0 hy0
  have hI : ∀ j ∈ I, j < I.sup id + 1 := fun j hj => by
    have := Finset.le_sup (f := id) hj
    simp only [id] at this
    omega
  refine ⟨max n (I.sup id + 1), le_max_left _ _, fun j => if j ∈ I then y0 j else false,
    fun j hj => ?_, fun x hx hxG => ?_⟩
  · have : j ∉ I := fun h => by
      have := hI j h
      omega
    simp [this]
  · let y : ℕ → Bool := fun j => if (Nat.unpair j).1 < k ∨ j < n then y0 j else x j
    have hgy : g y = x := by
      funext j
      by_cases h : (Nat.unpair j).1 < k ∨ j < n
      · rw [hx j (by omega)]
        simp only [hg, glue, h, ↓reduceIte]
      · simp only [hg, glue, h, ↓reduceIte, y]
    have hyI : y ∈ (I : Set ℕ).pi u := by
      intro j hj
      by_cases h : (Nat.unpair j).1 < k ∨ j < n
      · simp only [y, h, ↓reduceIte]
        exact (hu j hj).2
      · have hxj : x j = y0 j := by
          rw [hx j (Or.inr (lt_of_lt_of_le (hI j hj) (le_max_right _ _)))]
          simp [hg, glue, h, Finset.mem_coe.1 hj]
        have hyx : y j = x j := by simp [y, h]
        rw [hyx, hxj]
        exact (hu j hj).2
    exact hIu hyI (subset_closure (show y ∈ g ⁻¹' G by rw [mem_preimage, hgy]; exact hxG))

/-- **Lemma A.** The set of `0`–`1` matrices with finite rows is not a countable union of `G_δ`
subsets of the Cantor space `ℕ → Bool`. -/
theorem finiteRows_ne_iUnion_isGδ (G : ℕ → Set (ℕ → Bool)) (hG : ∀ m, IsGδ (G m)) :
    finiteRows ≠ ⋃ m, G m := by
  intro hR
  have hGR : ∀ m, G m ⊆ finiteRows := fun m => hR ▸ subset_iUnion G m
  choose N hN b hb hZ using fun m => exists_step (hG m) (hGR m) m
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → ℕ × (ℕ → Bool), st 0 = (0, fun _ => false) ∧
      ∀ k, st (k + 1) = (N k (st k).1 (st k).2, glue k (st k).1 (st k).2
        (b k (st k).1 (st k).2)) :=
    ⟨fun m => Nat.rec (motive := fun _ => ℕ × (ℕ → Bool)) (0, fun _ => false)
      (fun k p => (N k p.1 p.2, glue k p.1 p.2 (b k p.1 p.2))) m, rfl, fun _ => rfl⟩
  have hmono : Monotone fun k => (st k).1 :=
    monotone_nat_of_le_succ fun k => by rw [hst]; exact hN _ _ _
  have hstep : ∀ k j, (Nat.unpair j).1 < k ∨ j < (st k).1 → (st (k + 1)).2 j = (st k).2 j := by
    intro k j h
    rw [hst]
    simp only [glue, h, ↓reduceIte]
  have hagree : ∀ k m, k ≤ m → ∀ j, (Nat.unpair j).1 < k ∨ j < (st k).1 →
      (st m).2 j = (st k).2 j := by
    intro k m hkm j hj
    induction m, hkm using Nat.le_induction with
    | base => rfl
    | succ m hkm ih =>
      rw [hstep m j, ih]
      rcases hj with hj | hj
      · exact Or.inl (by omega)
      · exact Or.inr (lt_of_lt_of_le hj (hmono hkm))
  have hfin : ∀ k, (st k).2 ∈ finiteRows := by
    intro k
    induction k with
    | zero => intro i; simp [hst0, row]
    | succ k ih =>
      intro i
      refine ((ih i).union (finite_lt_nat (N k (st k).1 (st k).2))).subset ?_
      rintro j ⟨hji, hj⟩
      rw [hst] at hj
      by_cases h : (Nat.unpair j).1 < k ∨ j < (st k).1
      · simp only [glue, h, ↓reduceIte] at hj
        exact Or.inl ⟨hji, hj⟩
      · simp only [glue, h, ↓reduceIte] at hj
        refine Or.inr (show j < _ from ?_)
        by_contra hlt
        rw [hb _ _ _ j (not_lt.1 hlt)] at hj
        exact Bool.false_ne_true hj
  let x : ℕ → Bool := fun j => (st ((Nat.unpair j).1 + 1)).2 j
  have hxR : x ∈ finiteRows := by
    intro i
    refine (hfin (i + 1) i).subset ?_
    rintro j ⟨hji, hj⟩
    exact ⟨hji, by simpa [x, hji] using hj⟩
  rw [hR, mem_iUnion] at hxR
  obtain ⟨k, hk⟩ := hxR
  refine hZ k (st k).1 (st k).2 x (fun j hj => ?_) hk
  have hs : (st (k + 1)).2 = glue k (st k).1 (st k).2 (b k (st k).1 (st k).2) := by rw [hst]
  rw [← hs]
  have h1 := hagree ((Nat.unpair j).1 + 1) (max ((Nat.unpair j).1 + 1) (k + 1))
    (le_max_left _ _) j (Or.inl (Nat.lt_succ_self _))
  have h2 := hagree (k + 1) (max ((Nat.unpair j).1 + 1) (k + 1)) (le_max_right _ _) j
    (by rw [hst]; exact hj)
  exact h1.symm.trans h2

end TopologyByExample.FiniteRowsCoding

end
end _Consolidated_010

-- Source: TbeOp3572/StepGroup.lean
section _Consolidated_011

/-!
# Groups of right-continuous step functions

For a group `F`, the group `Step F` consists of the functions `φ : ℝ → F` equal to `1` outside
`[0, 1)` and locally constant from the right: every `t` has some `ε > 0` with `φ` constant on
`[t, t + ε)`. They form a subgroup of the pointwise product `ℝ → F`. The distance between `φ`
and `ψ` is the Lebesgue (outer) measure of the set of `t ∈ [0, 1)` with `φ t ≠ ψ t`.

This distance is a metric: a disagreement at a point `t ∈ [0, 1)` persists on a nondegenerate
interval `[t, t + ε)`, which has positive measure. Multiplication and inversion are pointwise, so
the disagreement set of a product lies in the union of the disagreement sets of the factors, and
inversion preserves disagreement sets; hence `Step F` is a metrizable topological group. The
evaluations `φ ↦ φ t` are homomorphisms to `F`, two elements at distance `< 1` agree somewhere in
`[0, 1)`, and the pulses `pulse a r` (equal to `a` on `[0, r)` for `0 ≤ r ≤ 1` and `1` elsewhere)
form a continuous path in `r`.

The use of this test group was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. It is not claimed as new: it is a
step-function group of the kind introduced by Hartman and Mycielski.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup

variable (F : Type) [Group F]

/-- Functions `ℝ → F` equal to `1` off `[0, 1)` and locally constant from the right. -/
def stepSubgroup : Subgroup (ℝ → F) where
  carrier := {φ | (∀ t ∉ Ico (0 : ℝ) 1, φ t = 1) ∧
    ∀ t : ℝ, ∃ ε > (0 : ℝ), ∀ s ∈ Ico t (t + ε), φ s = φ t}
  one_mem' := ⟨fun _ _ => rfl, fun _ => ⟨1, one_pos, fun _ _ => rfl⟩⟩
  mul_mem' := by
    rintro φ ψ ⟨hφ, hφ'⟩ ⟨hψ, hψ'⟩
    refine ⟨fun t ht => by simp [hφ t ht, hψ t ht], fun t => ?_⟩
    obtain ⟨ε, hε, h⟩ := hφ' t
    obtain ⟨δ, hδ, h'⟩ := hψ' t
    refine ⟨min ε δ, lt_min hε hδ, fun s hs => ?_⟩
    have h1 : s ∈ Ico t (t + ε) := ⟨hs.1, hs.2.trans_le (by simp)⟩
    have h2 : s ∈ Ico t (t + δ) := ⟨hs.1, hs.2.trans_le (by simp)⟩
    simp [h s h1, h' s h2]
  inv_mem' := by
    rintro φ ⟨hφ, hφ'⟩
    refine ⟨fun t ht => by simp [hφ t ht], fun t => ?_⟩
    obtain ⟨ε, hε, h⟩ := hφ' t
    exact ⟨ε, hε, fun s hs => by simp [h s hs]⟩

/-- The group of right-continuous step functions `ℝ → F` supported in `[0, 1)`. -/
def Step : Type := ↥(stepSubgroup F)

/-- The pointwise group structure on step functions. -/
instance : Group (Step F) := inferInstanceAs (Group ↥(stepSubgroup F))

/-- An element of `Step F` is a function `ℝ → F`. -/
instance : FunLike (Step F) ℝ F where
  coe φ := Subtype.val (p := (· ∈ stepSubgroup F)) φ
  coe_injective := Subtype.val_injective

variable {F}

/-- The defining properties of an element of `Step F`. -/
theorem Step.prop (φ : Step F) :
    (∀ t ∉ Ico (0 : ℝ) 1, φ t = 1) ∧ ∀ t : ℝ, ∃ ε > (0 : ℝ), ∀ s ∈ Ico t (t + ε), φ s = φ t :=
  Subtype.prop (p := (· ∈ stepSubgroup F)) φ

/-- The identity step function is `1` at every time. -/
@[simp]
theorem one_apply (t : ℝ) : (1 : Step F) t = 1 := rfl

/-- Multiplication of step functions is pointwise. -/
@[simp]
theorem mul_apply (φ ψ : Step F) (t : ℝ) : (φ * ψ) t = φ t * ψ t := rfl

/-- Inversion of step functions is pointwise. -/
@[simp]
theorem inv_apply (φ : Step F) (t : ℝ) : φ⁻¹ t = (φ t)⁻¹ := rfl

/-- Step functions agreeing at every time are equal. -/
@[ext]
theorem ext {φ ψ : Step F} (h : ∀ t, φ t = ψ t) : φ = ψ :=
  DFunLike.ext _ _ h

/-- The disagreement set of two step functions, within `[0, 1)`. -/
def disagree (φ ψ : Step F) : Set ℝ := {t | φ t ≠ ψ t} ∩ Ico 0 1

/-- The disagreement set has measure at most `1`. -/
theorem volume_disagree_le (φ ψ : Step F) : volume (disagree φ ψ) ≤ 1 := by
  calc volume (disagree φ ψ) ≤ volume (Ico (0 : ℝ) 1) := measure_mono inter_subset_right
    _ = 1 := by simp

/-- The disagreement set has finite measure. -/
theorem volume_disagree_ne_top (φ ψ : Step F) : volume (disagree φ ψ) ≠ ⊤ :=
  ne_top_of_le_ne_top ENNReal.one_ne_top (volume_disagree_le φ ψ)

/-- The disagreement set is symmetric. -/
theorem disagree_comm (φ ψ : Step F) : disagree φ ψ = disagree ψ φ := by
  ext t
  simp [disagree, ne_comm]

/-- The disagreement set satisfies the triangle inclusion. -/
theorem disagree_trans (φ ψ χ : Step F) :
    disagree φ χ ⊆ disagree φ ψ ∪ disagree ψ χ := by
  rintro t ⟨h, ht⟩
  by_cases h1 : φ t = ψ t
  · exact Or.inr ⟨fun h2 => h (h1.trans h2), ht⟩
  · exact Or.inl ⟨h1, ht⟩

/-- Products disagree only where one of the factors disagrees. -/
theorem disagree_mul (φ φ' ψ ψ' : Step F) :
    disagree (φ * φ') (ψ * ψ') ⊆ disagree φ ψ ∪ disagree φ' ψ' := by
  rintro t ⟨h, ht⟩
  by_cases h1 : φ t = ψ t
  · refine Or.inr ⟨fun h2 => h ?_, ht⟩
    simp [h1, h2]
  · exact Or.inl ⟨h1, ht⟩

/-- Inversion preserves the disagreement set. -/
theorem disagree_inv (φ ψ : Step F) : disagree φ⁻¹ ψ⁻¹ = disagree φ ψ := by
  ext t
  simp [disagree]

/-- A disagreement set of measure zero is empty. -/
theorem disagree_eq_empty_of_volume {φ ψ : Step F} (h : volume (disagree φ ψ) = 0) :
    φ = ψ := by
  refine ext fun t => ?_
  by_contra hne
  obtain ⟨hφ, hφ'⟩ := φ.prop
  obtain ⟨hψ, hψ'⟩ := ψ.prop
  have ht : t ∈ Ico (0 : ℝ) 1 := by
    by_contra ht
    exact hne ((hφ t ht).trans (hψ t ht).symm)
  obtain ⟨ε, hε, h1⟩ := hφ' t
  obtain ⟨δ, hδ, h2⟩ := hψ' t
  set e := min (t + min ε δ) 1
  have hte : t < e := lt_min (by linarith [lt_min hε hδ]) ht.2
  have hsub : Ico t e ⊆ disagree φ ψ := by
    intro s hs
    have hs1 : s < t + min ε δ := hs.2.trans_le (min_le_left _ _)
    have hs2 : s < 1 := hs.2.trans_le (min_le_right _ _)
    refine ⟨?_, ⟨ht.1.trans hs.1, hs2⟩⟩
    have e1 : φ s = φ t := h1 s ⟨hs.1, hs1.trans_le (by simp)⟩
    have e2 : ψ s = ψ t := h2 s ⟨hs.1, hs1.trans_le (by simp)⟩
    simp only [mem_ofPred_eq, e1, e2]
    exact hne
  have := measure_mono (μ := volume) hsub
  rw [h, Real.volume_Ico, nonpos_iff_eq_zero, ENNReal.ofReal_eq_zero] at this
  linarith

/-- The measure of the disagreement set in `[0, 1)` is a metric. -/
instance : MetricSpace (Step F) where
  dist φ ψ := (volume (disagree φ ψ)).toReal
  dist_self φ := by simp [disagree]
  dist_comm φ ψ := by simp only [disagree_comm]
  dist_triangle φ ψ χ := by
    rw [← ENNReal.toReal_add (volume_disagree_ne_top _ _) (volume_disagree_ne_top _ _)]
    refine ENNReal.toReal_mono
      (ENNReal.add_ne_top.2 ⟨volume_disagree_ne_top _ _, volume_disagree_ne_top _ _⟩) ?_
    exact (measure_mono (disagree_trans φ ψ χ)).trans (measure_union_le _ _)
  eq_of_dist_eq_zero {φ ψ} h := by
    refine disagree_eq_empty_of_volume ?_
    rcases (ENNReal.toReal_eq_zero_iff _).1 h with h | h
    · exact h
    · exact absurd h (volume_disagree_ne_top _ _)

/-- The distance is the measure of the disagreement set. -/
theorem dist_def (φ ψ : Step F) : dist φ ψ = (volume (disagree φ ψ)).toReal := rfl

/-- The distance between products is at most the sum of the distances. -/
theorem dist_mul_le (φ φ' ψ ψ' : Step F) :
    dist (φ * φ') (ψ * ψ') ≤ dist φ ψ + dist φ' ψ' := by
  simp only [dist_def]
  rw [← ENNReal.toReal_add (volume_disagree_ne_top _ _) (volume_disagree_ne_top _ _)]
  refine ENNReal.toReal_mono
    (ENNReal.add_ne_top.2 ⟨volume_disagree_ne_top _ _, volume_disagree_ne_top _ _⟩) ?_
  exact (measure_mono (disagree_mul φ φ' ψ ψ')).trans (measure_union_le _ _)

/-- Inversion is an isometry. -/
theorem dist_inv_inv' (φ ψ : Step F) : dist φ⁻¹ ψ⁻¹ = dist φ ψ := by
  simp only [dist_def, disagree_inv]

/-- Step functions form a topological group. -/
instance : IsTopologicalGroup (Step F) where
  continuous_mul := by
    refine (LipschitzWith.of_dist_le_mul (K := 2) fun p q => ?_).continuous
    rw [Prod.dist_eq]
    refine (dist_mul_le _ _ _ _).trans ?_
    push_cast
    linarith [le_max_left (dist p.1 q.1) (dist p.2 q.2),
      le_max_right (dist p.1 q.1) (dist p.2 q.2)]
  continuous_inv := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun p q => ?_).continuous
    simp [dist_inv_inv']

example : T2Space (Step F) := inferInstance

example : IsTopologicalGroup (Step F) := inferInstance

variable (F) in
/-- Evaluation at time `t`, a homomorphism `Step F →* F`. -/
def evalHom (t : ℝ) : Step F →* F where
  toFun φ := φ t
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Evaluation at `t` applied to a step function. -/
@[simp]
theorem evalHom_apply (t : ℝ) (φ : Step F) : evalHom F t φ = φ t := rfl

/-- Two step functions at distance less than `1` agree at some point of `[0, 1)`. -/
theorem exists_eq_of_dist_lt_one {φ ψ : Step F} (h : dist φ ψ < 1) :
    ∃ t ∈ Ico (0 : ℝ) 1, φ t = ψ t := by
  by_contra hne
  push Not at hne
  have : disagree φ ψ = Ico 0 1 := inter_eq_right.2 fun t ht => hne t ht
  rw [dist_def, this, Real.volume_Ico] at h
  norm_num at h

/-- Membership in `[0, c)` is locally constant from the right. -/
theorem exists_Ico_mem_iff (c t : ℝ) :
    ∃ ε > (0 : ℝ), ∀ s ∈ Ico t (t + ε), (s ∈ Ico 0 c ↔ t ∈ Ico 0 c) := by
  rcases lt_or_ge t 0 with h0 | h0
  · refine ⟨-t, by linarith, fun s hs => ?_⟩
    have : s < 0 := by linarith [hs.2]
    simp only [mem_Ico]
    constructor <;> intro h <;> exact absurd h.1 (by linarith)
  rcases lt_or_ge t c with hc | hc
  · refine ⟨c - t, by linarith, fun s hs => ?_⟩
    have : s < c := by linarith [hs.2]
    simp only [mem_Ico]
    exact ⟨fun _ => ⟨h0, hc⟩, fun _ => ⟨h0.trans hs.1, this⟩⟩
  · refine ⟨1, one_pos, fun s hs => ?_⟩
    simp only [mem_Ico]
    constructor <;> intro h <;> exact absurd h.2 (by linarith [hs.1])

variable (F) in
/-- The pulse with value `a` on `[0, r')` and `1` elsewhere, where `r' = max 0 (min r 1)`. -/
def pulse (a : F) (r : ℝ) : Step F :=
  ⟨fun t => if 0 ≤ t ∧ t < max 0 (min r 1) then a else 1, by
    refine ⟨fun t ht => ?_, fun t => ?_⟩
    · simp only [ite_eq_right_iff]
      rintro ⟨h1, h2⟩
      exact absurd ⟨h1, h2.trans_le (max_le zero_le_one (min_le_right _ _))⟩ ht
    · obtain ⟨ε, hε, h⟩ := exists_Ico_mem_iff (max 0 (min r 1)) t
      refine ⟨ε, hε, fun s hs => ?_⟩
      have := h s hs
      simp only [mem_Ico] at this
      simp only [this]⟩

/-- The value of a pulse at time `t`. -/
theorem pulse_apply (a : F) (r t : ℝ) :
    pulse F a r t = if 0 ≤ t ∧ t < max 0 (min r 1) then a else 1 := rfl

/-- Clamping to `[0, 1]` is `1`-Lipschitz. -/
theorem abs_clamp_sub_clamp_le (r r' : ℝ) :
    |max 0 (min r 1) - max 0 (min r' 1)| ≤ |r - r'| := by
  rw [abs_sub_le_iff]
  constructor <;>
  · rw [abs_eq_max_neg]
    simp only [max_def, min_def]
    split_ifs <;> linarith

/-- Two truncations at `c` and `c'` differ only between `c` and `c'`. -/
theorem mem_Ico_of_ite_ne {c c' t : ℝ} {a : F}
    (h : (if 0 ≤ t ∧ t < c then a else 1) ≠ (if 0 ≤ t ∧ t < c' then a else 1)) :
    t ∈ Ico (min c c') (max c c') := by
  simp only [mem_Ico, min_le_iff, lt_max_iff]
  by_cases h0 : 0 ≤ t
  · by_cases h1 : t < c <;> by_cases h2 : t < c'
    · simp [h0, h1, h2] at h
    · exact ⟨Or.inr (not_lt.1 h2), Or.inl h1⟩
    · exact ⟨Or.inl (not_lt.1 h1), Or.inr h2⟩
    · simp [h1, h2] at h
  · simp [h0] at h

/-- Pulses with nearby lengths are close. -/
theorem dist_pulse_le (a : F) (r r' : ℝ) :
    dist (pulse F a r) (pulse F a r') ≤ |r - r'| := by
  have key : ∀ c c' : ℝ,
      disagree (pulse F a r) (pulse F a r') ⊆ Ico (min c c') (max c c') →
      (volume (disagree (pulse F a r) (pulse F a r'))).toReal ≤ |c - c'| := by
    intro c c' hsub
    calc (volume (disagree (pulse F a r) (pulse F a r'))).toReal
        ≤ (volume (Ico (min c c') (max c c'))).toReal := by
          refine ENNReal.toReal_mono ?_ (measure_mono hsub)
          simp [Real.volume_Ico]
      _ = |c - c'| := by
          rw [Real.volume_Ico, ENNReal.toReal_ofReal (sub_nonneg.2 min_le_max),
            max_sub_min_eq_abs']
  rw [dist_def]
  refine (key _ _ fun t ht => ?_).trans
    (abs_clamp_sub_clamp_le r r')
  exact mem_Ico_of_ite_ne ht.1

/-- A pulse depends continuously on its length. -/
theorem continuous_pulse (a : F) : Continuous (pulse F a) := by
  refine (LipschitzWith.of_dist_le_mul (K := 1) fun r r' => ?_).continuous
  simpa [Real.dist_eq] using dist_pulse_le a r r'

end TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup

end

end
end _Consolidated_011

-- Source: TbeOp3576/Construction.lean
section _Consolidated_012

/-!
# A Urysohn sphere: a complete separable space with the extension property

We build a countable metric space `QU` with rational distances at most `1` in which every finite
rational Katětov request with positive values is realised, by a diagonal construction over an
enumeration of all requests. Its completion `UU` is complete, separable, of diameter at most `1`,
and every Katětov function on a finite subset of `UU` with values in `[0, 1]` is realised by a
point of `UU` (`hasExt_UU`); the point is obtained as a limit of approximate realisations from
`QU`, each step halving the error. This is Urysohn's construction of the universal space, in the
form of Katětov's extension property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3576

open Finset TopologicalSpace

/-! ### Part A: a countable rational metric space of diameter `≤ 1` realising every rational
Katětov request with positive values. -/


/-- The `n`-th request: a list of (point, value) pairs. -/
noncomputable def req (n : ℕ) : List (ℕ × ℚ) :=
  (Encodable.decode (α := List (ℕ × ℚ)) n.unpair.1).getD []

/-- `min 1 (min over the list of value + M point j)`. -/
def extVal (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) : ℚ :=
  L.foldr (fun p acc ↦ min acc (p.2 + M p.1 j)) 1

lemma extVal_le_one (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) : extVal M L j ≤ 1 := by
  induction L with
  | nil => simp [extVal]
  | cons p L ih => simp only [extVal, List.foldr_cons] at *; exact (min_le_left _ _).trans ih

lemma extVal_le (M : ℕ → ℕ → ℚ) {L : List (ℕ × ℚ)} {p : ℕ × ℚ} (hp : p ∈ L) (j : ℕ) :
    extVal M L j ≤ p.2 + M p.1 j := by
  induction L with
  | nil => simp at hp
  | cons r L ih =>
    simp only [extVal, List.foldr_cons] at *
    rcases List.mem_cons.1 hp with rfl | hp
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (ih hp)

lemma extVal_cases (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) (j : ℕ) :
    extVal M L j = 1 ∨ ∃ p ∈ L, extVal M L j = p.2 + M p.1 j := by
  induction L with
  | nil => simp [extVal]
  | cons r L ih =>
    simp only [extVal, List.foldr_cons] at *
    rcases min_choice (List.foldr (fun p acc ↦ min acc (p.2 + M p.1 j)) 1 L)
      (r.2 + M r.1 j) with h | h <;> rw [h]
    · rcases ih with h' | ⟨p, hp, h'⟩
      · exact Or.inl h'
      · exact Or.inr ⟨p, List.mem_cons_of_mem _ hp, h'⟩
    · exact Or.inr ⟨r, List.mem_cons_self .., rfl⟩

/-- A request is valid at stage `n` for the matrix `M`. -/
def Valid (n : ℕ) (M : ℕ → ℕ → ℚ) (L : List (ℕ × ℚ)) : Prop :=
  L ≠ [] ∧ (∀ p ∈ L, p.1 < n ∧ 0 < p.2 ∧ p.2 ≤ 1) ∧
    ∀ p ∈ L, ∀ p' ∈ L, |p.2 - p'.2| ≤ M p.1 p'.1 ∧ M p.1 p'.1 ≤ p.2 + p'.2

open Classical in
/-- Distances from the new point `n` to the earlier points. -/
noncomputable def newRow (n : ℕ) (M : ℕ → ℕ → ℚ) (j : ℕ) : ℚ :=
  if Valid n M (req n) then extVal M (req n) j else 1

/-- The distance matrix after `n` points. -/
noncomputable def mat : ℕ → ℕ → ℕ → ℚ
  | 0 => fun _ _ ↦ 0
  | n + 1 => fun i j ↦
      if i < n ∧ j < n then mat n i j
      else if i = j then 0
      else if i = n then newRow n (mat n) j
      else newRow n (mat n) i

/-- Good finite rational metric on `[0, n)`, of diameter at most `1`. -/
def IsGood (n : ℕ) (M : ℕ → ℕ → ℚ) : Prop :=
  (∀ i < n, M i i = 0) ∧ (∀ i < n, ∀ j < n, M i j = M j i) ∧
  (∀ i < n, ∀ j < n, ∀ k < n, M i k ≤ M i j + M j k) ∧
  (∀ i < n, ∀ j < n, i ≠ j → 0 < M i j) ∧ (∀ i < n, ∀ j < n, M i j ≤ 1)

lemma IsGood.nonneg {n : ℕ} {M : ℕ → ℕ → ℚ} (h : IsGood n M) {i j : ℕ} (hi : i < n)
    (hj : j < n) : 0 ≤ M i j := by
  have := h.2.2.1 i hi j hj i hi
  rw [h.1 i hi, h.2.1 j hj i hi] at this
  linarith

/-- The new row is a Katětov function on `[0, n)`. -/
lemma newRow_katetov {n : ℕ} {M : ℕ → ℕ → ℚ} (h : IsGood n M) {i j : ℕ} (hi : i < n)
    (hj : j < n) :
    newRow n M i ≤ newRow n M j + M j i ∧ M i j ≤ newRow n M i + newRow n M j ∧
      0 < newRow n M i ∧ newRow n M i ≤ 1 := by
  unfold newRow
  split_ifs with hv
  · obtain ⟨-, hL, hK⟩ := hv
    refine ⟨?_, ?_, ?_, extVal_le_one _ _ _⟩
    · rcases extVal_cases M (req n) j with h1 | ⟨p, hp, h1⟩
      · rw [h1]; linarith [extVal_le_one M (req n) i, h.nonneg hj hi]
      · rw [h1]
        have := extVal_le M hp i
        have := h.2.2.1 p.1 (hL p hp).1 j hj i hi
        linarith
    · rcases extVal_cases M (req n) i with h1 | ⟨p, hp, h1⟩
      · rw [h1]
        have : 0 ≤ extVal M (req n) j := by
          rcases extVal_cases M (req n) j with h2 | ⟨p', hp', h2⟩
          · rw [h2]; norm_num
          · rw [h2]; linarith [(hL p' hp').2.1, h.nonneg (hL p' hp').1 hj]
        linarith [h.2.2.2.2 i hi j hj]
      · rcases extVal_cases M (req n) j with h2 | ⟨p', hp', h2⟩
        · rw [h1, h2]
          linarith [h.2.2.2.2 i hi j hj, (hL p hp).2.1, h.nonneg (hL p hp).1 hi]
        · rw [h1, h2]
          have h3 := (hK p hp p' hp').2
          have h4 := h.2.2.1 i hi p.1 (hL p hp).1 p'.1 (hL p' hp').1
          have h5 := h.2.2.1 i hi p'.1 (hL p' hp').1 j hj
          rw [h.2.1 i hi p.1 (hL p hp).1] at h4
          linarith
    · rcases extVal_cases M (req n) i with h1 | ⟨p, hp, h1⟩
      · rw [h1]; norm_num
      · rw [h1]; linarith [(hL p hp).2.1, h.nonneg (hL p hp).1 hi]
  · refine ⟨by linarith [h.nonneg hj hi], by linarith [h.2.2.2.2 i hi j hj], by norm_num, le_rfl⟩

lemma mat_succ_of_lt {n i j : ℕ} (hi : i < n) (hj : j < n) : mat (n + 1) i j = mat n i j := by
  simp [mat, hi, hj]

lemma mat_succ_self (n : ℕ) : mat (n + 1) n n = 0 := by simp [mat]

lemma mat_succ_left {n j : ℕ} (hj : j < n) : mat (n + 1) n j = newRow n (mat n) j := by
  simp [mat, hj.ne']

lemma mat_succ_right {n i : ℕ} (hi : i < n) : mat (n + 1) i n = newRow n (mat n) i := by
  simp [mat, hi.ne]

lemma isGood_mat (n : ℕ) : IsGood n (mat n) := by
  induction n with
  | zero => exact ⟨by simp, by simp, by simp, by simp, by simp⟩
  | succ n ih =>
    -- value table
    have V : ∀ i ≤ n, ∀ j ≤ n, mat (n + 1) i j =
        if i < n ∧ j < n then mat n i j else if i = j then 0
        else if i = n then newRow n (mat n) j else newRow n (mat n) i := fun _ _ _ _ ↦ rfl
    have hK := fun {i j : ℕ} (hi : i < n) (hj : j < n) ↦ newRow_katetov ih hi hj
    refine ⟨fun i hi ↦ ?_, fun i hi j hj ↦ ?_, fun i hi j hj k hk ↦ ?_, fun i hi j hj hij ↦ ?_,
      fun i hi j hj ↦ ?_⟩
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl
      · rw [mat_succ_of_lt hi hi, ih.1 i hi]
      · exact mat_succ_self _
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj, mat_succ_of_lt hj hi, ih.2.1 i hi j hj]
      · rw [mat_succ_right hi, mat_succ_left hi]
      · rw [mat_succ_right hj, mat_succ_left hj]
      · rfl
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl <;>
      rcases (Nat.lt_succ_iff.1 hk).lt_or_eq with hk | rfl
      · rw [mat_succ_of_lt hi hk, mat_succ_of_lt hi hj, mat_succ_of_lt hj hk]
        exact ih.2.2.1 i hi j hj k hk
      · rw [mat_succ_right hi, mat_succ_of_lt hi hj, mat_succ_right hj]
        have := (hK hi hj).1; rw [ih.2.1 j hj i hi] at this; linarith
      · rw [mat_succ_of_lt hi hk, mat_succ_right hi, mat_succ_left hk]
        exact (hK hi hk).2.1
      · rw [mat_succ_right hi, mat_succ_self]; linarith
      · rw [mat_succ_left hk, mat_succ_left hj, mat_succ_of_lt hj hk]
        exact (hK hk hj).1
      · rw [mat_succ_self, mat_succ_left hj, mat_succ_right hj]
        linarith [(hK hj hj).2.2.1]
      · rw [mat_succ_self, mat_succ_left hk]; linarith
      · rw [mat_succ_self]; norm_num
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj]; exact ih.2.2.2.1 i hi j hj hij
      · rw [mat_succ_right hi]; exact (hK hi hi).2.2.1
      · rw [mat_succ_left hj]; exact (hK hj hj).2.2.1
      · exact absurd rfl hij
    · rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl <;>
      rcases (Nat.lt_succ_iff.1 hj).lt_or_eq with hj | rfl
      · rw [mat_succ_of_lt hi hj]; exact ih.2.2.2.2 i hi j hj
      · rw [mat_succ_right hi]; exact (hK hi hi).2.2.2
      · rw [mat_succ_left hj]; exact (hK hj hj).2.2.2
      · rw [mat_succ_self]; norm_num

/-- The final rational distance. -/
noncomputable def dQ (i j : ℕ) : ℚ := mat (max i j + 1) i j

lemma mat_eq_dQ {n i j : ℕ} (hi : i < n) (hj : j < n) : mat n i j = dQ i j := by
  induction n, (show max i j + 1 ≤ n by omega) using Nat.le_induction with
  | base => rfl
  | succ n hn ih => rw [mat_succ_of_lt (by omega) (by omega), ih (by omega) (by omega)]

attribute [irreducible] dQ mat

lemma dQ_good : (∀ i, dQ i i = 0) ∧ (∀ i j, dQ i j = dQ j i) ∧
    (∀ i j k, dQ i k ≤ dQ i j + dQ j k) ∧ (∀ i j, i ≠ j → 0 < dQ i j) ∧ (∀ i j, dQ i j ≤ 1) := by
  have key : ∀ i j k, ∀ n, i < n → j < n → k < n →
      mat n i j = dQ i j ∧ mat n i k = dQ i k ∧ mat n j k = dQ j k ∧ mat n j i = dQ j i :=
    fun i j k n hi hj hk ↦ ⟨mat_eq_dQ hi hj, mat_eq_dQ hi hk, mat_eq_dQ hj hk, mat_eq_dQ hj hi⟩
  refine ⟨fun i ↦ ?_, fun i j ↦ ?_, fun i j k ↦ ?_, fun i j hij ↦ ?_, fun i j ↦ ?_⟩
  · rw [← mat_eq_dQ (n := i + 1) (by omega) (by omega)]; exact (isGood_mat _).1 i (by omega)
  · obtain ⟨h1, -, -, h2⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1, ← h2]; exact (isGood_mat _).2.1 i (by omega) j (by omega)
  · obtain ⟨h1, h2, h3, -⟩ := key i j k (i + j + k + 1) (by omega) (by omega) (by omega)
    rw [← h1, ← h2, ← h3]; exact (isGood_mat _).2.2.1 i (by omega) j (by omega) k (by omega)
  · obtain ⟨h1, -, -, -⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1]; exact (isGood_mat _).2.2.2.1 i (by omega) j (by omega) hij
  · obtain ⟨h1, -, -, -⟩ := key i j 0 (i + j + 1) (by omega) (by omega) (by omega)
    rw [← h1]; exact (isGood_mat _).2.2.2.2 i (by omega) j (by omega)

/-- A valid request is realised at its stage. -/
lemma realise {n : ℕ} (hv : Valid n (mat n) (req n)) {p : ℕ × ℚ} (hp : p ∈ req n) :
    dQ n p.1 = p.2 := by
  obtain ⟨-, hL, hK⟩ := hv
  have hv' : Valid n (mat n) (req n) := ⟨by rintro h; simp [h] at hp, hL, hK⟩
  rw [← mat_eq_dQ (n := n + 1) (by omega) (by have := (hL p hp).1; omega),
    mat_succ_left (hL p hp).1, newRow]
  simp only [hv', ↓reduceIte]
  apply le_antisymm
  · have := extVal_le (mat n) hp p.1
    rw [(isGood_mat n).1 _ (hL p hp).1] at this
    simpa using this
  · rcases extVal_cases (mat n) (req n) p.1 with h | ⟨p', hp', h⟩
    · rw [h]; exact (hL p hp).2.2
    · rw [h]
      have := (hK p' hp' p hp).1
      rw [abs_le] at this
      linarith [this.1]

/-- Every rational Katětov request with positive values at most `1` is realised. -/
theorem exists_realise (L : List (ℕ × ℚ)) (hne : L ≠ []) (hval : ∀ p ∈ L, 0 < p.2 ∧ p.2 ≤ 1)
    (hK : ∀ p ∈ L, ∀ p' ∈ L, |p.2 - p'.2| ≤ dQ p.1 p'.1 ∧ dQ p.1 p'.1 ≤ p.2 + p'.2) :
    ∃ n, ∀ p ∈ L, dQ n p.1 = p.2 := by
  set B := L.foldr (fun p acc ↦ max acc (p.1 + 1)) 0
  have hB : ∀ p ∈ L, p.1 < B := by
    intro p hp
    simp only [B]
    clear hK hval hne
    induction L with
    | nil => simp at hp
    | cons r L ih =>
      simp only [List.foldr_cons]
      rcases List.mem_cons.1 hp with rfl | hp
      · exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
      · exact lt_of_lt_of_le (ih hp) (le_max_left _ _)
  set n := Nat.pair (Encodable.encode L) B
  have hreq : req n = L := by simp [req, n, Nat.unpair_pair]
  have hBn : B ≤ n := Nat.right_le_pair _ _
  refine ⟨n, fun p hp ↦ ?_⟩
  have hv : Valid n (mat n) (req n) := by
    rw [hreq]
    refine ⟨hne, fun p hp ↦ ⟨by have := hB p hp; omega, hval p hp⟩, fun p hp p' hp' ↦ ?_⟩
    rw [mat_eq_dQ (by have := hB p hp; omega) (by have := hB p' hp'; omega)]
    exact hK p hp p' hp'
  have := realise hv (p := p) (by rw [hreq]; exact hp)
  exact this


/-! ### Part B: the countable metric space and its completion. -/

/-- The countable rational space. -/
def QU : Type := ℕ

noncomputable instance : MetricSpace QU where
  dist i j := (dQ i j : ℝ)
  dist_self i :=
    (congrArg (fun x : ℚ ↦ (x : ℝ)) (dQ_good.1 (show ℕ from i))).trans Rat.cast_zero
  dist_comm i j := congrArg (fun x : ℚ ↦ (x : ℝ)) (dQ_good.2.1 (show ℕ from i) j)
  dist_triangle i j k := by
    exact_mod_cast dQ_good.2.2.1 i j k
  eq_of_dist_eq_zero {i j} h := by
    change ((dQ (i : ℕ) j : ℚ) : ℝ) = 0 at h
    by_contra hij
    have := dQ_good.2.2.2.1 (i : ℕ) j hij
    exact absurd h (by exact_mod_cast this.ne')

instance : Countable QU := inferInstanceAs (Countable ℕ)

lemma dist_QU (i j : QU) : dist i j = (dQ i j : ℝ) := rfl

/-- Real Katětov functions on finite subsets of `QU` are approximately realised. -/
lemma approx_realise (G : Finset ℕ) (g : ℕ → ℝ)
    (hg : ∀ a ∈ G, ∀ b ∈ G, |g a - g b| ≤ dQ a b ∧ (dQ a b : ℝ) ≤ g a + g b)
    (h01 : ∀ a ∈ G, 0 ≤ g a ∧ g a ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ a ∈ G, |(dQ n a : ℝ) - g a| ≤ ε := by
  obtain ⟨m, hm0, hm⟩ : ∃ m : ℝ, 0 < m ∧ ∀ a ∈ G, ∀ b ∈ G, a ≠ b → m ≤ dQ a b := by
    obtain ⟨m, hm0, hm⟩ : ∃ m : ℚ, 0 < m ∧ ∀ p ∈ G.offDiag, m ≤ dQ p.1 p.2 := by
      by_cases h : G.offDiag.Nonempty
      · obtain ⟨p, hp, hpmin⟩ := G.offDiag.exists_min_image (fun p ↦ dQ p.1 p.2) h
        exact ⟨dQ p.1 p.2, dQ_good.2.2.2.1 _ _ (mem_offDiag.1 hp).2.2, hpmin⟩
      · exact ⟨1, one_pos, fun p hp ↦ absurd ⟨p, hp⟩ h⟩
    exact ⟨m, by exact_mod_cast hm0, fun a ha b hb hab ↦ by
      exact_mod_cast hm (a, b) (mem_offDiag.2 ⟨ha, hb, hab⟩)⟩
  set l := min (ε / 2) 1 with hl
  have hl0 : 0 < l := lt_min (by linarith) one_pos
  have hl1 : l ≤ 1 := min_le_right _ _
  have hlε : l ≤ ε / 2 := min_le_left _ _
  set η := l * min m (1 / 2) / 8 with hη
  have hmin0 : 0 < min m (1 / 2) := lt_min hm0 (by norm_num)
  have hη0 : 0 < η := by positivity
  have hηm : η ≤ l * m / 8 := by
    rw [hη]; gcongr; exact min_le_left _ _
  have hηl : η ≤ l / 16 := by
    rw [hη]; have := min_le_right m (1 / 2 : ℝ); nlinarith
  set gl : ℕ → ℝ := fun a ↦ (1 - l) * g a + l * (3 / 4)
  have hr : ∀ a, ∃ r : ℚ, gl a - η < r ∧ (r : ℝ) < gl a := fun a ↦
    exists_rat_btwn (by linarith)
  choose r hr using hr
  set L : List (ℕ × ℚ) := G.toList.map fun a ↦ (a, r a)
  have hrpos : ∀ a ∈ G, (0 : ℝ) < r a := by
    intro a ha
    have h1 := hr a
    have h2 := h01 a ha
    have : gl a - η > 0 := by simp only [gl]; nlinarith
    linarith [h1.1]
  by_cases hG : G = ∅
  · exact ⟨0, by simp [hG]⟩
  have hd1 : ∀ a b, (dQ a b : ℝ) ≤ 1 := fun a b ↦ by exact_mod_cast dQ_good.2.2.2.2 a b
  have hd0 : ∀ a b, (0 : ℝ) ≤ dQ a b := fun a b ↦ by
    have := dQ_good.2.2.1 a b a; rw [dQ_good.1, dQ_good.2.1 b a] at this
    exact_mod_cast (by linarith : (0 : ℚ) ≤ dQ a b)
  have hmemL : ∀ p ∈ L, p.1 ∈ G ∧ p.2 = r p.1 := by
    intro p hp
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hp
    exact ⟨Finset.mem_toList.1 ha, rfl⟩
  obtain ⟨n, hn⟩ := exists_realise L (by
      intro h
      apply hG
      simpa [L] using h)
    (fun p hp ↦ by
      obtain ⟨ha, hpr⟩ := hmemL p hp
      rw [hpr]
      have h1 := hr p.1
      have h2 := h01 p.1 ha
      constructor
      · have : (0 : ℝ) < r p.1 := by
          have : gl p.1 - η > 0 := by simp only [gl]; nlinarith
          linarith [h1.1]
        exact_mod_cast this
      · have : (r p.1 : ℝ) ≤ 1 := by
          have : gl p.1 ≤ 1 := by simp only [gl]; nlinarith
          linarith [h1.2]
        exact_mod_cast this)
    (fun p hp p' hp' ↦ by
      obtain ⟨ha, hpr⟩ := hmemL p hp
      obtain ⟨hb, hpr'⟩ := hmemL p' hp'
      rw [hpr, hpr']
      have h1 := hr p.1
      have h2 := hr p'.1
      have hk := hg p.1 ha p'.1 hb
      have hga := h01 p.1 ha
      have hgb := h01 p'.1 hb
      by_cases hab : p.1 = p'.1
      · rw [hab, dQ_good.1]
        refine ⟨by simp, ?_⟩
        exact_mod_cast (by linarith [hrpos _ hb] : (0 : ℝ) ≤ r p'.1 + r p'.1)
      have hmab := hm p.1 ha p'.1 hb hab
      constructor
      · have : |(r p.1 : ℝ) - r p'.1| ≤ dQ p.1 p'.1 := by
          rw [abs_le] at hk ⊢
          simp only [gl] at h1 h2
          constructor <;> nlinarith [hk.1.1, hk.1.2]
        exact_mod_cast this
      · have : (dQ p.1 p'.1 : ℝ) ≤ r p.1 + r p'.1 := by
          simp only [gl] at h1 h2
          nlinarith [hk.2, hd1 p.1 p'.1]
        exact_mod_cast this)
  refine ⟨n, fun a ha ↦ ?_⟩
  have hp : (a, r a) ∈ L := List.mem_map.2 ⟨a, Finset.mem_toList.2 ha, rfl⟩
  have := hn _ hp
  simp only at this
  rw [this]
  have h1 := hr a
  have h2 := h01 a ha
  simp only [gl] at h1
  rw [abs_le]
  constructor <;> nlinarith

/-- The completion: a candidate bounded Urysohn space. -/
abbrev UU : Type := UniformSpace.Completion QU

lemma dist_coe (i j : QU) : dist (i : UU) (j : UU) = (dQ i j : ℝ) :=
  UniformSpace.Completion.dist_eq i j

/-- The point of `UU` with index `n`. -/
noncomputable abbrev cU (n : ℕ) : UU := UniformSpace.Completion.coe' (show QU from n)

lemma dist_cU (i j : ℕ) : dist (cU i) (cU j) = (dQ i j : ℝ) :=
  UniformSpace.Completion.dist_eq (show QU from i) (show QU from j)

lemma dist_le_one_UU (x y : UU) : dist x y ≤ 1 := by
  induction x, y using UniformSpace.Completion.induction_on₂ with
  | hp => exact isClosed_le (continuous_fst.dist continuous_snd) continuous_const
  | ih i j => rw [dist_coe]; exact_mod_cast dQ_good.2.2.2.2 i j


/-! ### Part C: Katětov extensions and the extension property of the completion. -/

section Kext

variable {X : Type*} [MetricSpace X]

/-- Katětov data on a finite set. -/
def IsKat (F : Finset X) (h : X → ℝ) : Prop :=
  (∀ a ∈ F, ∀ b ∈ F, |h a - h b| ≤ dist a b ∧ dist a b ≤ h a + h b) ∧ ∀ a ∈ F, 0 ≤ h a ∧ h a ≤ 1

/-- The largest Katětov extension, capped at `1`. -/
noncomputable def kext (F : Finset X) (hF : F.Nonempty) (h : X → ℝ) (x : X) : ℝ :=
  min 1 (F.inf' hF fun a ↦ h a + dist a x)

variable {F : Finset X} {hF : F.Nonempty} {h : X → ℝ}

lemma kext_eq (hK : IsKat F h) {a : X} (ha : a ∈ F) : kext F hF h a = h a := by
  unfold kext
  apply le_antisymm
  · refine min_le_of_right_le ?_
    refine (inf'_le _ ha).trans ?_
    simp
  · refine le_min (hK.2 a ha).2 (le_inf' _ _ fun b hb ↦ ?_)
    have := (hK.1 a ha b hb).1
    rw [abs_le] at this
    rw [dist_comm]
    linarith [this.2]

lemma kext_nonneg (hK : IsKat F h) (x : X) : 0 ≤ kext F hF h x := by
  unfold kext
  refine le_min zero_le_one (le_inf' _ _ fun b hb ↦ ?_)
  linarith [(hK.2 b hb).1, dist_nonneg (x := b) (y := x)]

lemma kext_le_one (x : X) : kext F hF h x ≤ 1 := min_le_left _ _

lemma kext_lip (x y : X) : kext F hF h x ≤ kext F hF h y + dist x y := by
  unfold kext
  have : (F.inf' hF fun a ↦ h a + dist a x) ≤ (F.inf' hF fun a ↦ h a + dist a y) + dist x y := by
    rw [← sub_le_iff_le_add]
    refine le_inf' _ _ fun b hb ↦ ?_
    rw [sub_le_iff_le_add]
    refine (inf'_le _ hb).trans ?_
    linarith [dist_triangle b y x, dist_comm x y]
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a y) with e | e <;> rw [e]
  · linarith [min_le_left 1 (F.inf' hF fun a ↦ h a + dist a x), dist_nonneg (x := x) (y := y)]
  · exact (min_le_right _ _).trans this

lemma kext_sum (hK : IsKat F h) (hdiam : ∀ x y : X, dist x y ≤ 1) (x y : X) :
    dist x y ≤ kext F hF h x + kext F hF h y := by
  have hx0 := kext_nonneg (hF := hF) hK x
  have hy0 := kext_nonneg (hF := hF) hK y
  unfold kext at *
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a x) with e | e
  · rw [e]; linarith [hdiam x y]
  rcases min_choice 1 (F.inf' hF fun a ↦ h a + dist a y) with e' | e'
  · rw [e']; linarith [hdiam x y]
  rw [e, e']
  obtain ⟨a, ha, hae⟩ := F.exists_mem_eq_inf' hF fun a ↦ h a + dist a x
  obtain ⟨b, hb, hbe⟩ := F.exists_mem_eq_inf' hF fun a ↦ h a + dist a y
  rw [hae, hbe]
  have := (hK.1 a ha b hb).2
  linarith [dist_triangle x a y, dist_triangle a b y, dist_comm a x]

end Kext

/-- The extension property for real Katětov data on finite subsets. -/
def HasExt (X : Type*) [MetricSpace X] : Prop :=
  ∀ (F : Finset X) (f : X → ℝ), IsKat F f → ∃ z : X, ∀ a ∈ F, dist z a = f a

lemma step_UU {F : Finset UU} (hF : F.Nonempty) {f : UU → ℝ} (hK : IsKat F f) {ε : ℝ}
    (hε : 0 < ε) (z : ℕ) (hz : ∀ a ∈ F, |dist (cU z) a - f a| ≤ ε) :
    ∃ z' : ℕ, (∀ a ∈ F, |dist (cU z') a - f a| ≤ ε / 2) ∧ dist (cU z) (cU z') ≤ 2 * ε := by
  classical
  set zU : UU := cU z with hzU
  set ε' := F.sup' hF fun a ↦ |f a - dist zU a| with hε'
  have hε'le : ε' ≤ ε := sup'_le _ _ fun a ha ↦ by rw [abs_sub_comm]; exact hz a ha
  have hε'0 : 0 ≤ ε' := (abs_nonneg _).trans (le_sup' (fun a ↦ |f a - dist zU a|) hF.choose_spec)
  have hε'1 : ε' ≤ 1 := sup'_le _ _ fun a ha ↦ by
    rw [abs_le]; constructor <;> linarith [(hK.2 a ha).1, (hK.2 a ha).2, dist_le_one_UU zU a,
      dist_nonneg (x := zU) (y := a)]
  -- the pair conditions between `zU` and points of `F`
  have hpair : ∀ a ∈ F, |ε' - f a| ≤ dist zU a ∧ dist zU a ≤ ε' + f a := by
    intro a ha
    have hle : |f a - dist zU a| ≤ ε' := le_sup' (fun a ↦ |f a - dist zU a|) ha
    rw [abs_le] at hle
    obtain ⟨b, hb, hbe⟩ := F.exists_mem_eq_sup' hF fun a ↦ |f a - dist zU a|
    have hkb := hK.1 a ha b hb
    rw [abs_le] at hkb
    refine ⟨abs_le.2 ⟨by linarith, ?_⟩, by linarith⟩
    rw [hε', hbe]
    rcases abs_cases (f b - dist zU b) with ⟨e, -⟩ | ⟨e, -⟩ <;> rw [e]
    · linarith [dist_triangle a zU b, dist_comm a zU, hkb.1.2]
    · linarith [dist_triangle zU a b, hkb.2]
  set H : Finset UU := insert zU F
  have hH : H.Nonempty := insert_nonempty _ _
  set h : UU → ℝ := fun x ↦ if x = zU then ε' else f x
  have hmemF : ∀ x ∈ H, x ≠ zU → x ∈ F := fun x hx hxz ↦ (mem_insert.1 hx).resolve_left hxz
  have hKH : IsKat H h := by
    refine ⟨fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
    · by_cases haz : a = zU <;> by_cases hbz : b = zU
      · subst haz; subst hbz; simp [h, hε'0]
      · subst haz; simp only [h, hbz, ↓reduceIte]; exact hpair b (hmemF b hb hbz)
      · subst hbz; simp only [h, haz, ↓reduceIte]
        rw [abs_sub_comm, dist_comm, add_comm]; exact hpair a (hmemF a ha haz)
      · simp only [h, haz, hbz, ↓reduceIte]; exact hK.1 a (hmemF a ha haz) b (hmemF b hb hbz)
    · by_cases haz : a = zU
      · simp only [h, haz, ↓reduceIte]; exact ⟨hε'0, hε'1⟩
      · simp only [h, haz, ↓reduceIte]; exact hK.2 a (hmemF a ha haz)
  set k := kext H hH h with hk
  have hkF : ∀ a ∈ F, k a = f a := by
    intro a ha
    rw [hk, kext_eq hKH (mem_insert_of_mem ha)]
    by_cases haz : a = zU
    · rw [haz] at ha ⊢
      simp only [h, ↓reduceIte]
      have := (hpair zU ha).1
      rw [dist_self] at this
      exact le_antisymm (by linarith [abs_le.1 this]) (by linarith [abs_le.1 this])
    · simp [h, haz]
  have hkz : k zU = ε' := by rw [hk, kext_eq hKH (mem_insert_self _ _)]; simp [h]
  -- approximants
  set δ := ε / 8 with hδe
  have hδ : 0 < δ := by positivity
  have happ : ∀ x : UU, ∃ y : ℕ, dist x (cU y) < δ := fun x ↦ by
    obtain ⟨y, hy⟩ := UniformSpace.Completion.denseRange_coe.exists_dist_lt x hδ
    exact ⟨y, hy⟩
  choose ap hap using happ
  set G : Finset ℕ := insert z (F.image ap)
  have hKG : ∀ a b : ℕ, |k (cU a) - k (cU b)| ≤ dQ a b ∧ (dQ a b : ℝ) ≤ k (cU a) + k (cU b) := by
    intro a b
    rw [← dist_cU]
    have l1 := kext_lip (hF := hH) (h := h) (cU b) (cU a)
    have l2 := kext_lip (hF := hH) (h := h) (cU a) (cU b)
    have l3 := dist_comm (cU a) (cU b)
    exact ⟨abs_le.2 ⟨by linarith, by linarith⟩, kext_sum hKH dist_le_one_UU _ _⟩
  obtain ⟨n, hn⟩ := approx_realise G (fun b ↦ k (cU b)) (fun a _ b _ ↦ hKG a b)
    (fun a _ ↦ ⟨kext_nonneg hKH _, kext_le_one _⟩) hδ
  refine ⟨n, fun a ha ↦ ?_, ?_⟩
  · have h1 : |dist (cU n) (cU (ap a)) - k (cU (ap a))| ≤ δ := by
      rw [dist_cU]; exact hn (ap a) (mem_insert_of_mem (mem_image_of_mem _ ha))
    have h2 := kext_lip (hF := hH) (h := h) a (cU (ap a))
    have h3 := kext_lip (hF := hH) (h := h) (cU (ap a)) a
    have h4' : dist a (cU (ap a)) < δ := hap a
    rw [← hk, hkF a ha] at h2 h3
    have h5 := dist_triangle (cU n) (cU (ap a)) a
    have h6 := dist_triangle (cU n) a (cU (ap a))
    have h7 := dist_comm a (cU (ap a))
    rw [abs_le] at h1 ⊢
    constructor <;> linarith
  · have hkz' : k (cU z) = ε' := hkz
    have h1 : |dist (cU n) (cU z) - k (cU z)| ≤ δ := by
      rw [dist_cU]; exact hn z (mem_insert_self _ _)
    rw [hkz'] at h1
    rw [dist_comm]
    linarith [(abs_le.1 h1).2]

/-- The completion has the extension property. -/
theorem hasExt_UU : HasExt UU := by
  intro F f hK
  rcases F.eq_empty_or_nonempty with rfl | hF
  · exact ⟨cU 0, by simp⟩
  have P0 : ∀ a ∈ F, |dist (cU 0) a - f a| ≤ (1 / 2) ^ 0 := by
    intro a ha
    rw [pow_zero, abs_le]
    constructor <;> linarith [(hK.2 a ha).1, (hK.2 a ha).2, dist_le_one_UU (cU 0) a,
      dist_nonneg (x := cU 0) (y := a)]
  let s : (k : ℕ) → {z : ℕ // ∀ a ∈ F, |dist (cU z) a - f a| ≤ (1 / 2) ^ k} :=
    fun k ↦ Nat.rec ⟨0, P0⟩ (fun k zk ↦ ⟨(step_UU hF hK (by positivity) zk.val zk.property).choose,
      fun a ha ↦ by
        have := (step_UU hF hK (by positivity) zk.val zk.property).choose_spec.1 a ha
        rw [pow_succ]; linarith⟩) k
  have hstep : ∀ k, dist (cU (s k).val) (cU (s (k + 1)).val) ≤ 4 / 2 / 2 ^ k := by
    intro k
    have := (step_UU hF hK (by positivity) (s k).val (s k).property).choose_spec.2
    calc dist (cU (s k).val) (cU (s (k + 1)).val) ≤ 2 * (1 / 2) ^ k := this
      _ = 4 / 2 / 2 ^ k := by rw [one_div_pow]; ring
  have hc : CauchySeq fun k ↦ (cU (s k).val) := cauchySeq_of_le_geometric_two hstep
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨x, fun a ha ↦ ?_⟩
  have h1 : Filter.Tendsto (fun k ↦ dist (cU (s k).val) a) Filter.atTop (nhds (dist x a)) :=
    hx.dist tendsto_const_nhds
  have h2 : Filter.Tendsto (fun k ↦ dist (cU (s k).val) a) Filter.atTop (nhds (f a)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun k ↦ norm_nonneg _) (fun k ↦ ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1))
    rw [Real.norm_eq_abs]
    exact (s k).property a ha
  exact tendsto_nhds_unique h1 h2

end TopologyByExample.OpenProblems.Solutions.TbeOp3576

end
end _Consolidated_012

-- Source: TbeOp3680/Model.lean
section _Consolidated_013

/-!
# A compact scattered graph with odd-cycle approximations

Two discrete rays converge to a common end. Taking their product with a bit and alternating
that bit gives the horizontal base graph. A second pair of rays indexes its layers.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

/-- Two discrete rays with a common compactification point. -/
abbrev Ends := OnePoint (Bool × ℕ)

/-- The vertices of the horizontal base graph. -/
abbrev Base := Ends × Bool

/-- The space of vertices, including the isolated apex. -/
abbrev Vertex := (Ends × Base) ⊕ Unit

/-- The point of a given depth on a ray. -/
@[expose] def level (side : Bool) (n : ℕ) : Ends := (↑(side, n) : Ends)

/-- The simultaneous successor on the two rays, fixing infinity. -/
def nextLevel : Ends → Ends := OnePoint.map (fun p : Bool × ℕ => (p.1, p.2 + 1))

private theorem continuous_next : Continuous nextLevel := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
  apply Injective.tendsto_cofinite
  rintro ⟨a, n⟩ ⟨b, m⟩ h
  simpa using h

/-- The alternating bit starting at false. -/
@[expose] def bit : ℕ → Bool
  | 0 => false
  | n + 1 => !(bit n)

/-- The alternating ray used in the finite odd walk. -/
@[expose] def ray (side : Bool) (n : ℕ) : Base := (level side n, bit n)

private def nextBase (b : Base) : Base := (nextLevel b.1, !b.2)

private theorem cb : Continuous nextBase :=
  (continuous_next.comp continuous_fst).prodMk (continuous_of_discreteTopology.comp continuous_snd)

/-- The base edges in one orientation. The two special origins are joined. -/
def baseEdges : Set (Base × Base) :=
  range (fun b => (b, nextBase b)) ∪ {(ray false 0, ray true 0)}

private theorem compact_base : IsCompact baseEdges :=
  (isCompact_range (continuous_id.prodMk cb)).union isCompact_singleton

/-- Each alternating ray follows base edges. -/
theorem ray_edge (s : Bool) (n : ℕ) : (ray s n, ray s (n + 1)) ∈ baseEdges :=
  Or.inl ⟨ray s n, rfl⟩

/-- The edge between the two initial points of the rays. -/
theorem bridge_edge : (ray false 0, ray true 0) ∈ baseEdges := Or.inr rfl

/-- A base vertex at a specified level of the graph. -/
@[expose] def layer (l : Ends) (b : Base) : Vertex := .inl (l, b)

/-- The vertex joined to the entire top level. -/
def apex : Vertex := .inr ()

private def diagonalMap (p : Ends × (Base × Base)) : Vertex × Vertex :=
  (layer p.1 p.2.1, layer (nextLevel p.1) p.2.2)

private def floorMap (p : Base × Base) : Vertex × Vertex :=
  (layer (level false 0) p.1, layer (level false 0) p.2)

private def capMap (b : Base) : Vertex × Vertex := (layer (level true 0) b, apex)

private theorem cdiag : Continuous diagonalMap := by
  unfold diagonalMap layer
  exact (continuous_inl.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
    (continuous_inl.comp ((continuous_next.comp continuous_fst).prodMk
      (continuous_snd.comp continuous_snd)))

private theorem cfloor : Continuous floorMap := by unfold floorMap layer; fun_prop

private theorem ccap : Continuous capMap := by unfold capMap layer; fun_prop

private def bands : Set (Vertex × Vertex) :=
  diagonalMap '' (univ ×ˢ baseEdges) ∪ diagonalMap '' (univ ×ˢ (Prod.swap '' baseEdges))

private def core : Set (Vertex × Vertex) :=
  (bands ∪ floorMap '' baseEdges) ∪ range capMap

/-- The closed undirected graph of two stacks of layers and an isolated apex vertex. -/
def graph : Set (Vertex × Vertex) := core ∪ Prod.swap '' core

/-- The edge relation is closed, since its defining families are compact. -/
theorem closed_graph : IsClosed graph := by
  have h₁ : IsCompact bands := ((isCompact_univ.prod compact_base).image cdiag).union
    ((isCompact_univ.prod (compact_base.image continuous_swap)).image cdiag)
  have h₂ : IsCompact core := (h₁.union (compact_base.image cfloor)).union (isCompact_range ccap)
  exact (h₂.union (h₂.image continuous_swap)).isClosed

/-- Each base edge lies in the bottom level. -/
theorem floor_edge {a b : Base} (h : (a, b) ∈ baseEdges) :
    (layer (level false 0) a, layer (level false 0) b) ∈ graph :=
  Or.inl (Or.inl (Or.inr ⟨(a, b), h, rfl⟩))

/-- The two cross edges above each base edge. -/
theorem band_edges {a b : Base} (h : (a, b) ∈ baseEdges) (s : Bool) (n : ℕ) :
    (layer (level s n) a, layer (level s (n + 1)) b) ∈ graph ∧
    (layer (level s n) b, layer (level s (n + 1)) a) ∈ graph :=
  ⟨Or.inl (Or.inl (Or.inl (Or.inl ⟨(level s n, a, b), ⟨mem_univ _, h⟩, rfl⟩))),
   Or.inl (Or.inl (Or.inl (Or.inr
     ⟨(level s n, b, a), ⟨mem_univ _, ⟨(a, b), h, rfl⟩⟩, rfl⟩)))⟩

/-- All vertices of the final level are adjacent to the apex. -/
theorem apex_edge (b : Base) : (layer (level true 0) b, apex) ∈ graph :=
  Or.inl (Or.inr ⟨b, rfl⟩)

private def baseColor (b : Base) : Bool := b.1.elim b.2 fun p => if p.1 then !b.2 else b.2

private theorem base_proper {a b : Base} (h : (a, b) ∈ baseEdges) : baseColor a ≠ baseColor b := by
  have hn (c : Base) : baseColor c ≠ baseColor (nextBase c) := by
    rcases c with ⟨l, d⟩
    induction l using OnePoint.rec with
    | infty => cases d <;> decide
    | coe l =>
      rcases l with ⟨s, n⟩
      cases s <;> cases d <;> first | exact Bool.false_ne_true | exact Bool.false_ne_true.symm
  rcases h with ⟨c, hc⟩ | hc
  · exact (Prod.mk.inj hc).1 ▸ (Prod.mk.inj hc).2 ▸ hn c
  · change (a, b) = (ray false 0, ray true 0) at hc
    rw [(Prod.mk.inj hc).1, (Prod.mk.inj hc).2]
    decide

private def rawColor (l : Ends) (b : Base) : Bool :=
  l.elim (baseColor b) fun p => if p.1 then bit p.2 else baseColor b

private def coloring : Vertex → Bool := Sum.elim (fun p => rawColor p.1 p.2) (fun _ => true)

private theorem diagonal_proper {a b : Base} (h : baseColor a ≠ baseColor b) (l : Ends) :
    rawColor l a ≠ rawColor (nextLevel l) b := by
  induction l using OnePoint.rec with
  | infty => exact h
  | coe l =>
    rcases l with ⟨s, n⟩
    cases s
    · exact h
    · change bit n ≠ !(bit n)
      cases bit n <;> decide

/-- There is an abstract bipartition of the vertex set. -/
theorem graph_bipartite : ∃ c : Vertex → Bool, ∀ x y, (x, y) ∈ graph → c x ≠ c y := by
  have hcore {z} (hz : z ∈ core) : coloring z.1 ≠ coloring z.2 := by
    rcases hz with ((h | h) | h) | h
    · obtain ⟨⟨l, a, b⟩, ⟨_, h⟩, rfl⟩ := h
      exact diagonal_proper (base_proper h) l
    · obtain ⟨⟨l, _, _⟩, ⟨_, ⟨⟨a, b⟩, h, he⟩⟩, rfl⟩ := h
      cases he
      exact diagonal_proper (base_proper h).symm l
    · obtain ⟨⟨a, b⟩, h, rfl⟩ := h
      exact base_proper h
    · obtain ⟨b, rfl⟩ := h
      exact Bool.false_ne_true
  refine ⟨coloring, fun x y h => ?_⟩
  rcases h with h | ⟨z, h, he⟩
  · exact hcore h
  · cases he
    exact (hcore h).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp3680

end
end _Consolidated_013

-- Source: TbeOp3680/Winding.lean
section _Consolidated_014

/-!
# Winding numbers for three colors on neighboring graph layers

Two-step walks in the triangle have signed increment determined by their endpoints.
On an odd walk whose endpoint colors agree, the signed increment is nonzero.
Summing the two-step identity across successive layers contradicts contraction to an apex.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

private def step (a b : Fin 3) : ℤ :=
  if a = b then 0 else if b = a + 1 then 1 else -1

private theorem step_antisymm : ∀ a b : Fin 3, step b a = -step a b := by decide

private theorem step_odd : ∀ a b : Fin 3, a ≠ b → step a b % 2 = 1 := by decide

private theorem two_steps : ∀ a b c : Fin 3, a ≠ b → b ≠ c →
    step a b + step b c = -2 * step a c := by decide

variable {A : Type} (u v : ℕ → A)

private def walk (w : A → A → ℤ) : ℕ → ℤ
  | 0 => w (u 0) (v 0)
  | n + 1 => w (u (n + 1)) (u n) + walk w n + w (v n) (v (n + 1))

private def edge (p q : A → Fin 3) (a b : A) : ℤ :=
  step (p a) (q b) + step (q a) (p b)

private def crossProper (R : A → A → Prop) (p q : A → Fin 3) :=
  ∀ a b, R a b → p a ≠ q b ∧ p b ≠ q a

private theorem cross_symm {R : A → A → Prop} {p q : A → Fin 3} (h : crossProper R p q) :
    crossProper R q p := fun a b hab ↦ ⟨(h a b hab).2.symm, (h a b hab).1.symm⟩

private theorem edge_diff (p q r : A → Fin 3) (a b : A)
    (hab : p a ≠ q b ∧ p b ≠ q a) (hbc : q a ≠ r b ∧ q b ≠ r a) :
    edge p q a b - edge q r a b = -2 * step (p a) (r a) - -2 * step (p b) (r b) := by
  dsimp [edge]
  linarith [two_steps _ _ _ hab.1 hbc.2, two_steps _ _ _ hab.2 hbc.1,
    step_antisymm (p b) (q a), step_antisymm (q b) (r a)]

private theorem walk_diff (R : A → A → Prop)
    (hu : ∀ n, R (u n) (u (n + 1))) (hv : ∀ n, R (v n) (v (n + 1)))
    (huv : R (u 0) (v 0)) (p q r : A → Fin 3) (hp : crossProper R p q)
    (hq : crossProper R q r) (n : ℕ) :
    walk u v (edge p q) n - walk u v (edge q r) n =
      -2 * step (p (u n)) (r (u n)) - -2 * step (p (v n)) (r (v n)) := by
  induction n with
  | zero => exact edge_diff p q r _ _ (hp _ _ huv) (hq _ _ huv)
  | succ n ih =>
    simp only [walk]
    have left := edge_diff p q r _ _ (And.comm.mp (hp _ _ (hu n))) (And.comm.mp (hq _ _ (hu n)))
    have right := edge_diff p q r _ _ (hp _ _ (hv n)) (hq _ _ (hv n))
    linarith

private theorem signed_odd {R : A → A → Prop} (hu : ∀ n, R (u n) (u (n + 1)))
    (hv : ∀ n, R (v n) (v (n + 1))) (huv : R (u 0) (v 0)) (p : A → Fin 3)
    (h : ∀ a b, R a b → p a ≠ p b) (n : ℕ) :
    walk u v (fun a b ↦ step (p a) (p b)) n % 2 = 1 := by
  induction n with
  | zero => exact step_odd _ _ (h _ _ huv)
  | succ n ih =>
    simp only [walk]
    have := step_odd _ _ (h _ _ (hu n)).symm
    have := step_odd _ _ (h _ _ (hv n))
    omega

private theorem doubled (p : A → Fin 3) (n : ℕ) :
    walk u v (edge p p) n = 2 * walk u v (fun a b ↦ step (p a) (p b)) n := by
  induction n with
  | zero => simp only [walk, edge]; ring
  | succ n ih => simp only [walk, ih, edge]; ring

private theorem apex_sum (p : A → Fin 3) (ap : Fin 3) (n : ℕ) :
    walk u v (edge p (fun _ ↦ ap)) n = step (p (u n)) ap - step (p (v n)) ap := by
  induction n with
  | zero => simp only [walk, edge]; linarith [step_antisymm (p (v 0)) ap]
  | succ n ih =>
    simp only [walk, ih, edge]
    linarith [step_antisymm (p (u n)) ap, step_antisymm (p (v (n + 1))) ap]

/-- Two stacks joined at a common level cannot extend a proper three-coloring of the base
to neighbors of a single apex when each layer identifies the ends of the same odd walk. -/
theorem no_winding_coloring {A : Type} (R : A → A → Prop) (u v : ℕ → A)
    (hu : ∀ n, R (u n) (u (n + 1))) (hv : ∀ n, R (v n) (v (n + 1))) (huv : R (u 0) (v 0))
    (L T : ℕ → A → Fin 3) (ap : Fin 3) (base : ∀ a b, R a b → L 0 a ≠ L 0 b)
    (left : ∀ n a b, R a b → L n a ≠ L (n + 1) b ∧ L n b ≠ L (n + 1) a)
    (right : ∀ n a b, R a b → T n a ≠ T (n + 1) b ∧ T n b ≠ T (n + 1) a)
    (top : ∀ a, T 0 a ≠ ap) (K N : ℕ) (join : L K = T K)
    (endL : ∀ k, L k (u N) = L k (v N)) (endT : ∀ k, T k (u N) = T k (v N)) : False := by
  let W (p q : A → Fin 3) := walk u v (edge p q) N
  have comm (p q : A → Fin 3) : W p q = W q p := by
    have h : edge p q = edge q p := funext fun a ↦ funext fun b ↦ add_comm _ _
    exact congrArg (fun e ↦ walk u v e N) h
  have same {p q r : A → Fin 3} (hp : crossProper R p q) (hq : crossProper R q r)
      (h₁ : p (u N) = p (v N)) (h₂ : r (u N) = r (v N)) : W p q = W q r := by
    have h := walk_diff u v R hu hv huv p q r hp hq N
    rw [h₁, h₂, sub_self] at h
    exact sub_eq_zero.mp h
  have propagate (S : ℕ → A → Fin 3) (hS : ∀ n, crossProper R (S n) (S (n + 1)))
      (eS : ∀ i, S i (u N) = S i (v N)) (n : ℕ) : W (S 0) (S 1) = W (S n) (S (n + 1)) := by
    induction n with
    | zero => rfl
    | succ n ih => exact ih.trans (same (hS n) (hS (n + 1)) (eS n) (eS (n + 2)))
  have hbase : crossProper R (L 0) (L 0) := fun a b h ↦ ⟨base a b h, (base a b h).symm⟩
  let A' : A → Fin 3 := fun _ ↦ ap
  have htop : crossProper R A' (T 0) := fun a b _ ↦ ⟨(top b).symm, (top a).symm⟩
  have hj : crossProper R (L K) (T (K + 1)) := join ▸ right K
  have eq : W (L 0) (L 0) = W (T 0) A' := calc
    _ = W (L 0) (L 1) := same hbase (left 0) (endL 0) (endL 1)
    _ = W (L K) (L (K + 1)) := propagate L left endL K
    _ = W (L (K + 1)) (L K) := comm _ _
    _ = W (L K) (T (K + 1)) := same (cross_symm (left K)) hj (endL _) (endT _)
    _ = W (T K) (T (K + 1)) := by rw [join]
    _ = W (T 0) (T 1) := (propagate T right endT K).symm
    _ = W A' (T 0) := (same htop (right 0) rfl (endT 1)).symm
    _ = W (T 0) A' := comm _ _
  dsimp only [W, A'] at eq
  rw [doubled, apex_sum, endT 0, sub_self] at eq
  have hodd := signed_odd u v hu hv huv (L 0) base N
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp3680

end
end _Consolidated_014

-- Source: TbeOp3709/Defs.lean
section _Consolidated_015

/-!
# Vocabulary for regular countably compact spaces with only constant maps

Two properties of a topological space used in the construction of S. Bardyla and A. Osipov,
*On regular κ-bounded spaces admitting only constant continuous mappings into T₁ spaces of
pseudo-character ≤ κ* (arXiv:1912.10423, preprint), in the case `κ = ω`:

* `OmegaBounded X`: the closure of every countable set is compact;
* `TotallyCountablyNormal X`: a closed set contained in the closure of a countable set has, inside
  every open set containing it, an open neighbourhood whose closure is still inside.

`OmegaBounded X` unfolds to the formula `∀ s : Set X, s.Countable → IsCompact (closure s)` used
unnamed in `TopologyByExample.Theorems.OmegaBounded`; it is named here only for brevity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BardylaOsipov

/-- A space is `ω`-bounded if the closure of every countable set is compact. -/
def OmegaBounded (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, s.Countable → IsCompact (closure s)

/-- A space is totally countably normal if every closed set `F` lying in the closure of a
countable set has, inside every open set `U ⊇ F`, an open neighbourhood whose closure lies in
`U`. -/
def TotallyCountablyNormal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → ∀ F : Set X, IsClosed F → F ⊆ closure C →
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U

end TopologyByExample.BardylaOsipov

end
end _Consolidated_015

-- Source: TbeOp3749/Space.lean
section _Consolidated_016

/-!
# The sine curve with its two extreme limit points

Let `G = {(t, sin t⁻¹) : 0 < t ≤ 1}` be the graph of `sin t⁻¹` over `(0, 1]`. This file defines
the subspace `X = G ∪ {(0, 1), (0, -1)}` of the plane and records its elementary features: every
point has nonnegative first coordinate, the points with first coordinate `0` are exactly the two
added points, and two distinct points with the same first coordinate both lie on the vertical
axis. It also records the two sequences `uₖ = (π / 2 + 2πk)⁻¹` and `vₖ = (3π / 2 + 2πk)⁻¹`, along
which the curve tends to `(0, 1)` and to `(0, -1)` respectively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The carrier `G ∪ {(0, 1), (0, -1)}` in the plane, `G` the graph of `sin t⁻¹` over `(0, 1]`. -/
noncomputable def carrier : Set (ℝ × ℝ) := insert (0, 1) (insert (0, -1) SineCurves.graph)

/-- The space `G ∪ {(0, 1), (0, -1)}`, a subspace of the plane. -/
abbrev Space : Type := ↥carrier

/-- The added point `(0, 1)`. -/
noncomputable def topPt : Space := ⟨(0, 1), mem_insert _ _⟩

/-- The added point `(0, -1)`. -/
noncomputable def botPt : Space := ⟨(0, -1), mem_insert_of_mem _ (mem_insert _ _)⟩

/-- The two added points are distinct. -/
theorem topPt_ne_botPt : topPt ≠ botPt := by
  intro h
  have := congrArg (fun p : Space ↦ p.val.2) h
  norm_num [topPt, botPt] at this

/-- Every point of the space has nonnegative first coordinate. -/
theorem fst_nonneg (p : Space) : 0 ≤ p.val.1 := by
  obtain ⟨p, hp⟩ := p
  rcases hp with rfl | rfl | hp
  · exact le_rfl
  · exact le_rfl
  · exact (SineCurves.of_mem_graph hp).1.1.le

/-- A point of the space with first coordinate `0` is one of the two added points. -/
theorem eq_top_or_bot_of_fst_eq_zero (p : Space) (h : p.val.1 = 0) : p = topPt ∨ p = botPt := by
  obtain ⟨p, hp⟩ := p
  rcases hp with rfl | rfl | hp
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact absurd h (SineCurves.of_mem_graph hp).1.1.ne'

/-- A point of the carrier with positive first coordinate lies on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ carrier) (h : 0 < p.1) : p ∈ SineCurves.graph := by
  rcases hp with rfl | rfl | hp
  · exact absurd h (lt_irrefl 0)
  · exact absurd h (lt_irrefl 0)
  · exact hp

/-- Two points of the space with the same positive first coordinate are equal. -/
theorem eq_of_fst_eq (p q : Space) (h : p.val.1 = q.val.1) (hp : 0 < p.val.1) : p = q := by
  have e1 := (SineCurves.of_mem_graph (mem_graph_of_pos p.property hp)).2
  have e2 := (SineCurves.of_mem_graph (mem_graph_of_pos q.property (h ▸ hp))).2
  exact Subtype.ext (Prod.ext h (by rw [e1, e2, h]))

/-- The point `(t, sin t⁻¹)` of the space, for `0 < t ≤ 1`. -/
noncomputable def pt (t : Ioc (0 : ℝ) 1) : Space :=
  ⟨(t.val, sin t.val⁻¹),
    mem_insert_of_mem _ (mem_insert_of_mem _ (SineCurves.mk_mem_graph t.property))⟩

/-- The map `t ↦ (t, sin t⁻¹)` from `(0, 1]` into the space is continuous. -/
theorem continuous_pt : Continuous pt := by
  refine Continuous.subtype_mk ?_ _
  have h : ContinuousOn (fun x : ℝ ↦ (x, sin x⁻¹)) (Ioc 0 1) :=
    SineCurves.continuousOn_graphMap.mono Ioc_subset_Ioi_self
  exact h.domRestrict

/-- Distinct parameters give distinct points. -/
theorem pt_injective : Function.Injective pt := by
  intro s t h
  exact Subtype.ext (congrArg (fun p : Space ↦ p.val.1) h)

/-- The sequence `uₖ = (π / 2 + 2πk)⁻¹`, along which `sin uₖ⁻¹ = 1`. -/
noncomputable def u (k : ℕ) : ℝ := (π / 2 + k * (2 * π))⁻¹

/-- The sequence `vₖ = (3π / 2 + 2πk)⁻¹`, along which `sin vₖ⁻¹ = -1`. -/
noncomputable def v (k : ℕ) : ℝ := (3 * π / 2 + k * (2 * π))⁻¹

/-- `uₖ ∈ (0, 1]`. -/
theorem u_mem (k : ℕ) : u k ∈ Ioc (0 : ℝ) 1 := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  have h1 : 1 ≤ π / 2 + k * (2 * π) := by nlinarith [two_le_pi]
  exact ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ h1⟩

/-- `vₖ ∈ (0, 1]`. -/
theorem v_mem (k : ℕ) : v k ∈ Ioc (0 : ℝ) 1 := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  have h1 : 1 ≤ 3 * π / 2 + k * (2 * π) := by nlinarith [two_le_pi]
  exact ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ h1⟩

/-- `vₖ < uₖ`. -/
theorem v_lt_u (k : ℕ) : v k < u k := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  unfold u v
  apply inv_strictAnti₀ (by nlinarith [two_le_pi]) (by nlinarith [two_le_pi])

/-- `uₖ₊₁ < vₖ`. -/
theorem u_succ_lt_v (k : ℕ) : u (k + 1) < v k := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  unfold u v
  apply inv_strictAnti₀ (by nlinarith [two_le_pi])
  push_cast
  nlinarith [two_le_pi]

/-- `c + 2πk → ∞`. -/
theorem tendsto_denom (c : ℝ) : Tendsto (fun k : ℕ ↦ c + k * (2 * π)) atTop atTop :=
  tendsto_atTop_add_const_left _ _
    (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity))

/-- Along `uₖ` the curve tends to `(0, 1)`. -/
theorem tendsto_pt_u : Tendsto (fun k ↦ pt ⟨u k, u_mem k⟩) atTop (𝓝 topPt) := by
  rw [tendsto_subtype_rng]
  have hs : ∀ k : ℕ, sin (u k)⁻¹ = 1 := fun k ↦ by
    rw [u, inv_inv, sin_add_nat_mul_two_pi, sin_pi_div_two]
  simp only [pt, topPt, hs]
  exact (tendsto_inv_atTop_zero.comp (tendsto_denom _)).prodMk_nhds tendsto_const_nhds

/-- Along `uₖ₊₁` the curve tends to `(0, 1)`. -/
theorem tendsto_pt_u_succ : Tendsto (fun k ↦ pt ⟨u (k + 1), u_mem (k + 1)⟩) atTop (𝓝 topPt) :=
  tendsto_pt_u.comp (tendsto_add_atTop_nat 1)

/-- Along `vₖ` the curve tends to `(0, -1)`. -/
theorem tendsto_pt_v : Tendsto (fun k ↦ pt ⟨v k, v_mem k⟩) atTop (𝓝 botPt) := by
  rw [tendsto_subtype_rng]
  have hs : ∀ k : ℕ, sin (v k)⁻¹ = -1 := fun k ↦ by
    rw [v, inv_inv, sin_add_nat_mul_two_pi, show 3 * π / 2 = π / 2 + π by ring, sin_add_pi,
      sin_pi_div_two]
  simp only [pt, botPt, hs]
  exact (tendsto_inv_atTop_zero.comp (tendsto_denom _)).prodMk_nhds tendsto_const_nhds

end TopologyByExample.OpenProblems.Solutions.TbeOp3749

end
end _Consolidated_016

-- Source: TbeOp3854/Space.lean
section _Consolidated_017

/-!
# A variant of Burke's space

A variant of Burke's space: a point `inl A` for each member `A` of a maximal almost disjoint
family of admissible sets of reals, and an isolated point `inr r` for each real `r`. We prove that
it is Hausdorff, that compact sets are separated from outside points by compact open sets, and
the facts about the basic compact open neighbourhoods `bnbd A ε` used elsewhere; and that every
infinite bounded set of reals contains an admissible set.

Burke's space is described in H. Bennett and D. Lutzer, Canad. Math. Bull. 54 (2011), 193–206,
Example 4.2, after D. K. Burke; the variant here (reals instead of the Cantor set, convergence to a
point outside the set instead of a unique cluster point) is the agents' own adaptation. The
library's almost disjoint families of subsets of `ℕ`, used for the `Ψ`-spaces in
`TopologyByExample.Theorems.AlmostDisjointFamily`, are not reused, since the family here consists
of admissible sets of reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

/-- An admissible set of reals: infinite, converging (along the cofinite filter) to a point
outside the set. -/
def Admissible (A : Set ℝ) : Prop :=
  A.Infinite ∧ ∃ z ∉ A, Tendsto (Subtype.val : A → ℝ) cofinite (𝓝 z)

/-- A family of admissible sets, pairwise almost disjoint. -/
def IsADFamily (𝒜 : Set (Set ℝ)) : Prop :=
  (∀ A ∈ 𝒜, Admissible A) ∧ ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite

/-- A maximal almost disjoint family of admissible sets: every admissible set meets one of its
members in an infinite set. -/
theorem exists_maximal_adFamily :
    ∃ 𝒜 : Set (Set ℝ), IsADFamily 𝒜 ∧ ∀ B, Admissible B → ∃ A ∈ 𝒜, (A ∩ B).Infinite := by
  obtain ⟨M, hM⟩ := zorn_subset {𝒜 : Set (Set ℝ) | IsADFamily 𝒜} <| by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · rintro A ⟨𝒜, h𝒜, hA⟩
      exact (hc h𝒜).1 A hA
    · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
      rcases hchain.total h𝒜 hℬ with h | h
      · exact (hc hℬ).2 A (h hA) B hB hAB
      · exact (hc h𝒜).2 A hA B (h hB) hAB
  refine ⟨M, hM.prop, fun B hB => ?_⟩
  by_contra! h
  by_cases hBM : B ∈ M
  · exact hB.1 (by simpa using h B hBM)
  have hins : IsADFamily (insert B M) := by
    refine ⟨?_, ?_⟩
    · rintro A (rfl | hA)
      exacts [hB, hM.prop.1 A hA]
    · rintro A (rfl | hA) C (rfl | hC) hAC
      · exact absurd rfl hAC
      · rw [inter_comm]; exact h C hC
      · exact h A hA
      · exact hM.prop.2 A hA C hC hAC
  exact hBM (hM.eq_of_subset hins (subset_insert _ _) ▸ mem_insert B M)

/-- The chosen maximal family. -/
def fam : Set (Set ℝ) := exists_maximal_adFamily.choose

/-- The chosen family is almost disjoint and consists of admissible sets. -/
theorem fam_isADFamily : IsADFamily fam := exists_maximal_adFamily.choose_spec.1

/-- Maximality of `fam`. -/
theorem fam_maximal (B : Set ℝ) (hB : Admissible B) : ∃ A ∈ fam, (A ∩ B).Infinite :=
  exists_maximal_adFamily.choose_spec.2 B hB

/-- The index set of the non-isolated points: the members of `fam`. -/
abbrev Idx : Type := fam

/-- The chosen limit of a member of the family. -/
def lim (A : Idx) : ℝ := (fam_isADFamily.1 A.val A.property).2.choose

/-- The chosen limit of a member lies outside it. -/
theorem lim_not_mem (A : Idx) : lim A ∉ A.val := (fam_isADFamily.1 A.val A.property).2.choose_spec.1

/-- A member of the family converges, along the cofinite filter, to its chosen limit. -/
theorem tendsto_lim (A : Idx) :
    Tendsto (Subtype.val : A.val → ℝ) cofinite (𝓝 (lim A)) :=
  (fam_isADFamily.1 A.val A.property).2.choose_spec.2

/-- The underlying type of the space: a point `inl A` for each member `A` of the family, and an
isolated point `inr r` for each real `r`. -/
abbrev Burke : Type := Idx ⊕ ℝ

/-- The topology: a set is open when, for each `inl A` in it, it contains `inr r` for all but
finitely many `r ∈ A`. -/
instance : TopologicalSpace Burke where
  IsOpen U := ∀ A : Idx, Sum.inl A ∈ U → {r ∈ A.val | Sum.inr r ∉ U}.Finite
  isOpen_univ _ _ := by simp
  isOpen_inter U V hU hV A hA :=
    ((hU A hA.1).union (hV A hA.2)).subset fun r ⟨hr, hrUV⟩ => by
      by_cases hrU : Sum.inr r ∈ U
      · exact Or.inr ⟨hr, fun hrV => hrUV ⟨hrU, hrV⟩⟩
      · exact Or.inl ⟨hr, hrU⟩
  isOpen_sUnion s hs A := by
    rintro ⟨t, ht, hAt⟩
    exact (hs t ht A hAt).subset fun r ⟨hr, hrs⟩ => ⟨hr, fun hrt => hrs ⟨t, ht, hrt⟩⟩

/-- The definition of the open sets of `Burke`. -/
theorem isOpen_iff {U : Set Burke} :
    IsOpen U ↔ ∀ A : Idx, Sum.inl A ∈ U → {r ∈ A.val | Sum.inr r ∉ U}.Finite := Iff.rfl

/-- Every isolated point `inr r` is open. -/
theorem isOpen_singleton_inr (r : ℝ) : IsOpen ({Sum.inr r} : Set Burke) := by
  intro A hA
  simp at hA

/-- The set `{inl A} ∪ inr '' S`. -/
def nbd (A : Idx) (S : Set ℝ) : Set Burke := insert (Sum.inl A) (Sum.inr '' S)

/-- The only non-isolated point of `nbd A S` is `inl A`. -/
@[simp]
theorem inl_mem_nbd {A B : Idx} {S : Set ℝ} : Sum.inl B ∈ nbd A S ↔ B = A := by
  simp [nbd]

/-- `inr r` lies in `nbd A S` exactly when `r ∈ S`. -/
@[simp]
theorem inr_mem_nbd {A : Idx} {S : Set ℝ} {r : ℝ} : Sum.inr r ∈ nbd A S ↔ r ∈ S := by
  simp [nbd]

/-- `nbd A S` is compact when `S ⊆ A`: the points `inr r`, `r ∈ S`, converge to `inl A`. -/
theorem isCompact_nbd (A : Idx) {S : Set ℝ} (hS : S ⊆ A.val) : IsCompact (nbd A S) := by
  have hf : Tendsto (Sum.inr ∘ Subtype.val : S → Burke) cofinite (𝓝 (Sum.inl A)) := by
    rw [tendsto_def]
    intro U hU
    obtain ⟨V, hVU, hV, hAV⟩ := mem_nhds_iff.1 hU
    rw [mem_cofinite]
    refine (((hV A hAV).preimage Subtype.val_injective.injOn).preimage
      (inclusion_injective hS).injOn).subset ?_
    intro r hr
    exact ⟨hS r.property, fun h => hr (hVU h)⟩
  have := hf.isCompact_insert_range_of_cofinite
  rwa [range_comp, Subtype.range_coe] at this

/-- `nbd A S` is open when `S` contains all but finitely many points of `A`. -/
theorem isOpen_nbd (A : Idx) {S : Set ℝ} (hS : (A.val \ S).Finite) : IsOpen (nbd A S) := by
  intro B hB
  rw [inl_mem_nbd] at hB
  subst hB
  exact hS.subset fun r ⟨hr, hrS⟩ => ⟨hr, fun h => hrS (inr_mem_nbd.2 h)⟩

/-- `Burke` is Hausdorff. -/
instance : T2Space Burke := by
  refine ⟨fun x y hxy => ?_⟩
  rcases x with A | r <;> rcases y with B | s
  · have hAB : A ≠ B := fun h => hxy (congrArg _ h)
    have hfin : (A.val ∩ B.val).Finite :=
      fam_isADFamily.2 _ A.property _ B.property fun h => hAB (Subtype.ext h)
    refine ⟨nbd A (A.val \ B.val), nbd B (B.val \ A.val), isOpen_nbd A ?_, isOpen_nbd B ?_,
      inl_mem_nbd.2 rfl, inl_mem_nbd.2 rfl, disjoint_left.2 ?_⟩
    · rwa [sdiff_sdiff_right_self]
    · rwa [sdiff_sdiff_right_self, inter_comm]
    · rintro (C | t) h1 h2
      · simp only [inl_mem_nbd] at h1 h2
        exact hAB (h1.symm.trans h2)
      · simp only [inr_mem_nbd, Set.mem_sdiff] at h1 h2
        exact h1.2 h2.1
  · refine ⟨nbd A (A.val \ {s}), {Sum.inr s}, isOpen_nbd A ?_, isOpen_singleton_inr s,
      inl_mem_nbd.2 rfl, rfl, disjoint_singleton_right.2 ?_⟩
    · exact (finite_singleton s).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
    · simp
  · refine ⟨{Sum.inr r}, nbd B (B.val \ {r}), isOpen_singleton_inr r, isOpen_nbd B ?_,
      rfl, inl_mem_nbd.2 rfl, disjoint_singleton_left.2 ?_⟩
    · exact (finite_singleton r).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
    · simp
  · refine ⟨{Sum.inr r}, {Sum.inr s}, isOpen_singleton_inr r, isOpen_singleton_inr s, rfl, rfl,
      disjoint_singleton.2 hxy⟩

/-- Each point has a compact open neighbourhood avoiding any other given point. -/
theorem exists_compact_open_nhds_notMem {y x : Burke} (hyx : y ≠ x) :
    ∃ W : Set Burke, IsCompact W ∧ IsOpen W ∧ y ∈ W ∧ x ∉ W := by
  rcases y with A | r
  · rcases x with B | s
    · refine ⟨nbd A A.val, isCompact_nbd A subset_rfl, isOpen_nbd A (by simp),
        inl_mem_nbd.2 rfl, fun h => hyx (congrArg _ (inl_mem_nbd.1 h).symm)⟩
    · refine ⟨nbd A (A.val \ {s}), isCompact_nbd A sdiff_subset, isOpen_nbd A ?_,
        inl_mem_nbd.2 rfl, by simp⟩
      exact (finite_singleton s).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
  · exact ⟨{Sum.inr r}, isCompact_singleton, isOpen_singleton_inr r, rfl, Ne.symm hyx⟩

/-- Compact sets are separated from outside points by compact open sets. -/
theorem exists_compact_open_sep {K : Set Burke} (hK : IsCompact K) {x : Burke} (hx : x ∉ K) :
    ∃ V : Set Burke, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V := by
  have hW (y : K) := exists_compact_open_nhds_notMem (fun h : y.val = x => hx (h ▸ y.property))
  choose W hWc hWo hyW hxW using hW
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo fun y hy => mem_iUnion.2 ⟨⟨y, hy⟩, hyW _⟩
  refine ⟨⋃ i ∈ t, W i, t.isCompact_biUnion fun i _ => hWc i,
    isOpen_biUnion fun i _ => hWo i, ht, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun i _ => hxW i

/-- The basic neighbourhood `M(A, ε)`. -/
def bnbd (A : Idx) (ε : ℝ) : Set Burke := nbd A (A.val ∩ ball (lim A) ε)

/-- The basic neighbourhoods are compact. -/
theorem isCompact_bnbd (A : Idx) (ε : ℝ) : IsCompact (bnbd A ε) :=
  isCompact_nbd A inter_subset_left

/-- The basic neighbourhoods of positive radius are open. -/
theorem isOpen_bnbd (A : Idx) {ε : ℝ} (hε : 0 < ε) : IsOpen (bnbd A ε) := by
  refine isOpen_nbd A ?_
  have hfin := eventually_cofinite.1 ((tendsto_lim A).eventually (ball_mem_nhds _ hε))
  refine (hfin.image Subtype.val).subset ?_
  rintro r ⟨hr, hrb⟩
  exact ⟨⟨r, hr⟩, fun h => hrb ⟨hr, h⟩, rfl⟩

/-- The only non-isolated point of `bnbd A ε` is `inl A`. -/
theorem inl_mem_bnbd_iff {A B : Idx} {ε : ℝ} : Sum.inl B ∈ bnbd A ε ↔ B = A := inl_mem_nbd

/-- An isolated point `inr r` of `bnbd A ε` has `r ∈ A` within `ε` of the limit of `A`. -/
theorem inr_mem_bnbd {A : Idx} {ε r : ℝ} (h : Sum.inr r ∈ bnbd A ε) :
    r ∈ A.val ∧ dist r (lim A) < ε :=
  inr_mem_nbd.1 h

/-- An open set containing `inl A` contains `inr r` for all but finitely many `r ∈ A`. -/
theorem finite_of_isOpen {U : Set Burke} (hU : IsOpen U) {A : Idx} (hA : Sum.inl A ∈ U) :
    {r ∈ A.val | Sum.inr r ∉ U}.Finite := hU A hA

/-- Every infinite bounded set of reals contains an admissible set. -/
theorem exists_admissible_subset {T : Set ℝ} (hT : T.Infinite) (hb : Bornology.IsBounded T) :
    ∃ B ⊆ T, Admissible B := by
  set e := hT.natEmbedding
  set u : ℕ → ℝ := fun n => (e n).val
  have hu : Function.Injective u := fun m n h => e.injective (Subtype.ext h)
  obtain ⟨L, -, φ, hφ, hlim⟩ := tendsto_subseq_of_bounded hb (x := u) fun n => (e n).property
  set v := u ∘ φ
  have hv : Function.Injective v := hu.comp hφ.injective
  refine ⟨v '' {n | v n ≠ L}, ?_, ?_, L, ?_, ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    exact (e (φ n)).property
  · refine (infinite_of_finite_compl ?_).image hv.injOn
    refine Subsingleton.finite fun m hm n hn => hv ?_
    simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hm hn
    rw [hm, hn]
  · rintro ⟨n, hn, h⟩
    exact hn h
  · rw [tendsto_def]
    intro U hU
    rw [← Nat.cofinite_eq_atTop] at hlim
    have hfin : {n | v n ∉ U}.Finite := eventually_cofinite.1 (hlim.eventually hU)
    rw [mem_cofinite]
    refine ((hfin.image v).preimage Subtype.val_injective.injOn).subset ?_
    intro x hx
    obtain ⟨n, -, hn⟩ := x.property
    exact ⟨n, show v n ∉ U by rw [hn]; exact hx, hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3854

end
end _Consolidated_017

-- Source: TbeOp3948/Construction.lean
section _Consolidated_018

/-!
# A quasigroup with continuous multiplication and separately continuous divisions

This file answers van Douwen's question from Pearl (ed.), *Problems from Topology Proceedings*,
Topology Atlas 2003, Contributed Problems L5(2): is there a quasigroup carrying a topology in
which the multiplication is jointly continuous and both divisions are separately continuous but
not jointly continuous? The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean. Not claimed as
new. Not checked by a human.

Let `S = ℤ^ℕ` with the product of discrete topologies, and say that `s` lies in the `k`-th
piece `C k` when its first nonzero coordinate is the `k`-th one. Let `V` be the group of
finitely supported real sequences with the sup norm. For `s a : S` the map `H s a : V → V`
multiplies the `k`-th coordinate by `1 / (k + 2)` whenever `s` and `a` both lie in `C k`, and
fixes the other coordinates. On `G = S × V` put
* `(s, x) * (t, y) = (s + t, x + H s (s + t) y)`,
* `ldiv (s, x) (a, b) = (a - s, (H s a)⁻¹ (b - x))`,
* `rdiv (a, b) (t, y) = (a - t, b - H (a - t) a y)`.

Since every `H s a` is a sup-norm contraction and `(s, a) ↦ H s a y` is locally constant for
each finitely supported `y`, the multiplication and `rdiv` are jointly continuous. For fixed `s`
at most one piece contains `s`, so `(H s a)⁻¹` is bounded and locally constant in `a`; hence
`ldiv` is separately continuous. Along `c n = Pi.single n 1 → 0` we have
`ldiv (c n, 0) (c n, H (c n) (c n) e n) = (0, e n)`, where `e n` is the `n`-th unit vector
and `H (c n) (c n) e n = e n / (n + 2) → 0`, so `ldiv` is not jointly continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

/-! ### The coordinate group `S` and its pieces -/

/-- The group `S = ℤ^ℕ` with the product of discrete topologies. -/
abbrev S : Type := ℕ → ℤ

/-- `s` lies in the `k`-th piece: its first nonzero coordinate is the `k`-th one. -/
def InC (k : ℕ) (s : S) : Prop := s k ≠ 0 ∧ ∀ j < k, s j = 0

/-- A point of `S` lies in at most one piece. -/
theorem InC.unique {k l : ℕ} {s : S} (hk : InC k s) (hl : InC l s) : k = l := by
  rcases lt_trichotomy k l with h | h | h
  · exact absurd (hl.2 k h) hk.1
  · exact h
  · exact absurd (hk.2 l h) hl.1

/-- Each piece is clopen: near any point, membership in the `k`-th piece does not change. -/
theorem eventually_inC_iff (k : ℕ) (s₀ : S) : ∀ᶠ s in 𝓝 s₀, (InC k s ↔ InC k s₀) := by
  have h : ∀ᶠ s in 𝓝 s₀, ∀ j ∈ Finset.range (k + 1), s j = s₀ j := by
    rw [eventually_all_finset]
    intro j _
    exact ((continuous_apply j).tendsto s₀).eventually ((isOpen_discrete {s₀ j}).mem_nhds rfl)
  filter_upwards [h] with s hs
  have e : ∀ j ≤ k, s j = s₀ j := fun j hj => hs j (Finset.mem_range_succ_iff.2 hj)
  unfold InC
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by rwa [← e k le_rfl], fun j hj => by rw [← e j hj.le]; exact h2 j hj⟩
  · rintro ⟨h1, h2⟩
    exact ⟨by rwa [e k le_rfl], fun j hj => by rw [e j hj.le]; exact h2 j hj⟩

/-! ### The group `V` of finitely supported sequences -/

/-- The finitely supported bounded real sequences. -/
def finSub : AddSubgroup (ℕ →ᵇ ℝ) where
  carrier := {f | ∃ N, ∀ k, N ≤ k → f k = 0}
  add_mem' := by
    rintro f g ⟨M, hf⟩ ⟨N, hg⟩
    exact ⟨max M N, fun k hk => by
      simp [hf k (le_of_max_le_left hk), hg k (le_of_max_le_right hk)]⟩
  zero_mem' := ⟨0, fun _ _ => rfl⟩
  neg_mem' := by
    rintro f ⟨N, hf⟩
    exact ⟨N, fun k hk => by simp [hf k hk]⟩

/-- The group `V` of finitely supported real sequences with the sup norm. -/
abbrev V : Type := ↥finSub

/-- The `k`-th coordinate of an element of `V`. -/
abbrev V.coord (y : V) (k : ℕ) : ℝ := (y : ℕ →ᵇ ℝ) k

/-- The element of `V` given by a finitely supported sequence. -/
noncomputable def ofFin (f : ℕ → ℝ) (h : ∃ N, ∀ k, N ≤ k → f k = 0) : V :=
  ⟨BoundedContinuousFunction.mkOfDiscrete f (2 * ∑ k ∈ Finset.range h.choose, |f k|) (by
    have hb : ∀ k, |f k| ≤ ∑ k ∈ Finset.range h.choose, |f k| := by
      intro k
      by_cases hk : k < h.choose
      · exact Finset.single_le_sum (f := fun k => |f k|) (fun _ _ => abs_nonneg _)
          (Finset.mem_range.2 hk)
      · rw [h.choose_spec k (not_lt.1 hk), abs_zero]
        exact Finset.sum_nonneg fun _ _ => abs_nonneg _
    intro x y
    have := dist_triangle (f x) 0 (f y)
    simp only [Real.dist_eq, sub_zero, zero_sub, abs_neg] at this
    rw [Real.dist_eq]
    linarith [hb x, hb y]), h⟩

/-- The coordinates of the zero vector vanish. -/
@[simp] theorem coord_zero (k : ℕ) : (0 : V).coord k = 0 := rfl

/-- The coordinates of a difference are the differences of the coordinates. -/
@[simp] theorem coord_sub (y z : V) (k : ℕ) : (y - z).coord k = y.coord k - z.coord k := rfl

/-- The coordinates of a sum are the sums of the coordinates. -/
@[simp] theorem coord_add (y z : V) (k : ℕ) : (y + z).coord k = y.coord k + z.coord k := rfl

/-- The coordinates of `ofFin f h` are the values of `f`. -/
@[simp] theorem ofFin_coord (f : ℕ → ℝ) (h : ∃ N, ∀ k, N ≤ k → f k = 0) (k : ℕ) :
    (ofFin f h).coord k = f k := rfl

/-- Two elements of `V` with the same coordinates are equal. -/
theorem V.ext' {y z : V} (h : ∀ k, y.coord k = z.coord k) : y = z :=
  Subtype.ext (BoundedContinuousFunction.ext h)

/-- Coordinatewise multiplication of an element of `V` by a real sequence. -/
noncomputable def scale (w : ℕ → ℝ) (y : V) : V :=
  ofFin (fun k => w k * y.coord k) (by
    obtain ⟨N, hN⟩ := y.property
    exact ⟨N, fun k hk => by simp [hN k hk]⟩)

/-- The coordinates of `scale w y`. -/
@[simp] theorem scale_coord (w : ℕ → ℝ) (y : V) (k : ℕ) :
    (scale w y).coord k = w k * y.coord k := rfl

/-- Scaling by mutually inverse multipliers cancels. -/
theorem scale_scale {w w' : ℕ → ℝ} (h : ∀ k, w k * w' k = 1) (y : V) :
    scale w (scale w' y) = y :=
  V.ext' fun k => by simp [← mul_assoc, h]

/-- Scaling fixes the zero vector. -/
theorem scale_zero (w : ℕ → ℝ) : scale w 0 = 0 :=
  V.ext' fun k => by simp

/-- Coordinatewise multiplication, jointly in the multiplier and the vector, is continuous as
soon as the multipliers are locally bounded and each coordinate of them is locally constant. -/
theorem continuous_scale {X : Type*} [TopologicalSpace X] (w : X → ℕ → ℝ)
    (hB : ∀ x₀, ∃ B, ∀ᶠ x in 𝓝 x₀, ∀ k, |w x k| ≤ B)
    (hloc : ∀ x₀ k, ∀ᶠ x in 𝓝 x₀, w x k = w x₀ k) :
    Continuous (fun p : X × V => scale (w p.1) p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x₀, y₀⟩
  obtain ⟨B, hB⟩ := hB x₀
  obtain ⟨N, hN⟩ := y₀.property
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  have hB' : 0 < |B| + 1 := by positivity
  have h1 : ∀ᶠ p : X × V in 𝓝 (x₀, y₀),
      (∀ k, |w p.1 k| ≤ B) ∧ ∀ k ∈ Finset.range N, w p.1 k = w x₀ k :=
    (continuous_fst.tendsto (x₀, y₀)).eventually
      (hB.and ((eventually_all_finset _).2 fun k _ => hloc x₀ k))
  have h2 : ∀ᶠ p : X × V in 𝓝 (x₀, y₀), dist p.2 y₀ < ε / (|B| + 1) :=
    (continuous_snd.tendsto (x₀, y₀)).eventually (Metric.ball_mem_nhds _ (div_pos hε hB'))
  filter_upwards [h1, h2] with ⟨x, y⟩ ⟨hb, hl⟩ hd
  have key : dist (scale (w x) y) (scale (w x₀) y₀) ≤ (|B| + 1) * dist y y₀ := by
    rw [Subtype.dist_eq, BoundedContinuousFunction.dist_le (by positivity)]
    intro k
    have hwk : w x k * y₀.coord k = w x₀ k * y₀.coord k := by
      by_cases hk : k < N
      · rw [hl k (Finset.mem_range.2 hk)]
      · simp [V.coord, hN k (not_lt.1 hk)]
    have hy := BoundedContinuousFunction.dist_coe_le_dist (f := (y : ℕ →ᵇ ℝ)) (g := y₀) k
    rw [Real.dist_eq] at hy
    change dist ((scale (w x) y).coord k) ((scale (w x₀) y₀).coord k) ≤ _
    rw [scale_coord, scale_coord, ← hwk, Real.dist_eq, ← mul_sub, abs_mul, Subtype.dist_eq]
    exact mul_le_mul (by linarith [hb k, le_abs_self B]) hy (abs_nonneg _) hB'.le
  calc dist (scale (w x) y) (scale (w x₀) y₀) ≤ (|B| + 1) * dist y y₀ := key
    _ < (|B| + 1) * (ε / (|B| + 1)) := mul_lt_mul_of_pos_left hd hB'
    _ = ε := by field_simp

/-! ### The multipliers -/

open scoped Classical in
/-- The multiplier of `H s a`: coordinate `k` is multiplied by `1 / (k + 2)` when `s` and `a`
both lie in the `k`-th piece, and by `1` otherwise. -/
noncomputable def mult (s a : S) (k : ℕ) : ℝ := if InC k s ∧ InC k a then 1 / ((k : ℝ) + 2) else 1

open scoped Classical in
/-- The multiplier of the inverse of `H s a`. -/
noncomputable def invMult (s a : S) (k : ℕ) : ℝ := if InC k s ∧ InC k a then (k : ℝ) + 2 else 1

/-- The two multipliers are inverse to each other. -/
theorem mult_mul_invMult (s a : S) (k : ℕ) : mult s a k * invMult s a k = 1 := by
  unfold mult invMult
  split_ifs
  · exact one_div_mul_cancel (by positivity)
  · exact one_mul 1

/-- The two multipliers are inverse to each other. -/
theorem invMult_mul_mult (s a : S) (k : ℕ) : invMult s a k * mult s a k = 1 := by
  rw [mul_comm, mult_mul_invMult]

/-- The inverse multiplier is symmetric in its two arguments. -/
theorem invMult_comm (s a : S) : invMult s a = invMult a s := by
  funext k
  unfold invMult
  split_ifs <;> tauto

/-- Every multiplier of `H s a` has absolute value at most `1`. -/
theorem abs_mult_le (s a : S) (k : ℕ) : |mult s a k| ≤ 1 := by
  unfold mult
  split_ifs
  · rw [abs_of_pos (by positivity), div_le_one (by positivity)]
    linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  · simp

/-- For fixed `s`, the inverse multipliers are bounded, since `s` lies in at most one piece. -/
theorem invMult_bounded (s : S) : ∃ B, ∀ a k, |invMult s a k| ≤ B := by
  by_cases h : ∃ n, InC n s
  · obtain ⟨n, hn⟩ := h
    refine ⟨(n : ℝ) + 2, fun a k => ?_⟩
    unfold invMult
    split_ifs with hk
    · rw [hk.1.unique hn, abs_of_pos (by positivity)]
    · rw [abs_one]
      linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  · refine ⟨1, fun a k => ?_⟩
    unfold invMult
    split_ifs with hk
    · exact absurd ⟨k, hk.1⟩ h
    · rw [abs_one]

/-- Each coordinate of the multiplier of `H s a` is locally constant in `(s, a)`. -/
theorem eventually_mult_eq (s₀ a₀ : S) (k : ℕ) :
    ∀ᶠ p : S × S in 𝓝 (s₀, a₀), mult p.1 p.2 k = mult s₀ a₀ k := by
  filter_upwards [(continuous_fst.tendsto (s₀, a₀)).eventually (eventually_inC_iff k s₀),
    (continuous_snd.tendsto (s₀, a₀)).eventually (eventually_inC_iff k a₀)] with p h1 h2
  unfold mult
  split_ifs <;> tauto

/-- Each coordinate of the inverse multiplier is locally constant in the second argument. -/
theorem eventually_invMult_eq (s a₀ : S) (k : ℕ) :
    ∀ᶠ a in 𝓝 a₀, invMult s a k = invMult s a₀ k := by
  filter_upwards [eventually_inC_iff k a₀] with a h
  unfold invMult
  split_ifs <;> tauto

/-- The map `(s, a, y) ↦ H s a y` is continuous. -/
theorem continuous_scale_mult :
    Continuous (fun p : (S × S) × V => scale (mult p.1.1 p.1.2) p.2) :=
  continuous_scale (fun p : S × S => mult p.1 p.2)
    (fun _ => ⟨1, Eventually.of_forall fun p k => abs_mult_le p.1 p.2 k⟩)
    (fun p k => eventually_mult_eq p.1 p.2 k)

/-- For fixed `s`, the map `(a, z) ↦ (H s a)⁻¹ z` is continuous. -/
theorem continuous_scale_invMult (s : S) :
    Continuous (fun p : S × V => scale (invMult s p.1) p.2) := by
  obtain ⟨B, hB⟩ := invMult_bounded s
  exact continuous_scale (fun a => invMult s a)
    (fun _ => ⟨B, Eventually.of_forall fun a k => hB a k⟩)
    (fun a k => eventually_invMult_eq s a k)

/-! ### The quasigroup -/

/-- The underlying space `G = S × V` of the quasigroup. -/
abbrev G : Type := S × V

/-- The multiplication `(s, x) * (t, y) = (s + t, x + H s (s + t) y)`. -/
noncomputable def mul (p q : G) : G := (p.1 + q.1, p.2 + scale (mult p.1 (p.1 + q.1)) q.2)

/-- The left division: `ldiv b a` is the unique `x` with `mul b x = a`. -/
noncomputable def ldiv (p q : G) : G := (q.1 - p.1, scale (invMult p.1 q.1) (q.2 - p.2))

/-- The right division: `rdiv a b` is the unique `x` with `mul x b = a`. -/
noncomputable def rdiv (p q : G) : G := (p.1 - q.1, p.2 - scale (mult (p.1 - q.1) p.1) q.2)

/-- `mul (rdiv a b) b = a`. -/
theorem mul_rdiv (a b : G) : mul (rdiv a b) b = a := by
  obtain ⟨a₁, a₂⟩ := a
  simp [mul, rdiv]

/-- `rdiv a b` is the only solution of `mul x b = a`. -/
theorem eq_rdiv_of_mul_eq {a b x : G} (h : mul x b = a) : x = rdiv a b := by
  subst h
  obtain ⟨x₁, x₂⟩ := x
  simp [mul, rdiv]

/-- `mul b (ldiv b a) = a`. -/
theorem mul_ldiv (a b : G) : mul b (ldiv b a) = a := by
  obtain ⟨a₁, a₂⟩ := a
  simp [mul, ldiv, scale_scale (mult_mul_invMult _ _)]

/-- `ldiv b a` is the only solution of `mul b x = a`. -/
theorem eq_ldiv_of_mul_eq {a b x : G} (h : mul b x = a) : x = ldiv b a := by
  subst h
  obtain ⟨x₁, x₂⟩ := x
  simp [mul, ldiv, scale_scale (invMult_mul_mult _ _)]

/-- The multiplication is jointly continuous. -/
theorem continuous_mul' : Continuous (fun p : G × G => mul p.1 p.2) := by
  have h := continuous_scale_mult.comp
    (by fun_prop : Continuous fun p : G × G => ((p.1.1, p.1.1 + p.2.1), p.2.2))
  exact (by fun_prop : Continuous fun p : G × G => p.1.1 + p.2.1).prodMk
    ((by fun_prop : Continuous fun p : G × G => p.1.2).add h)

/-- The right division is jointly continuous. -/
theorem continuous_rdiv : Continuous (fun p : G × G => rdiv p.1 p.2) := by
  have h := continuous_scale_mult.comp
    (by fun_prop : Continuous fun p : G × G => ((p.1.1 - p.2.1, p.1.1), p.2.2))
  exact (by fun_prop : Continuous fun p : G × G => p.1.1 - p.2.1).prodMk
    ((by fun_prop : Continuous fun p : G × G => p.1.2).sub h)

/-- The left division is continuous in its second argument. -/
theorem continuous_ldiv_right (p : G) : Continuous (fun q => ldiv p q) := by
  have h := (continuous_scale_invMult p.1).comp
    (by fun_prop : Continuous fun q : G => (q.1, q.2 - p.2))
  exact (by fun_prop : Continuous fun q : G => q.1 - p.1).prodMk h

/-- The left division is continuous in its first argument. -/
theorem continuous_ldiv_left (q : G) : Continuous (fun p => ldiv p q) := by
  have h := (continuous_scale_invMult q.1).comp
    (by fun_prop : Continuous fun p : G => (p.1, q.2 - p.2))
  refine (by fun_prop : Continuous fun p : G => q.1 - p.1).prodMk ?_
  convert h using 2 with p
  simp only [Function.comp_apply, invMult_comm]

/-! ### The left division is not jointly continuous -/

/-- The `n`-th unit vector of `V`. -/
noncomputable def unitVec (n : ℕ) : V :=
  ofFin (Pi.single n 1) ⟨n + 1, fun k hk => Pi.single_eq_of_ne (by omega) 1⟩

/-- The point of `S` whose only nonzero coordinate is a `1` at place `n`. -/
def c (n : ℕ) : S := Pi.single n 1

/-- The point `c n` lies in the `n`-th piece. -/
theorem inC_c (n : ℕ) : InC n (c n) :=
  ⟨by simp [c], fun j hj => Pi.single_eq_of_ne (by omega) 1⟩

/-- The points `c n` tend to `0` in `S`. -/
theorem tendsto_c : Tendsto c atTop (𝓝 0) := by
  refine tendsto_pi_nhds.2 fun j => tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop j] with n hn
  have : j ≠ n := by omega
  simp [c, this]

/-- The vectors `H (c n) (c n) (e n) = e n / (n + 2)` tend to `0`. -/
theorem tendsto_scale_unitVec :
    Tendsto (fun n => scale (mult (c n) (c n)) (unitVec n)) atTop (𝓝 0) := by
  rw [tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero (fun _ => dist_nonneg) (fun n => ?_)
    tendsto_one_div_add_atTop_nhds_zero_nat
  rw [Subtype.dist_eq, BoundedContinuousFunction.dist_le (by positivity)]
  intro k
  change dist ((scale (mult (c n) (c n)) (unitVec n)).coord k) ((0 : V).coord k) ≤ _
  rw [scale_coord, coord_zero, Real.dist_eq, sub_zero]
  by_cases hk : k = n
  · subst hk
    have hm : mult (c k) (c k) k = 1 / ((k : ℝ) + 2) := by
      unfold mult
      split_ifs with h
      · rfl
      · exact absurd ⟨inC_c k, inC_c k⟩ h
    simp only [unitVec, ofFin_coord, Pi.single_eq_same, mul_one, hm]
    rw [abs_of_pos (by positivity)]
    gcongr
    norm_num
  · have : (unitVec n).coord k = 0 := by simp [unitVec, Pi.single_eq_of_ne hk]
    rw [this, mul_zero, abs_zero]
    positivity

/-- The left division is not jointly continuous. -/
theorem not_continuous_ldiv : ¬ Continuous (fun p : G × G => ldiv p.1 p.2) := by
  intro hc
  have hu : Tendsto (fun n => (((c n, 0), (c n, scale (mult (c n) (c n)) (unitVec n))) : G × G))
      atTop (𝓝 ((0, 0), (0, 0))) :=
    (tendsto_c.prodMk_nhds tendsto_const_nhds).prodMk_nhds
      (tendsto_c.prodMk_nhds tendsto_scale_unitVec)
  have h := (continuous_snd.tendsto _).comp ((hc.tendsto _).comp hu)
  have e1 : ∀ n, (ldiv (c n, 0) (c n, scale (mult (c n) (c n)) (unitVec n))).2 = unitVec n :=
    fun n => by simp [ldiv, scale_scale (invMult_mul_mult _ _)]
  have e0 : (ldiv ((0 : S), (0 : V)) ((0 : S), (0 : V))).2 = 0 := by
    simp [ldiv, scale_zero]
  simp only [Function.comp_def, e1, e0] at h
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.1 h) 1 one_pos
  have h1 := BoundedContinuousFunction.dist_coe_le_dist (f := (unitVec n : ℕ →ᵇ ℝ))
    (g := ((0 : V) : ℕ →ᵇ ℝ)) n
  have h2 : dist ((unitVec n : ℕ →ᵇ ℝ) n) (((0 : V) : ℕ →ᵇ ℝ) n) = 1 := by
    change dist ((unitVec n).coord n) ((0 : V).coord n) = 1
    simp [unitVec]
  rw [← Subtype.dist_eq] at h1
  linarith [hn n le_rfl]

end TopologyByExample.OpenProblems.Solutions.TbeOp3948

end
end _Consolidated_018

-- Source: TbeOp4004/Checker.lean
section _Consolidated_019

/-!
# A certified search for fixed-point-free monotone maps of a finite poset

A finite poset is coded by a list `es` of natural numbers and a Boolean relation `le` on `ℕ`. The
function `NoFpfExt le es order asg` runs a plain backtracking search: it assigns values to the
points of `order` one at a time, each value a point of `es` different from the point itself and
compatible with monotonicity against the assignments made so far (the list `asg`), and returns
`true` exactly when no complete assignment survives. `noFpfExt_sound` proves that a `true` answer
rules out every fixed-point-free monotone self-map extending `asg`, and `fixedPoint_of_noFpfExt`
transfers this to the subtype of a poset carved out by a coded subset. The search is meant to be
evaluated by the kernel (`decide +kernel`) on small concrete posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4004

/-- Assigning the value `v` to the point `x` is compatible with monotonicity against every
assignment `(y, w)` in `asg`: `y ≤ x` forces `w ≤ v`, and `x ≤ y` forces `v ≤ w`. -/
def Consistent (le : ℕ → ℕ → Bool) (asg : List (ℕ × ℕ)) (x v : ℕ) : Bool :=
  asg.all fun p => (!le p.1 x || le p.2 v) && (!le x p.1 || le v p.2)

/-- `NoFpfExt le es order asg = true` when no assignment of values in `es` to the points of
`order`, each value different from its point and compatible with monotonicity (relative to `le`)
against `asg` and against each other, exists. -/
def NoFpfExt (le : ℕ → ℕ → Bool) (es : List ℕ) : List ℕ → List (ℕ × ℕ) → Bool
  | [], _ => false
  | x :: rest, asg =>
    es.all fun v => v == x || !Consistent le asg x v || NoFpfExt le es rest ((x, v) :: asg)

/-- Soundness of the search: if it answers `true`, every map `f` sending `es` into itself,
monotone on `es` for `le`, and agreeing with `asg`, has a fixed point in `es`. -/
theorem noFpfExt_sound (le : ℕ → ℕ → Bool) (es : List ℕ) (f : ℕ → ℕ)
    (hmaps : ∀ x ∈ es, f x ∈ es)
    (hmono : ∀ x ∈ es, ∀ y ∈ es, le x y = true → le (f x) (f y) = true) :
    ∀ (order : List ℕ) (asg : List (ℕ × ℕ)), NoFpfExt le es order asg = true →
      (∀ x ∈ order, x ∈ es) → (∀ p ∈ asg, p.1 ∈ es ∧ f p.1 = p.2) → ∃ x ∈ es, f x = x
  | [], _, h, _, _ => by simp [NoFpfExt] at h
  | x :: rest, asg, h, hord, hasg => by
    have hx : x ∈ es := hord x List.mem_cons_self
    have hv := List.all_eq_true.mp h (f x) (hmaps x hx)
    simp only [Bool.or_eq_true, beq_iff_eq, Bool.not_eq_true'] at hv
    rcases hv with (hv | hv) | hv
    · exact ⟨x, hx, hv⟩
    · have hc : Consistent le asg x (f x) = true := by
        refine List.all_eq_true.mpr fun p hp => ?_
        obtain ⟨hp1, hp2⟩ := hasg p hp
        simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true']
        rw [← hp2]
        constructor
        · cases h1 : le p.1 x
          · exact Or.inl rfl
          · exact Or.inr (hmono _ hp1 _ hx h1)
        · cases h1 : le x p.1
          · exact Or.inl rfl
          · exact Or.inr (hmono _ hx _ hp1 h1)
      rw [hc] at hv
      exact absurd hv (by decide)
    · refine noFpfExt_sound le es f hmaps hmono rest ((x, f x) :: asg) hv
        (fun y hy => hord y (List.mem_cons_of_mem _ hy)) ?_
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact ⟨hx, rfl⟩
      · exact hasg p hp

/-- Transfer of the search to a subset of a poset. Let `code : X → ℕ` be injective, with `le`
reflecting the order, and let the list `es` list exactly the codes of the points of `S`. If the
search over `es` (in the order `es`) answers `true`, then every monotone self-map of the subtype
`↥S` has a fixed point. -/
theorem fixedPoint_of_noFpfExt {X : Type*} [PartialOrder X] (code : X → ℕ)
    (hcode : Injective code) (le : ℕ → ℕ → Bool)
    (hle : ∀ a b : X, a ≤ b ↔ le (code a) (code b) = true) (S : Set X) (es : List ℕ)
    (hes : ∀ n ∈ es, ∃ x ∈ S, code x = n) (hS : ∀ x ∈ S, code x ∈ es)
    (hchk : NoFpfExt le es es [] = true) (f : ↥S → ↥S) (hf : Monotone f) :
    ∃ x, f x = x := by
  classical
  let F : ℕ → ℕ := fun n =>
    if h : ∃ x : ↥S, code x = n then code (f (Classical.choose h)) else 0
  have hF : ∀ x : ↥S, F (code x) = code (f x) := by
    intro x
    have h : ∃ y : ↥S, code y = code x := ⟨x, rfl⟩
    have hy : Classical.choose h = x := Subtype.ext (hcode (Classical.choose_spec h))
    simp only [F, h, ↓reduceDIte, hy]
  have hpt : ∀ n ∈ es, ∃ x : ↥S, code x = n := by
    intro n hn
    obtain ⟨x, hx, rfl⟩ := hes n hn
    exact ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨n, hn, hfix⟩ := noFpfExt_sound le es F
    (by
      intro n hn
      obtain ⟨x, rfl⟩ := hpt n hn
      rw [hF]
      exact hS _ (f x).property)
    (by
      intro n hn m hm hnm
      obtain ⟨x, rfl⟩ := hpt n hn
      obtain ⟨y, rfl⟩ := hpt m hm
      rw [hF, hF, ← hle]
      exact hf ((hle x y).mpr hnm))
    es [] hchk (fun _ h => h) (by simp)
  obtain ⟨x, rfl⟩ := hpt n hn
  rw [hF] at hfix
  exact ⟨x, Subtype.ext (hcode hfix)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4004

end
end _Consolidated_019

-- Source: TbeOp4041/Wedge.lean
section _Consolidated_020

/-!
# A tree cover on three copies of a continuum attached at a point

The finite wedge of three copies of a tree is again a tree. Its edges are the
three disjoint copies of the old edges, and the three root vertices become one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-- Three pointed sets with their base points identified. -/
abbrev Nodes {V : Type} (p : V) := Option (Fin 3 × {v : V // v ≠ p})

/-- Place a point on one of the three branches. -/
def put {V : Type} (p : V) (i : Fin 3) (a : V) : Nodes p := by
  classical
  exact if h : a = p then none else some (i, ⟨a, h⟩)

@[simp] theorem put_root {V : Type} (p : V) (i : Fin 3) : put p i p = none := by
  simp [put]

/-- Forget the branch. -/
def fold {V : Type} (p : V) : Nodes p → V
  | none => p
  | some z => z.2.val

@[simp] theorem fold_put {V : Type} (p : V) (i : Fin 3) (a : V) : fold p (put p i a) = a := by
  classical
  by_cases h : a = p <;> simp [put, fold, h]

theorem put_eq {V : Type} {p a b : V} {i j : Fin 3} :
    put p i a = put p j b ↔ a = b ∧ (i = j ∨ a = p) := by
  classical
  constructor
  · intro h
    have he : a = b := by simpa using congrArg (fold p) h
    subst b
    refine ⟨rfl, ?_⟩
    by_cases ha : a = p
    · exact Or.inr ha
    · exact Or.inl (by simpa [put, ha] using h)
  · rintro ⟨rfl, h | h⟩ <;> simp [h]

theorem exists_put {V : Type} {p : V} (z : Nodes p) : ∃ i a, put p i a = z := by
  cases z with
  | none => exact ⟨0, p, put_root _ _⟩
  | some z => exact ⟨z.1, z.2.val, by simp [put, z.2.property]⟩

/-- The graph whose edges lie in one branch and are old graph edges there. -/
def graph {V : Type} (G : SimpleGraph V) (p : V) : SimpleGraph (Nodes p) where
  Adj z w := ∃ i a b, put p i a = z ∧ put p i b = w ∧ G.Adj a b
  symm := by constructor; rintro _ _ ⟨i, a, b, rfl, rfl, hab⟩; exact ⟨i, b, a, rfl, rfl, hab.symm⟩
  loopless := by
    constructor
    intro z
    rintro ⟨i, a, b, ha, hb, hab⟩
    exact hab.ne (put_eq.mp (ha.trans hb.symm)).1

/-- Inclusion of each of the three copies into the graph. -/
def putHom {V : Type} (G : SimpleGraph V) (p : V) (i : Fin 3) : G →g graph G p where
  toFun := put p i
  map_rel' := fun {a b} hab => ⟨i, a, b, rfl, rfl, hab⟩

theorem graph_connected {V : Type} {G : SimpleGraph V} (hG : G.Connected) (p : V) :
    (graph G p).Connected := by
  have h (z : Nodes p) : (graph G p).Reachable none z := by
    obtain ⟨i, a, rfl⟩ := exists_put z
    rw [← put_root p i]
    exact (hG.preconnected p a).map (putHom G p i)
  exact ⟨fun z w => (h z).symm.trans (h w)⟩

/-- Every edge comes from one of the three copies. -/
def edge {V : Type} (G : SimpleGraph V) (p : V) (e : Fin 3 × G.edgeSet) :
    (graph G p).edgeSet := (putHom G p e.1).mapEdgeSet e.2

theorem edge_bijective {V : Type} (G : SimpleGraph V) (p : V) : Bijective (edge G p) := by
  constructor
  · rintro ⟨i, ⟨e, he⟩⟩ ⟨j, ⟨f, hf⟩⟩ h
    have hu := congrArg Subtype.val h
    change Sym2.map (put p i) e = Sym2.map (put p j) f at hu
    have hef := congrArg (Sym2.map (fold p)) hu
    simp only [Sym2.map_map, Function.comp_def, fold_put, Sym2.map_id', id_eq] at hef
    subst f
    suffices i = j by subst j; rfl
    clear h
    induction e using Sym2.ind with
    | _ a b =>
      change G.Adj a b at he
      rw [Sym2.map_mk, Sym2.map_mk, Sym2.eq_iff] at hu
      obtain ⟨h1, h2⟩ | ⟨h1, _⟩ := hu
      · rcases (put_eq.mp h1).2 with h | h <;> obtain ht | ht := (put_eq.mp h2).2
        · exact h
        · exact h
        · exact ht
        · exact (he.ne (h.trans ht.symm)).elim
      · exact (he.ne (put_eq.mp h1).1).elim
  · rintro ⟨e, he⟩
    induction e using Sym2.ind with
    | _ z w =>
      change (graph G p).Adj z w at he
      obtain ⟨i, a, b, rfl, rfl, hab⟩ := he
      exact ⟨(i, ⟨s(a, b), hab⟩), rfl⟩

theorem graph_isTree {V : Type} [Finite V] {G : SimpleGraph V} (hG : G.IsTree) (p : V) :
    (graph G p).IsTree := by
  classical
  let _ := Fintype.ofFinite V
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨graph_connected hG.connected p, ?_⟩
  have old := hG.ncard_edgeSet_add_one
  rw [← Nat.card_coe_set_eq] at old
  rw [← Nat.card_congr (Equiv.ofBijective _ (edge_bijective G p)), Nat.card_prod, Nat.card_fin]
  have hv : Nat.card (Nodes p) = 3 * (Fintype.card V - 1) + 1 := by
    simp [Nodes, Nat.card_eq_fintype_card, Fintype.card_subtype_compl]
  rw [hv]
  rw [Nat.card_eq_fintype_card (α := V)] at old
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end
end _Consolidated_020

-- Source: TbeOp4200/Defs.lean
section _Consolidated_021

/-!
# Vocabulary for TBE-OP-4200

A tower of power sets above a type `R`, whose disjoint union `K R` has a cardinal `κ` with
`#R < κ` and `κ ^ ℵ₀ = 2 ^ κ`; sequences in `K R` (the Baire space of weight `κ`, with agreement
on initial segments in place of the usual metric); and the closed sets of that space described by
sets of finite prefixes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BrandenburgMysior

/-- The tower `R ⊕ ℕ`, its power set, the power set of that, and so on. -/
def Tower (R : Type) : ℕ → Type
  | 0 => R ⊕ ℕ
  | n + 1 => Set (Tower R n)

/-- The disjoint union of the tower. -/
def K (R : Type) : Type := Σ n, Tower R n

/-- Two sequences agree on their first `n` terms. -/
def Agree {α : Type} (n : ℕ) (x z : ℕ → α) : Prop := ∀ i < n, x i = z i

/-- The list of the first `n` terms of a sequence. -/
def prefixList {α : Type} (n : ℕ) (z : ℕ → α) : List α := List.ofFn fun i : Fin n => z i

/-- The sequences all of whose finite prefixes lie in `T`. -/
def closedOf {α : Type} (T : Set (List α)) : Set (ℕ → α) := {z | ∀ n, prefixList n z ∈ T}

/-- The sets `⋂ y, ⋃ n, closedOf (c y n)`, indexed by `c`. -/
def fam {α : Type} (R : Type) (c : R → ℕ → Set (List α)) : Set (ℕ → α) :=
  ⋂ y, ⋃ n, closedOf (c y n)

end TopologyByExample.BrandenburgMysior

end
end _Consolidated_021
