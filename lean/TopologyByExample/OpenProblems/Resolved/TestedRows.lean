/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0473
import Mathlib.Algebra.Field.ZMod

/-!
# Additional tests on Webster's group of rows

We adapt Deklan Webster's solution to TBE-OP-0473. As there, every column
imposes a separate linear test on each earlier row. It now imposes a fixed
nonzero test on all *later* rows too, with prescribed finite exceptions in
each row. At every degree, some row has all the exceptions in any specified
finite set.

The basis, Hausdorffness and translation arguments below are adapted from
Webster's proofs in TbeOp0473. To recover countable tightness, first pass
to separated petals. The new constraints are already met on the common
root. Off the root, the earlier witness is supported strictly below the
later column, where Webster's original tests apply.

The adaptation was written by Codex (OpenAI's GPT-6 model) working under
the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

open Set Topology Solutions.MooreLSpace Solutions.TbeOp0326 Solutions.TbeOp0473

private theorem select_rows (P : Ω → Ω → Prop) (h : ∀ i j, ∃ a, j < a ∧ P i a) :
    ∃ f : Ω → Ω, StrictMono f ∧ ∀ i, P i (f i) := by
  choose next hn hp using h
  let f : Ω → Ω := wellFounded_lt.fix fun i rec ↦
    next i (sSup {x | ∃ j, ∃ h : j < i, x = rec j h})
  have hf (i) : f i = next i (sSup (f '' Iio i)) := by
    have e : f i = next i (sSup {x | ∃ j, ∃ _ : j < i, x = f j}) :=
      WellFounded.fix_eq _ _ _
    rwa [show {x | ∃ j, ∃ _ : j < i, x = f j} = (f '' Iio i) by
      ext; simp [eq_comm]] at e
  refine ⟨f, fun j i hji ↦ ?_, fun i ↦ ?_⟩
  · rw [hf i]
    exact (le_csSup (OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iio i).image f))
      (mem_image_of_mem f (show j ∈ Iio i from hji))).trans_lt (hn _ _)
  · rw [hf i]
    exact hp _ _

open Cardinal in
/-- Allocate a row of sufficient degree to each finite list of required exceptions. -/
theorem traps (d : Ω → ℕ) (hd : ∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) :
    ∃ T : Ω → Finset Ω, (∀ α β, β ∈ T α → β < α) ∧
      ∀ n : ℕ, ∀ F : Finset Ω, ∃ α, n ≤ d α ∧ F ⊆ T α := by
  classical
  obtain ⟨e⟩ : Nonempty (Ω ≃ ℕ × Finset Ω) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_finset_of_infinite, aleph0_mul_mk_eq]
  let P (i a : Ω) := (e i).1 ≤ d a ∧ ∀ β ∈ (e i).2, β < a
  have h (i j) : ∃ a, j < a ∧ P i a := by
    obtain ⟨a, ha, hd'⟩ := hd (e i).1 (max j ((e i).2.sup id))
    exact ⟨a, (le_max_left _ _).trans_lt ha, hd', fun _ hβ ↦
      (Finset.le_sup (f := id) hβ).trans_lt ((le_max_right _ _).trans_lt ha)⟩
  obtain ⟨f, hf, hp⟩ := select_rows P h
  let T := Function.extend f (fun i ↦ (e i).2) (fun _ ↦ (∅ : Finset Ω))
  have ht (i) : T (f i) = (e i).2 := hf.injective.extend_apply _ _ _
  refine ⟨T, ?_, ?_⟩
  · intro a b hb
    by_cases he : ∃ i, f i = a
    · obtain ⟨i, rfl⟩ := he
      rw [ht] at hb
      exact (hp i).2 b hb
    simp [T, he] at hb
  · intro n F
    obtain ⟨i, hi⟩ := e.surjective (n, F)
    refine ⟨f i, ?_, ?_⟩
    · simpa only [hi] using (hp i).1
    · rw [ht, hi]

variable (T : Ω → Finset Ω) (d : Ω → ℕ) (c : Ω → Ω → Color)

/-- The column weight with a nonzero default above the diagonal. -/
def w (α β : Ω) : Row :=
  if α < β then (c α β).val else if β ∈ T α then 0 else (1, 0)

/-- Basic subgroups of the degree and test topology. -/
def kernel (n : ℕ) (F : Finset Ω) : AddSubgroup Rows where
  carrier := {x | (∀ α ∈ x.support, n ≤ d α) ∧ ∀ β ∈ F, ∀ α, dot (w T c α β) (x α) = 0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    constructor
    · intro α hα
      rcases Finset.mem_union.mp (Finsupp.support_add hα) with h | h
      · exact hx.1 α h
      · exact hy.1 α h
    · intro β hβ α
      rw [Finsupp.add_apply, map_add, hx.2 β hβ α, hy.2 β hβ α, zero_add]
  neg_mem' := by
    intro x hx
    constructor
    · simpa only [Finsupp.support_neg] using hx.1
    · intro β hβ α
      rw [Finsupp.neg_apply, map_neg, hx.2 β hβ α, neg_zero]

/-- Adding columns and increasing the degree makes a smaller subgroup. -/
theorem kernel_le {n m : ℕ} {E F : Finset Ω} (hm : n ≤ m) (hF : E ⊆ F) :
    kernel T d c m F ≤ kernel T d c n E :=
  fun _ hx ↦ ⟨fun α hα ↦ hm.trans (hx.1 α hα), fun β hβ ↦ hx.2 β (hF hβ)⟩

/-- The filter basis consisting of all the basic subgroups. -/
@[instance_reducible] def basis : AddGroupFilterBasis Rows := by
  refine addGroupFilterBasisOfComm
    {U | ∃ n F, U = (kernel T d c n F : Set Rows)}
    ⟨_, 0, ∅, rfl⟩ ?_ ?_ ?_ ?_
  · rintro _ _ ⟨n, E, rfl⟩ ⟨m, F, rfl⟩
    refine ⟨_, ⟨max n m, E ∪ F, rfl⟩, fun x hx ↦ ⟨?_, ?_⟩⟩
    · exact kernel_le T d c (le_max_left _ _) Finset.subset_union_left hx
    · exact kernel_le T d c (le_max_right _ _) Finset.subset_union_right hx
  · rintro _ ⟨n, F, rfl⟩
    exact (kernel T d c n F).zero_mem
  · rintro _ ⟨n, F, rfl⟩
    refine ⟨_, ⟨n, F, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact (kernel T d c n F).add_mem hx hy
  · rintro _ ⟨n, F, rfl⟩
    exact ⟨_, ⟨n, F, rfl⟩, fun _ hx ↦ (kernel T d c n F).neg_mem hx⟩

/-- The degree conditions separate the identity from each nonzero vector. -/
theorem t2_rows : @T2Space Rows (basis T d c).topology := by
  let := (basis T d c).topology
  refine ((basis T d c).t2Space_iff_sInter_subset rfl).mpr ?_
  intro x hx
  change x = 0
  apply Finsupp.ext
  intro α
  have h : x ∈ kernel T d c (d α + 1) ∅ :=
    mem_sInter.mp hx _ ⟨d α + 1, ∅, rfl⟩
  exact Finsupp.notMem_support_iff.mp (fun hα ↦ Nat.not_succ_le_self _ (h.1 α hα))

private theorem zero_closure (A : Set Rows) :
    letI := (basis T d c).topology
    (0 : Rows) ∈ closure A ↔ ∀ n F, ∃ x ∈ A, x ∈ kernel T d c n F := by
  let := (basis T d c).topology
  rw [mem_closure_iff_frequently, (basis T d c).nhds_zero_hasBasis.frequently_iff]
  constructor
  · intro h n F
    obtain ⟨x, hx, hA⟩ := h _ ⟨n, F, rfl⟩
    exact ⟨x, hA, hx⟩
  · rintro h _ ⟨n, F, rfl⟩
    obtain ⟨x, hA, hx⟩ := h n F
    exact ⟨x, hx, hA⟩

variable {d c}

private theorem transfer (hc : RowConstant d c) (n : Ω → ℕ) (F : Ω → Finset Ω) (x : Ω → Rows)
    (hx : ∀ ξ, x ξ ∈ kernel T d c (max (n ξ) (F ξ).card) (F ξ)) :
    ∃ ξ η, (∀ α ∈ (x ξ).support, α < η) ∧ x ξ ∈ kernel T d c (n η) (F η) := by
  classical
  let J (ξ : Ω) := insert ξ ((x ξ).support ∪ F ξ)
  obtain ⟨R, S, hS, hsep⟩ := exists_separatedPetals J fun _ ↦ Finset.mem_insert_self _ _
  obtain ⟨U, hU, hu, hconst⟩ := thin_constant hS (fun ξ (r : R) ↦ decide (r.val ∈ F ξ))
  obtain ⟨g, hg, hgu⟩ := select_rows (fun _ i ↦ i ∈ U) fun _ j ↦ by
    obtain ⟨a, ha, hj⟩ := not_bddAbove_iff.mp hu j
    exact ⟨a, hj, ha⟩
  have hs (i) : x (g i) ∈ rowKernel d c (max (n (g i)) (F (g i)).card) (F (g i)) := by
    refine ⟨(hx _).1, fun β hβ α ↦ ?_⟩
    by_cases h : α < β
    · simpa only [w, weight, h, ↓reduceIte] using (hx (g i)).2 β hβ α
    simp [weight, h, dot]
  obtain ⟨i, j, hij, -, hmem⟩ :=
    Solutions.TbeOp0473.exists_earlier hc (n ∘ g) (F ∘ g) (x ∘ g) hs
  have hlt (α) (hα : α ∈ (x (g i)).support) :=
    hsep (g i) (hU (hgu i)) (g j) (hU (hgu j)) (hg hij) α
      (Finset.mem_insert_of_mem (Finset.mem_union_left _ hα))
  refine ⟨g i, g j, fun α hα ↦ (hlt α hα).1, hmem.1, ?_⟩
  intro β hβ α
  by_cases hr : β ∈ R
  · have hbit := congrFun (hconst (g i) (hgu i) (g j) (hgu j)) ⟨β, hr⟩
    exact (hx _).2 β (of_decide_eq_true (hbit.trans (decide_eq_true hβ))) α
  by_cases hα : α ∈ (x (g i)).support
  · have h : α < β := (hlt α hα).2 β
      (Finset.mem_sdiff.mpr ⟨Finset.mem_insert_of_mem (Finset.mem_union_right _ hβ), hr⟩)
    simpa only [Function.comp_apply, w, weight, h, ↓reduceIte] using hmem.2 β hβ α
  rw [Finsupp.notMem_support_iff.mp hα, map_zero]

private theorem zero_tight (hc : RowConstant d c) :
    letI := (basis T d c).topology
    ∀ A : Set Rows, (0 : Rows) ∈ closure A →
      ∃ C ⊆ A, C.Countable ∧ (0 : Rows) ∈ closure C := by
  let := (basis T d c).topology
  intro A hA
  by_contra h
  have bad (δ : Ω) : ∃ n F, ∀ x ∈ A, (∀ α ∈ x.support, α < δ) → x ∉ kernel T d c n F := by
    by_contra! hbad
    refine h ⟨A ∩ {x | ∀ α ∈ x.support, α < δ}, inter_subset_left,
      (countable_below δ).mono inter_subset_right, (zero_closure T d c _).mpr ?_⟩
    intro n F
    obtain ⟨x, hx, hδ, hmem⟩ := hbad n F
    exact ⟨x, ⟨hx, hδ⟩, hmem⟩
  choose n F hmiss using bad
  choose x hxA hx using fun ξ ↦ (zero_closure T d c A).mp hA (max (n ξ) (F ξ).card) (F ξ)
  obtain ⟨ξ, η, hξη, hmem⟩ := transfer T hc n F x hx
  exact hmiss η _ (hxA ξ) hξη hmem

/-- Translation moves the countable witness from zero to the prescribed closure point. -/
theorem tight_rows (hc : RowConstant d c) :
    @CountablyTightSpace Rows (basis T d c).topology := by
  let := (basis T d c).topology
  have : IsTopologicalAddGroup Rows := (basis T d c).isTopologicalAddGroup
  refine ⟨fun A x hx ↦ ?_⟩
  let e : Rows ≃ₜ Rows := Homeomorph.addLeft (-x)
  have he : e x = 0 := neg_add_cancel x
  have hz : 0 ∈ closure (e '' A) := by
    rw [← e.image_closure, ← he]
    exact mem_image_of_mem e hx
  obtain ⟨C, hC, hcount, hcl⟩ := zero_tight T hc _ hz
  refine ⟨e.symm '' C, ?_, hcount.image _, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hC hy
    simpa only [e.symm_apply_apply] using hz
  · rw [← e.symm.image_closure]
    exact ⟨_, hcl, he ▸ e.symm_apply_apply x⟩

variable (d c)

/-- A specified value at a single row defines an open subset. -/
theorem row_open (α : Ω) (v : Row) :
    letI := (basis T d c).topology
    IsOpen {x : Rows | x α = v} := by
  let := (basis T d c).topology
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦
    ((basis T d c).nhds_hasBasis x).mem_iff.mpr ⟨_, ⟨d α + 1, ∅, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  have he : z α = 0 := Finsupp.notMem_support_iff.mp
    fun ha ↦ Nat.not_succ_le_self _ (hz.1 α ha)
  change (x + z) α = v
  rw [Finsupp.add_apply, he, add_zero]
  exact hx

variable {T d c}

/-- A row avoiding all required tests accepts every value. -/
theorem single_mem_kernel {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hT : ∀ i j, j ∈ T i → j < i) (hF : F ⊆ T α) (v : Row) :
    Finsupp.single α v ∈ kernel T d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ γ
    by_cases he : α = γ
    · subst γ
      simp [dot, w, (hT α β (hF hβ)).not_gt, hF hβ]
    rw [Finsupp.single_eq_of_ne (Ne.symm he), map_zero]

/-- A column killing both basis vectors of a row is one of its exceptions. -/
theorem trap_mem {α β : Ω} {x y : Rows} (h : x α = (1, 0)) (k : y α = (0, 1))
    (hx : x ∈ kernel T d c 0 {β}) (hy : y ∈ kernel T d c 0 {β}) : β ∈ T α := by
  have h₁ := hx.2 β (Finset.mem_singleton_self _) α
  have h₂ := hy.2 β (Finset.mem_singleton_self _) α
  rw [h] at h₁
  rw [k] at h₂
  have hw : w T c α β = 0 := Prod.ext (by simpa [dot] using h₁) (by simpa [dot] using h₂)
  by_contra he
  by_cases hlt : α < β
  · exact (c α β).property (by simpa [w, hlt] using hw)
  simp [w, hlt, he] at hw

end TopologyByExample.OpenProblems.Resolved.Amplifier
