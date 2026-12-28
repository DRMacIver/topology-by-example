/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CompactUltrafilterSelection
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.PairFanUltrafilter

/-!
# Singleton selections in a single ultrafilter space

When the tower number is the continuum, meet one dense family for each sequence
of sets. A free ultrafilter obtained this way witnesses strong fan tightness
without the Reznichenko property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Filter Set

namespace TopologyByExample.UltrafilterSelection

/-- The range of some selection of each sequence of members still belongs to the ultrafilter. -/
def Selects (U : Ultrafilter ℕ) : Prop :=
  ∀ S : ℕ → Set ℕ, (∀ n, S n ∈ U) → ∃ x : ℕ → ℕ, (∀ n, x n ∈ S n) ∧ range x ∈ U

private def choices (S : ℕ → Set ℕ) : Set (Set ℕ) :=
  {B | (∃ n, Disjoint B (S n)) ∨ (∃ x : ℕ → ℕ, (∀ n, x n ∈ S n) ∧ B = range x)}

private theorem dense (S : ℕ → Set ℕ) (A : Set ℕ) (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ B ∈ choices S := by
  classical
  by_cases h : ∃ n, (A ∩ S n).Finite
  · obtain ⟨n, hn⟩ := h
    refine ⟨_, sdiff_subset, hA.sdiff hn, .inl ⟨n, disjoint_left.mpr ?_⟩⟩
    exact fun _ hb hs ↦ hb.2 ⟨hb.1, hs⟩
  have pick (n : ℕ) : ∃ x ∈ A ∩ S n, n < x := by
    have hi : (A ∩ S n).Infinite := fun hf ↦ h ⟨n, hf⟩
    obtain ⟨x, hx, hgt⟩ := hi.exists_notMem_finite (finite_Iic n)
    exact ⟨x, hx, lt_of_not_ge hgt⟩
  choose x hx hgt using pick
  refine ⟨range x, range_subset_iff.mpr fun n ↦ (hx n).1, ?_,
    .inr ⟨x, fun n ↦ (hx n).2, rfl⟩⟩
  intro hf
  obtain ⟨n, hn⟩ := hf.bddAbove
  exact (hgt n).not_ge (hn (mem_range_self n))

/-- If the tower number is the continuum there is a free ultrafilter admitting
singleton selections from its members. -/
theorem exists_selecting (ht : towerNumber = 𝔠) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ Selects U := by
  have hsize : #(ℕ → Set ℕ) ≤ towerNumber := by
    rw [← power_def, mk_set, mk_nat, two_power_aleph0, continuum_power_aleph0, ht]
  obtain ⟨U, hu, hm⟩ := meetsDenseFamilies_towerNumber _ hsize choices dense
  refine ⟨U, hu, fun S hs ↦ ?_⟩
  obtain ⟨B, hb, (⟨n, hn⟩ | ⟨x, hx, rfl⟩)⟩ := hm S
  · obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem hb (hs n))
    exact (disjoint_left.mp hn hk hk').elim
  exact ⟨x, hx, hb⟩

open SingleUltrafilter

/-- The selection property on the isolated points gives strong fan tightness. -/
theorem Selects.strongFan {U : Ultrafilter ℕ} (hu : Selects U) :
    FanTightness .one (SingleUltrafilter U) := by
  classical
  constructor
  intro p S hs
  by_cases h : ∃ n, p ∈ S n
  · obtain ⟨n, hn⟩ := h
    have hne (j : ℕ) : (S j).Nonempty :=
      (Set.nonempty_of_mem (hs j)).of_closure
    choose y hy using hne
    let x (j : ℕ) := if j = n then p else y j
    refine ⟨fun j ↦ {x j}, fun j ↦ singleton_subset_iff.mpr ?_,
      fun _ ↦ CoverGames.Size.allows_singleton _ _, subset_closure ?_⟩
    · by_cases hj : j = n
      · simpa [x, hj] using hn
      simpa [x, hj] using hy j
    exact mem_iUnion.mpr ⟨n, by simp [x]⟩
  have hp : p = point U := by
    by_contra hne
    obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp (hs 0) _ (isOpen_singleton_of_ne hne) rfl
    exact h ⟨0, hy⟩
  subst p
  have hm (n : ℕ) : nat U ⁻¹' S n ∈ U := by
    by_contra hn
    exact h ⟨n, (isClosed_of_preimage_notMem hn).closure_eq ▸ hs n⟩
  obtain ⟨x, hx, hmem⟩ := hu _ hm
  refine ⟨fun j ↦ {nat U (x j)}, fun j ↦ singleton_subset_iff.mpr (hx j),
    fun _ ↦ CoverGames.Size.allows_singleton _ _, mem_closure_iff.mpr ?_⟩
  intro V ho hp
  obtain ⟨k, hk, j, rfl⟩ := Filter.nonempty_of_mem (inter_mem (isOpen_iff.mp ho hp) hmem)
  exact ⟨_, hk, mem_iUnion.mpr ⟨j, rfl⟩⟩

variable (ht : towerNumber = 𝔠)

/-- A single ultrafilter space for an ultrafilter meeting the selection requirements. -/
abbrev Space := SingleUltrafilter (exists_selecting ht).choose

/-- The chosen single ultrafilter space has countable strong fan tightness. -/
theorem strongFan : FanTightness .one (Space ht) :=
  (exists_selecting ht).choose_spec.2.strongFan

/-- Freeness gives clopen separation of points. -/
theorem separated : TotallySeparatedSpace (Space ht) :=
  totallySeparatedSpace (exists_selecting ht).choose_spec.1

/-- No infinite subset is compact. -/
theorem anticompact : AnticompactSpace (Space ht) :=
  anticompactSpace

/-- The countable isolated part has no Reznichenko witness at the extra point. -/
theorem not_reznichenkoSpace : ¬ReznichenkoSpace (Space ht) :=
  not_reznichenko _

end TopologyByExample.UltrafilterSelection
