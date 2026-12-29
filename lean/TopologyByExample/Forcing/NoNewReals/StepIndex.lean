/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Tower

/-!
# Reindexing a tower at limits and their successors

The first index representing an ordinal is determined by counting
back from the order of the tower. Each limit and its immediate
successor are represented by two consecutive indices.


This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ₀ κ K a b : ZFSet.{u}}

/-- An ordinal is paired if it is zero, a limit or the successor of one. -/
@[expose] def PairStage (a : ZFSet.{u}) : Prop := ZFSet.sUnion (ZFSet.sUnion a) = ZFSet.sUnion a

theorem sUnion_limit (ha : IsLimitOrdinal a) : ZFSet.sUnion a = a := by
  ext x
  rw [ZFSet.mem_sUnion]
  exact ⟨fun ⟨_, hy, hx⟩ ↦ ha.1.isTransitive _ hy hx,
    fun hx ↦ ⟨_, ha.2.2 _ hx, ZFSet.mem_insert _ _⟩⟩

theorem pairStage_limit (ha : IsLimitOrdinal a) : PairStage a :=
  congrArg ZFSet.sUnion (sUnion_limit ha)

theorem pairStage_succ (ha : IsLimitOrdinal a) : PairStage (insert a a) := by
  unfold PairStage
  rw [sUnion_insert_self ha.1]
  exact sUnion_limit ha

namespace StepIndex

open Classical in
private def step (a : ZFSet.{u}) : ZFSet.{u} :=
  if ZFSet.sUnion a = a then a else insert a a

private theorem step_ord (ha : a.IsOrdinal) : (step a).IsOrdinal := by
  unfold step
  split
  exacts [ha, ZFSet.isOrdinal_succ ha]

private theorem step_model (h : Model V θ₀ K) (ha : a ∈ K) : step a ∈ K := by
  unfold step
  split
  exacts [ha, elemSubmodel_insert_mem h.mem h.regular h.omega h.elem.2.2 ha ha]

private theorem step_union (ha : a.IsOrdinal) : ZFSet.sUnion (step a) = a := by
  unfold step
  split
  · assumption
  · exact sUnion_insert_self ha

theorem succ_lt (hκ : κ.IsOrdinal) (ha : a ∈ κ) : insert a a ∈ insert κ κ := by
  by_cases h : insert a a ∈ κ
  exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert_iff.mpr (.inl (eq_succ_of_notMem hκ ha h))]

private theorem step_lt (hκ : κ.IsOrdinal) (ha : a ∈ κ) : step a ∈ insert κ κ := by
  unfold step
  split
  exacts [ZFSet.mem_insert_of_mem _ ha, succ_lt hκ ha]

private theorem step_below (ha : a.IsOrdinal) (hb : b.IsOrdinal) :
    b ∈ step a ↔ ZFSet.sUnion b ∈ a := by
  have hbo := isOrdinal_sUnion fun _ h ↦ hb.mem h
  have hs : ZFSet.sUnion b ⊆ b := by
    intro x hx
    obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact hb.isTransitive _ hy hx
  rcases hb.mem_trichotomous ha with h | rfl | h
  · refine iff_of_true ?_ (hbo.mem_of_subset_of_mem ha hs h)
    unfold step
    split
    exacts [h, ZFSet.mem_insert_of_mem _ h]
  · unfold step
    split
    next he => rw [he]
    next he =>
      exact iff_of_true (ZFSet.mem_insert _ _)
        (((hbo.subset_iff_eq_or_mem hb).mp hs).resolve_left he)
  · refine iff_of_false ?_ ((hbo.notMem_iff_subset ha).mpr fun x hx ↦
      ZFSet.mem_sUnion.mpr ⟨a, h, hx⟩)
    unfold step
    split
    · exact ZFSet.mem_asymm h
    · intro hh
      rcases ZFSet.mem_insert_iff.mp hh with rfl | hh
      exacts [ZFSet.mem_irrefl _ h, ZFSet.mem_asymm h hh]

private theorem ord (ha : a.IsOrdinal) : (ZFSet.sUnion a).IsOrdinal :=
  isOrdinal_sUnion fun _ h ↦ ha.mem h

private theorem sub (ha : a.IsOrdinal) : ZFSet.sUnion a ⊆ a := by
  intro x hx
  obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
  exact ha.isTransitive _ hy hx

private theorem step_sUnion (ha : a.IsOrdinal) (h : ¬ PairStage a) :
    step (ZFSet.sUnion a) = a := by
  have hd : ZFSet.sUnion a ≠ a := fun he ↦ h (congrArg ZFSet.sUnion he)
  have hm := (((ord ha).subset_iff_eq_or_mem ha).mp (sub ha)).resolve_left hd
  unfold step
  unfold PairStage at h
  rw [ite_eq_right h]
  refine eq_succ_of_notMem ha hm fun h' ↦ ZFSet.mem_irrefl (ZFSet.sUnion a) ?_
  exact ZFSet.mem_sUnion.mpr ⟨_, h', ZFSet.mem_insert _ _⟩

open Classical in
/-- The first position representing the ordinal. -/
def start (a : ZFSet.{u}) : ZFSet.{u} :=
  if PairStage a then step a else step (step a)

open Classical in
/-- The index represented by the position. -/
def index (a : ZFSet.{u}) : ZFSet.{u} :=
  if PairStage (ZFSet.sUnion a) then ZFSet.sUnion a else ZFSet.sUnion (ZFSet.sUnion a)

theorem index_model (h : Model V θ₀ K) (ha : a ∈ K) : index a ∈ K := by
  unfold index
  split
  exacts [h.sUnion_mem ha, h.sUnion_mem (h.sUnion_mem ha)]

theorem index_iff : b = index a ↔
    (PairStage (ZFSet.sUnion a) ∧ b = ZFSet.sUnion a) ∨
    (¬ PairStage (ZFSet.sUnion a) ∧ b = ZFSet.sUnion (ZFSet.sUnion a)) := by
  unfold index
  split <;> simp_all

/-- The two unions used in the computation are bounded by K. -/
theorem pure_index (k i j : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.sUnion (ρ i) ∈ ρ k ∧ ZFSet.sUnion (ZFSet.sUnion (ρ i)) ∈ ρ k ∧
      ρ j = index (ρ i) := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∃ x ∈ ρ k, x = ZFSet.sUnion (ρ i) ∧ ∃ y ∈ ρ k, y = ZFSet.sUnion x ∧
      ((y = ZFSet.sUnion y ∧ ρ j = x) ∨ (y ≠ ZFSet.sUnion y ∧ ρ j = y)) :=
    .bex k ((PureDelta0.isSUnion (i + 1) 0).and (.bex (k + 1)
      ((PureDelta0.isSUnion 1 0).and (((PureDelta0.isSUnion 0 0).and (.eq (j + 2) 1)).or
        ((PureDelta0.isSUnion 0 0).not.and (.eq (j + 2) 0))))))
  refine h.of_iff fun ρ ↦ ?_
  rw [index_iff]
  unfold PairStage
  constructor
  · rintro ⟨x, hx, rfl, y, hy, rfl, h⟩
    exact ⟨hx, hy, h.imp (And.imp_left Eq.symm) (And.imp_left Ne.symm)⟩
  · rintro ⟨hx, hy, h⟩
    exact ⟨_, hx, rfl, _, hy, rfl, h.imp (And.imp_left Eq.symm) (And.imp_left Ne.symm)⟩

theorem start_ord (ha : a.IsOrdinal) : (start a).IsOrdinal := by
  unfold start
  split
  exacts [step_ord ha, step_ord (step_ord ha)]

theorem start_model (h : Model V θ₀ K) (ha : a ∈ K) : start a ∈ K := by
  unfold start
  split
  exacts [step_model h ha, step_model h (step_model h ha)]

theorem start_lt (hκ : κ.IsOrdinal) (ha : a ∈ κ) :
    start a ∈ insert (insert κ κ) (insert κ κ) := by
  unfold start
  split
  exacts [ZFSet.mem_insert_of_mem _ (step_lt hκ ha),
    step_lt (ZFSet.isOrdinal_succ hκ) (step_lt hκ ha)]

theorem index_start (ha : a.IsOrdinal) : index (start a) = a := by
  unfold start
  split
  next h => rw [index, step_union ha, ite_eq_left h]
  next h =>
    have hn : ¬ PairStage (step a) := by
      unfold PairStage
      rw [step_union ha]
      exact fun he ↦ h (congrArg ZFSet.sUnion he)
    rw [index, step_union (step_ord ha), ite_eq_right hn, step_union ha]

theorem index_succ_start (ha : a.IsOrdinal) (h : PairStage a) :
    index (insert (start a) (start a)) = a := by
  unfold index
  rw [sUnion_insert_self (start_ord ha)]
  unfold start
  rw [ite_eq_left h]
  unfold PairStage
  rw [step_union ha]
  split
  · next he => exact ite_eq_left he
  · rfl

private theorem cross (ha : a.IsOrdinal) (hb : b.IsOrdinal)
    (h : ¬(PairStage a ↔ PairStage (ZFSet.sUnion b))) :
    ZFSet.sUnion (ZFSet.sUnion b) ∈ a ↔ ZFSet.sUnion b ∈ a := by
  refine ⟨fun he ↦ ?_, fun he ↦ (ord (ord hb)).mem_of_subset_of_mem ha (sub (ord hb)) he⟩
  · have hs : ZFSet.sUnion (ZFSet.sUnion b) ⊆ ZFSet.sUnion a :=
      fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨_, he, hx⟩
    have hn : ZFSet.sUnion (ZFSet.sUnion b) ≠ ZFSet.sUnion a := by
      intro heq
      apply h
      unfold PairStage
      rw [heq]
    have hu := (((ord (ord hb)).subset_iff_eq_or_mem (ord ha)).mp hs).resolve_left hn
    have hx := (step_below (ord ha) (ord hb)).mpr hu
    by_cases hf : PairStage a
    · have hstep : step (ZFSet.sUnion a) = ZFSet.sUnion a := ite_eq_left hf
      rw [hstep] at hx
      exact sub ha hx
    · rwa [step_sUnion ha hf] at hx

theorem below (ha : a.IsOrdinal) (hb : b.IsOrdinal) :
    b ∈ start a ↔ index b ∈ a := by
  unfold start index
  split
  · rw [step_below ha hb]
    split
    · rfl
    · exact (cross ha hb (by simp_all)).symm
  · rw [step_below (step_ord ha) hb, step_below ha (ord hb)]
    split
    · exact cross ha hb (by simp_all)
    · rfl

theorem above (ha : a.IsOrdinal) (hb : b.IsOrdinal) :
    start a ⊆ b ↔ a ⊆ index b := by
  have ho : (index b).IsOrdinal := by
    unfold index
    split
    exacts [ord hb, ord (ord hb)]
  rw [← hb.notMem_iff_subset (start_ord ha), ← ho.notMem_iff_subset ha]
  exact not_congr (below ha hb)

end StepIndex

end TopologyByExample.Forcing.NoNewReals
