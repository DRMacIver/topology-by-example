/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Equivalence
public import TopologyByExample.Theorems.ScottGames.ScottGame.Lattice

/-!
# Countable members are enough for the combinatorial obstruction

Use just one cell of the grid to obtain a new system of closed families
on the same index set. Every allowed set of indices is now countable.
These systems also give a complete lattice witnessing the failure
of first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open SequentialScott.Tokens He

namespace CoverFamilies

open Columns (cell)

variable (H : CoverFamilies)

theorem thin_column {s t : ℚ} (h : s < t) (E : ℕ → Set OmegaOne)
    (hE : ∀ n, H.grid.wide t cell (E n)) (S : Set ℕ) (hs : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ H.grid.wide s cell (⋃ i ∈ T, E i) := by
  let e := hs.natEmbedding _
  let p (i : ℕ) := (Prod.mk cell) '' E (e i)
  have hr (i c) : H.grid.narrow s c (row (p i) c) := by
    by_cases hc : c = cell
    · subst c
      rw [show row (p i) cell = E (e i) by ext a; simp [row, p]]
      exact H.grid.lower h (hE _)
    rw [show row (p i) c = ∅ by
      apply eq_empty_iff_forall_notMem.mpr
      rintro a ⟨b, _, he⟩
      exact hc (congrArg Prod.fst he).symm]
    exact H.grid.zero _ _
  obtain ⟨r, hr', hw⟩ := widen_sequence (H := H) (s := s) p hr
  have hi : (range r).Infinite := infinite_of_forall_exists_gt fun n ↦
    ⟨_, mem_range_self (n + 1), hr' (n + 1)⟩
  refine ⟨(Subtype.val ∘ e) '' range r, fun _ ⟨n, _, he⟩ ↦ he ▸ (e n).property,
    hi.image ((Subtype.val_injective.comp e.injective).injOn),
    (hw cell).weaken le_rfl le_rfl ?_⟩
  intro a ha
  obtain ⟨_, ⟨_, ⟨n, rfl⟩, rfl⟩, h'⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion.mpr ⟨n, a, h', rfl⟩

/-- Each allowed support in this equivalent system is countable. -/
def normalized : CoverFamilies where
  allow s := H.grid.wide s cell
  restrict := by
    intro s t D E h he h'
    have hx : H.fits (low s) (u s) cell E :=
      h.eq_or_lt.elim (fun e ↦ e.symm ▸ h') fun hl ↦ H.grid.widen (H.grid.lower hl h')
    exact hx.weaken le_rfl le_rfl he
  one s a := H.grid.one s cell a
  limit := fun {s _} f E h ↦ limit_fits (H := H) (t := low s) (r := u s) (c := cell) f E h
  thin := H.thin_column
  misses s E h := by
    obtain ⟨b, hb⟩ := Luzin.later (⋃ i, E i) (countable_iUnion fun i ↦
      fits.small (H := H) (t := low s) (r := u s) (c := cell) (h i))
    exact ⟨b, fun i hi ↦ lt_irrefl b (hb b (mem_iUnion.mpr ⟨i, hi⟩))⟩

theorem small {s : ℚ} {D : Set OmegaOne} (hd : H.normalized.allow s D) : D.Countable :=
  fits.small (H := H) (t := low s) (r := u s) (c := cell) hd

/-- For a single cell the tail-union construction is especially simple. -/
def columnSystem : Columns.System where
  allow := H.normalized.allow
  restrict := H.normalized.restrict
  one := H.normalized.one
  small := H.small
  tails := by
    intro s t h _ ι f E hE hl
    obtain ⟨e, _, he⟩ := both f E (fun i ↦ H.small (hE i)) hl (fun _ _ ↦ True)
      (fun _ ↦ Eventually.of_forall fun _ ↦ trivial)
    obtain ⟨T, _, hT, ha⟩ := H.normalized.thin h (fun n ↦ E (e n)) (fun _ ↦ hE _)
      univ infinite_univ
    choose r hr hr' using fun n ↦ hT.exists_gt n
    let B n := ⋃ i ≥ n, E (e (r i))
    refine ⟨e ∘ r, B, fun n ↦ H.normalized.restrict le_rfl ?_ ha, ?_,
      fun n _ hz ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hz⟩, ?_⟩
    · intro a h
      obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨r i, hr i, hi⟩
    · intro n m hnm a hz
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion₂.mpr ⟨i, hnm.trans hi, hi'⟩
    intro a
    obtain ⟨k, hk⟩ := eventually_atTop.mp (he a)
    constructor
    · intro h
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (h k)
      exact (hk _ (hi.trans (hr' i).le)).mp hi'
    intro h n
    exact mem_iUnion₂.mpr ⟨max k n, le_max_right _ _,
      (hk _ ((le_max_left k n).trans (hr' _).le)).mpr h⟩

instance : Columns.Free H.columnSystem := ⟨fun _ _ ↦ rfl⟩

theorem stable : Columns.Stable H.columnSystem := by
  intro s ι f E h
  exact H.normalized.limit f E h

end CoverFamilies

/-- Purely combinatorial, with an explicit countability requirement. -/
def SparseLevels : Prop :=
  ∃ H : CoverFamilies, ∀ s E, H.allow s E → E.Countable

theorem failure_iff_families : ¬Sobriety ↔ Nonempty CoverFamilies := by
  rw [equivalences.2.2.2.2.2.2.2, not_not]

theorem failure_iff_sparse : ¬Sobriety ↔ SparseLevels := by
  rw [failure_iff_families]
  exact ⟨fun ⟨H⟩ ↦ ⟨H.normalized, fun _ _ ↦ H.small⟩, fun ⟨H, _⟩ ↦ ⟨H⟩⟩

end TopologyByExample.ScottGame
