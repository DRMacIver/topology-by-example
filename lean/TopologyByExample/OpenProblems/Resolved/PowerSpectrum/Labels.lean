/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SelectiveLimits

/-!
# Separating neighbouring indices for a family of selective ultrafilters

Given a common finite-to-one map on the natural numbers, separate the images of
a countable family of inequivalent selective ultrafilters, leaving a gap between
sets assigned to different ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

/-- A family of pairwise inequivalent free selective ultrafilters. -/
structure Labels (I : Type) where
  /-- The ultrafilter at each index. -/
  p : I → Ultrafilter ℕ
  /-- All labels are free. -/
  free : ∀ i, (p i : Filter ℕ) ≤ cofinite
  /-- All labels are selective. -/
  sel : ∀ i, IsSelective (p i)
  /-- No two different labels are isomorphic. -/
  apart : ∀ {i j}, Equivalent (p i) (p j) → i = j

namespace Labels

variable {I : Type} (P : Labels I)

/-- A subfamily of the labelling. -/
def restrict (D : Set I) : Labels D where
  p i := P.p i.val
  free i := P.free i.val
  sel i := P.sel i.val
  apart h := Subtype.ext (P.apart h)

theorem tails (i : I) : (P.p i : Filter ℕ) ≤ atTop :=
  (P.free i).trans_eq Nat.cofinite_eq_atTop

open SelectiveLimits

variable [Countable I]

private theorem isolate (u v : I → BetaNatRemainder)
    (hu : ∀ i, IsSelective (u i).val ∧ Equivalent (P.p i) (u i).val)
    (hv : ∀ i, IsSelective (v i).val ∧ Equivalent (P.p i) (v i).val) :
    ∃ W : I → Set ℕ, (∀ i, W i ∈ (u i).val ∧ W i ∈ (v i).val) ∧
      Pairwise fun i j ↦ Disjoint (W i) (W j) := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let others (i : I) := (u '' {j | j ≠ i}) ∪ (v '' {j | j ≠ i})
  have one (i : I) (a : BetaNatRemainder)
      (ha : IsSelective a.val ∧ Equivalent (P.p i) a.val) :
      ∃ A ∈ a.val, ∀ b ∈ others i, A ∉ b.val := by
    apply exists_mem_notMem ha.1 (((to_countable _).image u).union ((to_countable _).image v))
    rintro (⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩)
    · exact hj (P.apart ((hu j).2.trans ha.2.symm))
    exact hj (P.apart ((hv j).2.trans ha.2.symm))
  choose A ha hA using fun i ↦ one i _ (hu i)
  choose B hb hB using fun i ↦ one i _ (hv i)
  let C i := A i ∪ B i
  let W i := C i \ ⋃ j ∈ {j | e j < e i}, C j
  have good (i : I) (b : BetaNatRemainder) (h : b = u i ∨ b = v i)
      (hC : C i ∈ b.val) : W i ∈ b.val := by
    have hf : {j | e j < e i}.Finite := (finite_Iio _).preimage he.injOn
    unfold W
    rw [Set.sdiff_eq, compl_iUnion₂]
    refine inter_mem hC ((biInter_mem hf).mpr fun j hj ↦ ?_)
    have hne : i ≠ j := fun h ↦ (ne_of_lt (show e j < e i from hj)) (congrArg e h.symm)
    have hmem : b ∈ others j := h.elim
      (fun he ↦ .inl ⟨i, hne, he.symm⟩) (fun he ↦ .inr ⟨i, hne, he.symm⟩)
    rw [show C j = A j ∪ B j from rfl, compl_union]
    exact inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr (hA _ _ hmem))
      (Ultrafilter.compl_mem_iff_notMem.mpr (hB _ _ hmem))
  have dis {i j} (h : e i < e j) : Disjoint (W i) (W j) :=
    disjoint_left.mpr fun _ hx hy ↦ hy.2 (mem_iUnion₂.mpr ⟨i, h, hx.1⟩)
  exact ⟨W, fun i ↦ ⟨good i _ (.inl rfl) (mem_of_superset (ha i) subset_union_left),
    good i _ (.inr rfl) (mem_of_superset (hb i) subset_union_right)⟩,
    fun _ _ h ↦ (lt_or_gt_of_ne (he.ne h)).elim dis fun h ↦ (dis h).symm⟩

/-- Select a member of each label, avoiding equal and successive values of a given
block index across different labels. -/
theorem separate (f : ℕ → ℕ) (hf : Tendsto f atTop atTop) :
    ∃ W : I → Set ℕ, (∀ i, W i ∈ P.p i) ∧
      ∀ i j n m, n ∈ W i → m ∈ W j → (f m = f n ∨ f m = f n + 1) → i = j := by
  have push (g : ℕ → ℕ) (hg : Tendsto g atTop atTop) (i) :
      ((P.p i).map g : Filter ℕ) ≤ cofinite := by
    rw [Nat.cofinite_eq_atTop]
    exact hg.mono_left (P.tails i)
  let u i : BetaNatRemainder := ⟨_, push f hf i⟩
  let v i : BetaNatRemainder := ⟨_, push (fun n ↦ f n + 1)
    (tendsto_atTop_mono (fun n ↦ Nat.le_succ (f n)) hf) i⟩
  obtain ⟨Y, hy, hdis⟩ := P.isolate u v
    (fun i ↦ selective_map (P.sel i) rfl (u i).property)
    (fun i ↦ selective_map (P.sel i) rfl (v i).property)
  refine ⟨fun i ↦ {n | f n ∈ Y i ∧ f n + 1 ∈ Y i},
    fun i ↦ inter_mem (Ultrafilter.mem_map.mp (hy i).1) (Ultrafilter.mem_map.mp (hy i).2), ?_⟩
  intro i j n m hn hm he
  by_contra h
  refine disjoint_left.mp (hdis h) ?_ hm.1
  rcases he with he | he
  · exact he.symm ▸ hn.1
  exact he.symm ▸ hn.2

end Labels

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
