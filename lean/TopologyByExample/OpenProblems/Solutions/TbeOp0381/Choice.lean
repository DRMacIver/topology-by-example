/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Complete
public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Spec

/-!
# Constructing the choice data of Balogh's argument

Given open sets `G k ⊇ (W k)ᶜ` in the space of a Balogh frame, we construct the data recorded in
`ChoiceData`. The stages `ξs k` and `θ β` are served stages of the binary covers `(W k, G k)` and
`({(β, 0)}ᶜ, univ)`. The neighbourhoods `nbhd (t x) (K x) x` are built by well-founded recursion
on the column and, inside a column, by recursion on the level: at level `k` of column `β` one
completes a basic neighbourhood containing the binary stages of the previous level, the stages
`ξs j` with `j ≤ k`, the stage `θ β`, and the first `k` binary stages used at the columns of the
control pair of `β` (when these columns lie below `β`), and then discards the family stages of
height at most `k`, whose pieces at `(β, k)` are the whole space.

## Main results

* `TopologyByExample.ScreenableDowker.exists_choiceData`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

namespace Frame

variable (F : Frame C I)

omit [LinearOrder I] [WellFoundedLT I] in
/-- At a family stage of height at most the level of `x`, the piece of `x` is the whole
space. -/
theorem piece_eq_univ_of_height_le {ξ : I} {n : ℕ} {S : C → Set (C × ℕ)}
    (h : F.req ξ = .seq n S) {x : C × ℕ} (hx : n ≤ x.2) : F.piece ξ x = univ := by
  have hn : F.seqIndex ξ n S x = none := by
    simp [seqIndex, not_lt.2 hx]
  unfold piece
  rw [h]
  simp only [hn]

omit [WellFoundedLT I] in
/-- Removing from a complete basic neighbourhood stages whose pieces are the whole space keeps it
complete. -/
theorem isComplete_of_subset {t t' : Finset I} (hsub : t ⊆ t') {K : Finset (C × ℕ)}
    {x : C × ℕ} (huniv : ∀ η ∈ t', η ∉ t → F.piece η x = univ) (h : F.IsComplete t' K x) :
    F.IsComplete t K x := by
  intro ξ hξ
  refine Subset.trans ?_ (h ξ (hsub hξ))
  rintro y ⟨hy, hW⟩
  refine ⟨mem_iInter₂.2 fun η hη ↦ ?_, hW⟩
  rw [Finset.mem_filter] at hη
  by_cases hηt : η ∈ t
  · exact mem_iInter₂.1 hy η (Finset.mem_filter.2 ⟨hηt, hη.2⟩)
  · rw [huniv η hη.1 hηt]
    exact mem_univ y

/-- A valid binary cover by open sets is served at some stage of a good frame. -/
theorem exists_active_pair (hF : F.Good) {S₀ S₁ : Set (C × ℕ)} (hv : S₀ ∪ S₁ = univ)
    (h₀ : IsOpen[F.topology] S₀) (h₁ : IsOpen[F.topology] S₁) :
    ∃ η, F.Active η ∧ F.req η = .pair S₀ S₁ := by
  obtain ⟨ξ₁, h₁'⟩ := F.exists_stage hF.bound h₀
  obtain ⟨ξ₂, h₂'⟩ := F.exists_stage hF.bound h₁
  exact F.exists_active hF.recurrent (r := .pair S₀ S₁) hv (ξ₀ := max ξ₁ ξ₂) (by
    rintro U (rfl | rfl)
    · exact F.isOpen_below_mono (le_max_left _ _) h₁'
    · exact F.isOpen_below_mono (le_max_right _ _) h₂')

end Frame

section enum

omit [LinearOrder I] [WellFoundedLT I]

open Classical in
/-- An enumeration of a set of stages, exhaustive when the set is countable. -/
def enumStages (s : Set I) : ℕ → Option I :=
  if h : s.Countable ∧ s.Nonempty then fun j ↦ some ((h.1.exists_eq_range h.2).choose j)
  else fun _ ↦ none

theorem mem_of_enumStages {s : Set I} {j : ℕ} {ξ : I} (h : enumStages s j = some ξ) : ξ ∈ s := by
  unfold enumStages at h
  split_ifs at h with hs
  · cases h
    have key : ∀ f : ℕ → I, s = range f → f j ∈ s := fun f hf ↦ hf ▸ mem_range_self j
    exact key _ (hs.1.exists_eq_range hs.2).choose_spec

theorem exists_enumStages {s : Set I} (hs : s.Countable) {ξ : I} (hξ : ξ ∈ s) :
    ∃ j, enumStages s j = some ξ := by
  have h : s.Countable ∧ s.Nonempty := ⟨hs, ξ, hξ⟩
  have hr := (h.1.exists_eq_range h.2).choose_spec
  rw [hr] at hξ
  obtain ⟨j, hj⟩ := hξ
  refine ⟨j, ?_⟩
  unfold enumStages
  split_ifs
  exact congrArg some hj

end enum

section construction

variable (req : I → Request C) (ctrl : C → Ctrl C)

/-- A family stage of height at most `k`. -/
def LowFam (k : ℕ) (ξ : I) : Prop := ∃ n S, req ξ = .seq n S ∧ n ≤ k

open Classical in
/-- A completion of the basic neighbourhood of `x` given by the served stages of `t₀`. -/
def completion (t₀ : Finset I) (x : C × ℕ) : Finset I × Finset (C × ℕ) :=
  let h := (baloghFrame req ctrl).exists_complete (t := t₀.filter (baloghFrame req ctrl).Active)
    (K := ∅) (x := x) (fun _ hξ ↦ (Finset.mem_filter.1 hξ).2) (Finset.notMem_empty x)
  (h.choose, h.choose_spec.choose)

theorem completion_spec (t₀ : Finset I) (x : C × ℕ) :
    (∀ ξ ∈ t₀, (baloghFrame req ctrl).Active ξ → ξ ∈ (completion req ctrl t₀ x).1) ∧
      (∀ ξ ∈ (completion req ctrl t₀ x).1, (baloghFrame req ctrl).Active ξ) ∧
      x ∉ (completion req ctrl t₀ x).2 ∧
      (baloghFrame req ctrl).IsComplete (completion req ctrl t₀ x).1
        (completion req ctrl t₀ x).2 x := by
  classical
  unfold completion
  obtain ⟨h₁, -, h₃, h₄, h₅⟩ := ((baloghFrame req ctrl).exists_complete
    (t := t₀.filter (baloghFrame req ctrl).Active) (K := ∅) (x := x)
    (fun _ hξ ↦ (Finset.mem_filter.1 hξ).2) (Finset.notMem_empty x)).choose_spec.choose_spec
  refine ⟨fun ξ hξ ha ↦ h₁ ?_, h₃, h₄, h₅⟩
  rw [Finset.mem_filter]
  exact ⟨hξ, ha⟩

variable (ξs : ℕ → I) (θ : C → I)

open Classical in
/-- The stages put into the neighbourhood of `(β, k)` before completion. -/
def seedStages (β : C) (T : Set I) (k : ℕ) (prev : Finset I) : Finset I :=
  prev.filter (baloghFrame req ctrl).IsPair ∪ (Finset.range (k + 1)).image ξs ∪ {θ β} ∪
    (Finset.range k).biUnion fun j ↦ (enumStages T j).toFinset

open Classical in
/-- One level of the construction in column `β`. -/
def levStep (β : C) (T : Set I) (k : ℕ) (prev : Finset I) : Finset I × Finset (C × ℕ) :=
  ((completion req ctrl (seedStages req ctrl ξs θ β T k prev) (β, k)).1.filter
    fun ξ ↦ ¬ LowFam req k ξ, (completion req ctrl (seedStages req ctrl ξs θ β T k prev) (β, k)).2)

/-- The levels of the construction in column `β`. -/
def lev (β : C) (T : Set I) : ℕ → Finset I × Finset (C × ℕ)
  | 0 => levStep req ctrl ξs θ β T 0 ∅
  | k + 1 => levStep req ctrl ξs θ β T (k + 1) (lev β T k).1

open Classical in
/-- The binary stages used at the columns of the control pair of `β`, given the construction at
the columns below `β` (empty unless all these columns lie below `β`). -/
def colStages (β : C) (H : ∀ γ, γ < β → ℕ → Finset I × Finset (C × ℕ)) : Set I :=
  if h : ∀ γ ∈ (ctrl β).A, γ < β then
    {ξ | ∃ γ, ∃ hγ : γ ∈ (ctrl β).A, ∃ k, ξ ∈ (H γ (h γ hγ) k).1 ∧
      (baloghFrame req ctrl).IsPair ξ ∧ (baloghFrame req ctrl).Active ξ}
  else ∅

/-- The construction, column by column. -/
def col : C → ℕ → Finset I × Finset (C × ℕ) :=
  wellFounded_lt.fix fun β IH ↦ lev req ctrl ξs θ β (colStages req ctrl β IH)

/-- The binary stages used at the columns of `A` in the construction. -/
def usedStages (A : Set C) : Set I :=
  {ξ | ∃ γ, ∃ _ : γ ∈ A, ∃ k, ξ ∈ (col req ctrl ξs θ γ k).1 ∧
    (baloghFrame req ctrl).IsPair ξ ∧ (baloghFrame req ctrl).Active ξ}

open Classical in
theorem col_eq (β : C) : col req ctrl ξs θ β = lev req ctrl ξs θ β
    (if ∀ γ ∈ (ctrl β).A, γ < β then usedStages req ctrl ξs θ (ctrl β).A else ∅) := by
  rw [col, WellFounded.fix_eq]
  unfold colStages
  split_ifs <;> rfl

variable {req ctrl ξs θ}

omit [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I] in
theorem not_lowFam_of_isPair {k : ℕ} {ξ : I} (h : (baloghFrame req ctrl).IsPair ξ) :
    ¬ LowFam req k ξ := by
  obtain ⟨S₀, S₁, h⟩ := h
  rintro ⟨n, S, h', -⟩
  change req ξ = _ at h
  rw [h] at h'
  cases h'

section levStep

variable {β : C} {T : Set I} {k : ℕ} {prev : Finset I}

theorem levStep_active {ξ : I} (h : ξ ∈ (levStep req ctrl ξs θ β T k prev).1) :
    (baloghFrame req ctrl).Active ξ := by
  classical
  exact (completion_spec req ctrl _ _).2.1 ξ (Finset.mem_filter.1 h).1

theorem levStep_notMem : ((β, k) : C × ℕ) ∉ (levStep req ctrl ξs θ β T k prev).2 :=
  (completion_spec req ctrl _ _).2.2.1

theorem levStep_complete : (baloghFrame req ctrl).IsComplete (levStep req ctrl ξs θ β T k prev).1
    (levStep req ctrl ξs θ β T k prev).2 (β, k) := by
  classical
  refine (baloghFrame req ctrl).isComplete_of_subset (Finset.filter_subset _ _) ?_
    (completion_spec req ctrl _ _).2.2.2
  intro η hη hηn
  have hlow : LowFam req k η := by
    by_contra hc
    exact hηn (Finset.mem_filter.2 ⟨hη, hc⟩)
  obtain ⟨n, S, hS, hn⟩ := hlow
  exact (baloghFrame req ctrl).piece_eq_univ_of_height_le hS hn

theorem levStep_mem {ξ : I} (h : ξ ∈ seedStages req ctrl ξs θ β T k prev)
    (ha : (baloghFrame req ctrl).Active ξ) (hp : (baloghFrame req ctrl).IsPair ξ) :
    ξ ∈ (levStep req ctrl ξs θ β T k prev).1 := by
  classical
  exact Finset.mem_filter.2 ⟨(completion_spec req ctrl _ _).1 ξ h ha, not_lowFam_of_isPair hp⟩

theorem levStep_height {ξ : I} (h : ξ ∈ (levStep req ctrl ξs θ β T k prev).1) (n : ℕ)
    (S : C → Set (C × ℕ)) (hS : req ξ = .seq n S) : k < n := by
  classical
  have h' := (Finset.mem_filter.1 h).2
  by_contra hc
  exact h' ⟨n, S, hS, not_lt.1 hc⟩

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_prev {ξ : I} (h : ξ ∈ prev) (hp : (baloghFrame req ctrl).IsPair ξ) :
    ξ ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  exact Or.inl (Or.inl (Or.inl (Finset.mem_filter.2 ⟨h, hp⟩)))

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_ξs {j : ℕ} (hj : j ≤ k) : ξs j ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  exact Or.inl (Or.inl (Or.inr (Finset.mem_image.2 ⟨j, Finset.mem_range.2 (by omega), rfl⟩)))

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_θ : θ β ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  exact Or.inl (Or.inr (Finset.mem_singleton_self _))

omit [WellFoundedLT C] [WellFoundedLT I] in
theorem mem_seed_enum {j : ℕ} (hj : j < k) {ξ : I} (h : enumStages T j = some ξ) :
    ξ ∈ seedStages req ctrl ξs θ β T k prev := by
  classical
  simp only [seedStages, Finset.mem_union]
  refine Or.inr (Finset.mem_biUnion.2 ⟨j, Finset.mem_range.2 hj, ?_⟩)
  rw [h]
  exact Option.mem_toFinset.2 rfl

end levStep

section lev

variable {β : C} {T : Set I}

theorem lev_eq (k : ℕ) :
    ∃ prev, lev req ctrl ξs θ β T k = levStep req ctrl ξs θ β T k prev := by
  cases k with
  | zero => exact ⟨∅, rfl⟩
  | succ k => exact ⟨_, rfl⟩

theorem lev_active {k : ℕ} {ξ : I} (h : ξ ∈ (lev req ctrl ξs θ β T k).1) :
    (baloghFrame req ctrl).Active ξ := by
  obtain ⟨prev, hp⟩ := lev_eq (req := req) (ctrl := ctrl) (ξs := ξs) (θ := θ) (β := β) (T := T) k
  rw [hp] at h
  exact levStep_active h

theorem lev_mono_succ (k : ℕ) {ξ : I} (h : ξ ∈ (lev req ctrl ξs θ β T k).1)
    (hp : (baloghFrame req ctrl).IsPair ξ) : ξ ∈ (lev req ctrl ξs θ β T (k + 1)).1 := by
  change ξ ∈ (levStep req ctrl ξs θ β T (k + 1) (lev req ctrl ξs θ β T k).1).1
  exact levStep_mem (mem_seed_prev h hp) (lev_active h) hp

theorem lev_mono {j k : ℕ} (hjk : j ≤ k) {ξ : I} (h : ξ ∈ (lev req ctrl ξs θ β T j).1)
    (hp : (baloghFrame req ctrl).IsPair ξ) : ξ ∈ (lev req ctrl ξs θ β T k).1 := by
  induction k, hjk using Nat.le_induction with
  | base => exact h
  | succ k _ ih => exact lev_mono_succ k ih hp

end lev

end construction

/-- **Choice data.** Given open sets `G k ⊇ (W k)ᶜ` in the space of a Balogh frame satisfying the
hypotheses `Setting`, the stages `ξs`, `θ` and complete neighbourhoods required by
`ChoiceData` exist. -/
theorem exists_choiceData {req : I → Request C} {ctrl : C → Ctrl C} (hS : Setting req ctrl)
    (G : ℕ → Set (C × ℕ)) (hGo : ∀ k, IsOpen[(baloghFrame req ctrl).topology] (G k))
    (hG : ∀ k, (W k)ᶜ ⊆ G k) : Nonempty (ChoiceData req ctrl G) := by
  classical
  have hξ : ∀ k, ∃ η, (baloghFrame req ctrl).Active η ∧ req η = .pair (W k) (G k) := by
    intro k
    refine (baloghFrame req ctrl).exists_active_pair hS.good ?_
      ((baloghFrame req ctrl).isOpen_W k) (hGo k)
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ (W k : Set (C × ℕ))
    · exact Or.inl hx
    · exact Or.inr (hG k hx)
  choose ξs hξa hξr using hξ
  have hθ : ∀ β : C, ∃ η, (baloghFrame req ctrl).Active η ∧
      req η = .pair ({(β, 0)}ᶜ : Set (C × ℕ)) univ := by
    intro β
    exact (baloghFrame req ctrl).exists_active_pair hS.good (union_univ _)
      ((baloghFrame req ctrl).isOpen_of_mem_base₀ (Or.inl ⟨_, rfl⟩))
      (@isOpen_univ _ (baloghFrame req ctrl).topology)
  choose θ hθa hθr using hθ
  -- the columns' seed sets
  set T : C → Set I := fun β ↦
    if ∀ γ ∈ (ctrl β).A, γ < β then usedStages req ctrl ξs θ (ctrl β).A else ∅ with hT
  have hcol : ∀ β, col req ctrl ξs θ β = lev req ctrl ξs θ β (T β) := fun β ↦ col_eq _ _ _ _ β
  -- the properties of a level
  have hlev : ∀ β k, ∃ prev, col req ctrl ξs θ β k = levStep req ctrl ξs θ β (T β) k prev := by
    intro β k
    rw [hcol]
    exact lev_eq k
  refine ⟨{
    ξs := ξs
    active_ξs := hξa
    req_ξs := hξr
    θ := θ
    active_θ := hθa
    req_θ := hθr
    t := fun x ↦ (col req ctrl ξs θ x.1 x.2).1
    K := fun x ↦ (col req ctrl ξs θ x.1 x.2).2
    active_t := ?_
    not_mem_K := ?_
    ξs_mem := ?_
    uniform_mem := ?_
    mono := ?_
    complete := ?_
    θ_mem := ?_
    height_lt := ?_ }⟩
  · rintro ⟨β, k⟩ ξ hξ
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp] at hξ
    exact levStep_active hξ
  · rintro ⟨β, k⟩
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_notMem
  · rintro ⟨β, k⟩ j hj
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_mem (mem_seed_ξs hj) (hξa j) ⟨_, _, hξr j⟩
  · intro A ξ hξA hp
    by_cases hA : ∃ β₀, (ctrl β₀).A = A
    · obtain ⟨β₀, hβ₀⟩ := hA
      have hAc : A.Countable := hβ₀ ▸ hS.countable_A β₀
      have hUc : (usedStages req ctrl ξs θ A).Countable := by
        refine Countable.mono ?_ (hAc.biUnion fun γ _ ↦
          countable_iUnion fun k ↦ (col req ctrl ξs θ γ k).1.countable_toSet)
        rintro ζ ⟨γ, hγ, k, hζ, -⟩
        exact mem_biUnion hγ (mem_iUnion.2 ⟨k, hζ⟩)
      obtain ⟨γ, hγ, k', hk'⟩ := hξA
      have hact : (baloghFrame req ctrl).Active ξ := by
        obtain ⟨prev, hpr⟩ := hlev γ k'
        simp only [hpr] at hk'
        exact levStep_active hk'
      obtain ⟨j, hj⟩ := exists_enumStages hUc ⟨γ, hγ, k', hk', hp, hact⟩
      refine ⟨j + 1, fun β hβA hlt k hk ↦ ?_⟩
      have hTβ : T β = usedStages req ctrl ξs θ A := by
        simp only [hT, hβA]
        exact ite_eq_left_iff.2 fun h ↦ absurd hlt h
      obtain ⟨prev, hpr⟩ := hlev β k
      simp only [hpr]
      exact levStep_mem (mem_seed_enum (by omega) (hTβ ▸ hj)) hact hp
    · exact ⟨0, fun β hβ ↦ absurd ⟨β, hβ⟩ hA⟩
  · intro β j k hjk ξ hξ hp
    simp only [hcol] at hξ ⊢
    exact lev_mono hjk hξ hp
  · rintro ⟨β, k⟩
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_complete
  · rintro ⟨β, k⟩
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp]
    exact levStep_mem mem_seed_θ (hθa β) ⟨_, _, hθr β⟩
  · rintro ⟨β, k⟩ ξ hξ n S hS'
    obtain ⟨prev, hp⟩ := hlev β k
    simp only [hp] at hξ
    exact levStep_height hξ n S hS'

end TopologyByExample.ScreenableDowker
