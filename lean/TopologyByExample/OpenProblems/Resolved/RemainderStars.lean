/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Clopen subsets of `ℕ*`

The clopen subsets of `ℕ*` are the sets `star A` of the free ultrafilters containing a fixed
`A ⊆ ℕ`, with inclusion modulo finite sets. Two disjoint countable unions of clopen sets are
separated by a clopen set, so they have disjoint closures.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RemainderStars

/-- The free ultrafilters that contain `A`. -/
@[expose] def star (A : Set ℕ) : Set BetaNatRemainder := {u | A ∈ u.val}

theorem mem_star {A : Set ℕ} {u : BetaNatRemainder} : u ∈ star A ↔ A ∈ u.val := Iff.rfl

theorem isClopen_star (A : Set ℕ) : IsClopen (star A) :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

private theorem isClosed_free : IsClosed {u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite} := by
  have : {u : Ultrafilter ℕ | (u : Filter ℕ) ≤ cofinite} =
      ⋂ x : ℕ, {u | ({x} : Set ℕ) ∈ u}ᶜ := by
    ext u
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff]
    constructor
    · intro h x
      exact Ultrafilter.compl_mem_iff_notMem.1 (h (finite_singleton x).compl_mem_cofinite)
    · intro h s hs
      by_contra hsu
      obtain ⟨x, -, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (mem_cofinite.1 hs)
        (Ultrafilter.compl_mem_iff_notMem.2 hsu)
      exact h x (Ultrafilter.mem_pure.2 rfl)
  rw [this]
  exact isClosed_iInter fun x => (ultrafilter_isOpen_basic _).isClosed_compl

instance compactSpace_remainder : CompactSpace BetaNatRemainder :=
  isCompact_iff_compactSpace.mp isClosed_free.isCompact

theorem exists_star_subset {G : Set BetaNatRemainder} (hG : IsOpen G) {u : BetaNatRemainder}
    (hu : u ∈ G) : ∃ A ∈ u.val, star A ⊆ G := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hG
  obtain ⟨_, ⟨A, rfl⟩, h, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hV
  exact ⟨A, h, fun v hv => hs hv⟩

theorem infinite_of_mem {u : BetaNatRemainder} {A : Set ℕ} (hA : A ∈ u.val) : A.Infinite := by
  intro h
  exact Ultrafilter.compl_mem_iff_notMem.1 (u.property h.compl_mem_cofinite) hA

theorem cofinite_mem {u : BetaNatRemainder} {A : Set ℕ} (hA : Aᶜ.Finite) : A ∈ u.val := by
  by_contra h
  exact infinite_of_mem (Ultrafilter.compl_mem_iff_notMem.mpr h) hA

/-- A filter of infinite sets is contained in a free ultrafilter. -/
theorem exists_le {F : Filter ℕ} [F.NeBot] (hF : F ≤ cofinite) :
    ∃ u : BetaNatRemainder, (u.val : Filter ℕ) ≤ F := by
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le F
  exact ⟨⟨u, hu.trans hF⟩, hu⟩

theorem star_nonempty {A : Set ℕ} (hA : A.Infinite) : (star A).Nonempty := by
  have : (cofinite ⊓ 𝓟 A).NeBot := cofinite_inf_principal_neBot_iff.mpr hA
  obtain ⟨u, hu⟩ := exists_le (F := cofinite ⊓ 𝓟 A) inf_le_left
  exact ⟨u, hu.trans inf_le_right (mem_principal_self A)⟩

theorem star_subset_iff {A B : Set ℕ} : star A ⊆ star B ↔ (A \ B).Finite := by
  constructor
  · intro h
    by_contra hf
    obtain ⟨u, hu⟩ := star_nonempty hf
    obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem
      (inter_mem hu (h (show A ∈ u.val from mem_of_superset hu sdiff_subset)))
    exact hx.2 hx'
  · intro h u hu
    have : (A \ B)ᶜ ∈ u.val := cofinite_mem (by rwa [compl_compl])
    exact mem_of_superset (inter_mem hu this) fun x hx => by_contra fun hB => hx.2 ⟨hx.1, hB⟩

theorem star_inter (A B : Set ℕ) : star (A ∩ B) = star A ∩ star B := by
  ext u
  exact inter_mem_iff

theorem star_compl (A : Set ℕ) : star Aᶜ = (star A)ᶜ := by
  ext u
  exact Ultrafilter.compl_mem_iff_notMem

theorem star_eq_empty {A : Set ℕ} (h : A.Finite) : star A = ∅ :=
  eq_empty_of_forall_notMem fun _ hu => infinite_of_mem hu h

theorem disjoint_star_iff {A B : Set ℕ} : Disjoint (star A) (star B) ↔ (A ∩ B).Finite := by
  rw [disjoint_iff_inter_eq_empty, ← star_inter]
  refine ⟨fun h => ?_, star_eq_empty⟩
  by_contra hf
  exact (star_nonempty hf).ne_empty h

/-- Every clopen set is of the form `star A`. -/
theorem exists_star_eq {S : Set BetaNatRemainder} (hS : IsClopen S) : ∃ A, S = star A := by
  classical
  choose A hA hAS using fun u : S => exists_star_subset hS.isOpen u.property
  obtain ⟨t, ht⟩ := hS.isClosed.isCompact.elim_finite_subcover (fun u : S => star (A u))
    (fun u => (isClopen_star _).isOpen) fun u hu => mem_iUnion.mpr ⟨⟨u, hu⟩, hA ⟨u, hu⟩⟩
  refine ⟨⋃ u ∈ t, A u, Subset.antisymm (fun u hu => ?_) fun u hu => ?_⟩
  · obtain ⟨v, hv, hvu⟩ := mem_iUnion₂.mp (ht hu)
    exact mem_of_superset hvu (subset_biUnion_of_mem (u := A) hv)
  · obtain ⟨v, -, hv⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).mp hu
    exact hAS v hv

/-- Disjoint countable unions of clopen sets are separated by a clopen set. -/
theorem exists_separation {A B : ℕ → Set ℕ} (h : ∀ m n, (A m ∩ B n).Finite) :
    ∃ C : Set ℕ, (∀ n, (A n \ C).Finite) ∧ ∀ n, (B n ∩ C).Finite := by
  refine ⟨⋃ n, A n \ ⋃ k ∈ Iic n, B k, fun n => ?_, fun n => ?_⟩
  · refine ((finite_Iic n).biUnion fun k _ => h n k).subset fun x hx => ?_
    by_contra hc
    refine hx.2 (mem_iUnion.mpr ⟨n, hx.1, fun hB => hc ?_⟩)
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hB
    exact mem_iUnion₂.mpr ⟨k, hk, hx.1, hxk⟩
  · refine ((finite_Iio n).biUnion fun k _ => h k n).subset fun x hx => ?_
    obtain ⟨k, hkA, hkB⟩ := mem_iUnion.mp hx.2
    refine mem_iUnion₂.mpr ⟨k, mem_Iio.mpr (not_le.mp fun hnk => hkB ?_), hkA, hx.1⟩
    exact mem_iUnion₂.mpr ⟨n, hnk, hx.1⟩

/-- `ℕ*` is an F-space: disjoint countable unions of clopen sets have disjoint closures. -/
theorem disjoint_closure {S T : ℕ → Set BetaNatRemainder} (hS : ∀ n, IsClopen (S n))
    (hT : ∀ n, IsClopen (T n)) (h : ∀ m n, Disjoint (S m) (T n)) :
    Disjoint (closure (⋃ n, S n)) (closure (⋃ n, T n)) := by
  choose A hA using fun n => exists_star_eq (hS n)
  choose B hB using fun n => exists_star_eq (hT n)
  obtain ⟨C, h₁, h₂⟩ := exists_separation fun m n =>
    disjoint_star_iff.mp (by rw [← hA m, ← hB n]; exact h m n)
  have k₁ : closure (⋃ n, S n) ⊆ star C := closure_minimal
    (iUnion_subset fun n => (hA n).trans_subset (star_subset_iff.mpr (h₁ n)))
    (isClopen_star C).isClosed
  have k₂ : closure (⋃ n, T n) ⊆ (star C)ᶜ := closure_minimal
    (iUnion_subset fun n => (hB n).trans_subset
      (disjoint_star_iff.mpr (h₂ n)).subset_compl_right) (isClopen_star C).isOpen.isClosed_compl
  exact disjoint_compl_right.mono k₁ k₂

/-- Points of an open set of `ℕ*` have clopen neighbourhoods inside it. -/
theorem exists_isClopen_subset {G : Set BetaNatRemainder} (hG : IsOpen G) {u : BetaNatRemainder}
    (hu : u ∈ G) : ∃ C, IsClopen C ∧ u ∈ C ∧ C ⊆ G := by
  obtain ⟨A, hA, h⟩ := exists_star_subset hG hu
  exact ⟨star A, isClopen_star A, hA, h⟩

end TopologyByExample.OpenProblems.Resolved.RemainderStars
