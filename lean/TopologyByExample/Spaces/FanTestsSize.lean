/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanTests
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Size and category of the tree of test fans

Copies of a fixed test give a lower bound for cardinality. The feet of tests
centred at any vertex allow us to find points of arbitrarily large height
in every nonempty open set. The apexes form a closed discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanTests.Tree

private def centreTest (i : I) (S : Set (Set (Set ℝ))) : Test where
  x := centre
  hx := Or.inl rfl
  u n := ⟨shift (i.1, n) centre, shift_bad _ _⟩
  ht := tendsto_shift (i := fun n ↦ (i.1, n)) (fun _ _ h ↦ congrArg Prod.snd h) centre
  token := S

/-- Varying the token in one test already gives more than two to the continuum points. -/
theorem large : ¬CardinalityAtMostTwoToContinuum Tree := by
  obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
  let f (S : Set (Set (Set ℝ))) := feet (apex i) (centreTest i S) 0
  have hf : Function.Injective f := by
    intro S T h
    simp only [f, feet_eq, TopologyByExample.FanTests.TreeOf.inner.injEq] at h
    exact congrArg TestOf.token h.2.1
  intro h
  have hle := (mk_le_of_injective hf).trans h
  rw [mk_set, mk_set, mk_set, mk_real] at hle
  exact (lt_trans (cantor (2 ^ 𝔠)) (cantor _)).not_ge hle

section
variable {J : Type} [System J]

/-- Children and interiors at the same vertex add one step. -/
def height : (TreeOf J) → ℕ
  | apex _ => 0
  | child w _ => height w + 1
  | inner w _ _ _ => height w + 1

private theorem arm_height (w : (TreeOf J)) (t : (TestOf J)) (n : ℕ) (z : Z) :
    height (arm w t n z) = height w + 1 := by
  unfold arm
  split <;> rfl

theorem closed_height (k : ℕ) : IsClosed {w : TreeOf J | height w ≤ k} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  constructor
  · intro w t n
    by_cases h : height w + 1 ≤ k
    · simp [preimage, arm_height, h]
    · simp [preimage, arm_height, h]
  · intro w t hw
    have hl : height (point w t.x) ≤ height w + 1 := by
      unfold point
      split
      · exact le_rfl
      split
      · exact Nat.zero_le _
      exact Nat.le_succ _
    exact Eventually.of_forall fun n hn ↦ hw (hl.trans ((arm_height w t n p) ▸
      (show height (arm w t n p) ≤ k from hn)))

end

private theorem unbounded_height {U : Set Tree} (ho : IsOpen U) (hu : U.Nonempty) (k : ℕ) :
    ∃ w ∈ U, k ≤ height w := by
  induction k with
  | zero =>
    obtain ⟨w, hw⟩ := hu
    exact ⟨w, hw, Nat.zero_le _⟩
  | succ k ih =>
    obtain ⟨w, hw, hk⟩ := ih
    obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
    let t := centreTest i ∅
    have hx : point w t.x ∈ U := by
      change point w centre ∈ U
      rwa [point_centre]
    obtain ⟨n, hn⟩ := ((isOpen_iff.mp ho).2 w t hx).exists
    exact ⟨feet w t n, hn, by rw [feet, arm_height]; exact Nat.succ_le_succ hk⟩

/-- The bounded height sets are closed nowhere dense and cover the space. -/
theorem meagre : IsMeagre (univ : Set Tree) := by
  refine (isMeagre_iUnion (f := fun k ↦ {w | height w ≤ k}) fun k ↦ ?_).mono
    (fun w _ ↦ mem_iUnion.mpr ⟨height w, le_refl (height w)⟩)
  apply IsNowhereDense.isMeagre
  rw [(closed_height k).isNowhereDense_iff]
  by_contra h
  obtain ⟨w, hw, hk⟩ := unbounded_height isOpen_interior (ne_empty_iff_nonempty.mp h) (k + 1)
  exact (Nat.not_succ_le_self k) (hk.trans (interior_subset hw))

section
variable {J : Type} [System J]

/-- Every set of apexes is closed since all arms avoid them. -/
theorem isClosed_apex (D : Set J) : IsClosed (apex '' D) := by
  have outside (w : (TreeOf J)) (t : (TestOf J)) (n : ℕ) (z : Z) : arm w t n z ∈ (apex '' D)ᶜ := by
    rintro ⟨i, -, he⟩
    unfold arm at he
    split at he <;> cases he
  apply isOpen_compl_iff.mp
  refine isOpen_iff.mpr ⟨fun w t n ↦ ?_, fun w t _ ↦
    Eventually.of_forall fun n ↦ outside w t n p⟩
  rw [eq_univ_of_forall (fun z ↦ show z ∈ arm w t n ⁻¹' (apex '' D)ᶜ from outside w t n z)]
  exact isOpen_univ

end

/-- The uncountable closed discrete set of apexes obstructs Lindelöfness. -/
theorem not_lindelof : ¬LindelofSpace Tree := by
  intro h
  have hc : IsClosed (range (apex (J := I))) := by simpa using isClosed_apex (univ : Set I)
  have hd : IsDiscrete (range (apex (J := I))) := by
    refine isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
      ⟨_, isClosed_apex (apex ⁻¹' S), ?_⟩
    rw [image_preimage_eq_inter_range, inter_eq_self_of_subset_left hs,
      inter_eq_self_of_subset_left hs]
  have hi : Function.Injective (apex (J := I)) := fun _ _ he ↦ by cases he; rfl
  have hu := (hc.isLindelof.countable_of_isDiscrete hd).preimage hi
  rw [preimage_range] at hu
  exact notMem_ultra_of_countable hu univ_mem

end TopologyByExample.FanTests.Tree
