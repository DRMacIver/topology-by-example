/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Logic.Equiv.List
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Logic.Encodable.Basic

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
