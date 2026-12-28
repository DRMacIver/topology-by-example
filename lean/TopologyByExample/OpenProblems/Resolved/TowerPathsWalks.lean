/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.PseudoIntersectionCompactness

/-!
# Finite paths through a tower

A finite path is labelled by a finite set of natural numbers read in increasing order.
At a cut α it passes through exactly one label in the difference between levels α and
α + 1. Below the pseudointersection number we can respect every cut eventually.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths

open Set Filter GammaNSpace CardinalCharacteristics
open scoped Cardinal

variable {A : OmegaOne → Set ℕ}

private def Cross (A : OmegaOne → Set ℕ) (α : OmegaOne) (s : Finset ℕ) : Prop :=
  ∃ k ∈ s, ∀ n ∈ s, (n ∈ A α ↔ n < k) ∧ (n ∈ A (Order.succ α) ↔ n ≤ k)

private theorem label (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (F : Finset OmegaOne) (β : OmegaOne) (m : ℕ) :
    ∃ n > m, ∀ α ∈ F, (n ∈ A α ↔ β < α) ∧ (n ∈ A (Order.succ α) ↔ β ≤ α) := by
  classical
  let J := F ∪ F.image Order.succ
  let E (α : OmegaOne) := if β < α then A (Order.succ β) \ A α else A α \ A β
  have he : (⋃ α ∈ J, E α).Finite := by
    refine J.finite_toSet.biUnion fun α _ ↦ ?_
    unfold E
    split
    · exact tower_almostSubset_le h (Order.succ_le_of_lt ‹_›)
    · exact tower_almostSubset_le h (le_of_not_gt ‹_›)
  obtain ⟨n, ⟨⟨hn, hn'⟩, hne⟩, hmn⟩ :=
    ((h.2 β _ (Order.lt_succ β)).2.sdiff he).exists_gt m
  have hit (α : OmegaOne) (ha : α ∈ J) : n ∈ A α ↔ β < α := by
    have hnE : n ∉ E α := fun hx ↦ hne (mem_iUnion₂.mpr ⟨α, ha, hx⟩)
    by_cases hlt : β < α
    · simp only [E, ite_eq_left hlt] at hnE
      exact iff_of_true (by_contra fun hna ↦ hnE ⟨hn, hna⟩) hlt
    simp only [E, ite_eq_right hlt] at hnE
    exact iff_of_false (fun hna ↦ hnE ⟨hna, hn'⟩) hlt
  refine ⟨n, hmn, fun α ha ↦ ⟨hit α (Finset.mem_union_left _ ha), ?_⟩⟩
  exact (hit _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ ha))).trans
    Order.lt_succ_iff

private theorem increasing_choice (P : OmegaOne → ℕ → Prop)
    (hp : ∀ β m, ∃ n > m, P β n) (m : ℕ) (F : Finset OmegaOne) :
    ∃ f : OmegaOne → ℕ, StrictMonoOn f F ∧ ∀ α ∈ F, m < f α ∧ P α (f α) := by
  classical
  induction F using Finset.induction_on_max with
  | empty => exact ⟨fun _ ↦ 0, by simp [StrictMonoOn], by simp⟩
  | insert a s ha ih =>
    obtain ⟨f, hf, hfp⟩ := ih
    obtain ⟨n, hn, hnp⟩ := hp a (max m (s.sup f))
    let g := Function.update f a n
    have he (i) (hi : i ∈ s) : g i = f i := Function.update_of_ne (ha i hi).ne _ _
    have hg : g a = n := Function.update_self _ _ _
    refine ⟨g, ?_, ?_⟩
    · intro i hi j hj hij
      rcases Finset.mem_insert.mp hi with rfl | hi₁
      · rcases Finset.mem_insert.mp hj with rfl | hj
        · exact (lt_irrefl _ hij).elim
        exact (hij.asymm (ha _ hj)).elim
      rw [he i hi₁]
      rcases Finset.mem_insert.mp hj with rfl | hj
      · rw [hg]
        exact (Finset.le_sup hi₁).trans_lt ((le_max_right _ _).trans_lt hn)
      rw [he j hj]
      exact hf hi₁ hj hij
    intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi₁
    · rw [hg]
      exact ⟨(le_max_left _ _).trans_lt hn, hnp⟩
    rw [he i hi₁]
    exact hfp i hi₁

private theorem finite_walk (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (F : Finset OmegaOne) (m : ℕ) :
    ∃ s : Finset ℕ, (∀ n ∈ s, m < n) ∧ ∀ α ∈ F, Cross A α s := by
  classical
  obtain ⟨f, hf, hp⟩ := increasing_choice _ (label h F) m F
  refine ⟨F.image f, ?_, fun α ha ↦ ⟨f α, Finset.mem_image_of_mem _ ha, ?_⟩⟩
  · intro n hn
    obtain ⟨β, hb, rfl⟩ := Finset.mem_image.mp hn
    exact (hp β hb).1
  intro n hn
  obtain ⟨β, hb, rfl⟩ := Finset.mem_image.mp hn
  obtain ⟨h₁, h₂⟩ := (hp β hb).2 α ha
  exact ⟨h₁.trans (hf.lt_iff_lt hb ha).symm, h₂.trans (hf.le_iff_le hb ha).symm⟩

/-- The selected labels. A label shared by several walks can use the predecessor from
any of them, since the labels strictly decrease on going backwards. -/
structure Paths (A : OmegaOne → Set ℕ) where
  /-- A collection of finite walks. -/
  walk : ℕ → Finset ℕ
  /-- The walks eventually avoid any given initial segment. -/
  high : ∀ m, ∀ᶠ i in atTop, ∀ n ∈ walk i, m < n
  /-- The walk crosses each prescribed cut at one step, eventually. -/
  crosses : ∀ α, ∀ᶠ i in atTop, ∃ k ∈ walk i, ∀ n ∈ walk i,
    (n ∈ A α ↔ n < k) ∧ (n ∈ A (Order.succ α) ↔ n ≤ k)

/-- Select paths simultaneously for all cuts. -/
theorem paths_exist (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    (hp : ℵ₁ < pseudoIntersectionNumber) : Nonempty (Paths A) := by
  classical
  have hc : #(OmegaOne × ℕ) < pseudoIntersectionNumber := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      show #OmegaOne = ℵ₁ from TodorcevicStrongSSpace.cardinality]
    exact (Cardinal.mul_le_of_le Cardinal.aleph0_lt_aleph_one.le le_rfl
      Cardinal.aleph0_lt_aleph_one.le).trans_lt hp
  obtain ⟨w, hw⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hc
    (fun p (s : Finset ℕ) ↦ (∀ n ∈ s, p.2 < n) ∧ Cross A p.1 s) (by
      intro J
      obtain ⟨s, hs, ht⟩ := finite_walk h (J.image Prod.fst) (J.sup Prod.snd)
      exact ⟨s, fun p hJ ↦ ⟨fun n hn ↦ (Finset.le_sup hJ).trans_lt (hs n hn),
        ht _ (Finset.mem_image_of_mem _ hJ)⟩⟩)
  exact ⟨w, fun m ↦ (hw (⊥, m)).mono fun _ h ↦ h.1,
    fun α ↦ (hw (α, 0)).mono fun _ h ↦ h.2⟩

end TopologyByExample.OpenProblems.Resolved.TowerPaths
