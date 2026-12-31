/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.CpFanIndexed
import Mathlib.Data.Nat.Pairing

/-!
# Hereditary Rothberger selection with ambient open sets

We work with relative covers by open sets of the ambient space. This makes
countable unions, continuous images and the passage to embedded subspaces
particularly simple.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {S T : Set X}

/-- Any subset of the given set can be covered by taking one member from each
of a sequence of nonempty covers by ambient open sets. -/
def Selects (S : Set X) : Prop :=
  ∀ A ⊆ S, ∀ U : ℕ → Set (Set X), (∀ n, (U n).Nonempty) →
    (∀ n V, V ∈ U n → IsOpen V) → (∀ n, A ⊆ ⋃₀ U n) →
    ∃ V : ℕ → Set X, (∀ n, V n ∈ U n) ∧ A ⊆ ⋃ n, V n

/-- Taking a smaller set preserves the selection property. -/
theorem Selects.mono (h : Selects S) (hs : T ⊆ S) : Selects T :=
  fun A ha ↦ h A (ha.trans hs)

/-- On a countable set there is one inning available per point. -/
theorem Selects.of_countable (hc : S.Countable) : Selects S := by
  intro A ha U hn _ hu
  rcases A.eq_empty_or_nonempty with rfl | he
  · choose V hv using hn
    exact ⟨V, hv, empty_subset _⟩
  obtain ⟨x, rfl⟩ := (hc.mono ha).exists_eq_range he
  choose V hv hx using fun n ↦ mem_sUnion.mp (hu n (mem_range_self n))
  exact ⟨V, hv, range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, hx n⟩⟩

/-- A separate infinite block of innings is available to each member of a countable family. -/
theorem Selects.iUnion {I : Type*} [Countable I] {B : I → Set X}
    (h : ∀ i, Selects (B i)) : Selects (⋃ i, B i) := by
  rcases isEmpty_or_nonempty I with hi | hi
  · exact Selects.of_countable (countable_iUnion fun i ↦ (hi.false i).elim)
  obtain ⟨e, he⟩ := exists_surjective_nat I
  intro A ha U hn ho hc
  choose V hv hx using fun k ↦ h (e k) (A ∩ B (e k)) inter_subset_right
    (fun n ↦ U (Nat.pair k n)) (fun _ ↦ hn _) (fun _ ↦ ho _)
    (fun _ ↦ inter_subset_left.trans (hc _))
  let W (m : ℕ) := V m.unpair.1 m.unpair.2
  refine ⟨W, fun m ↦ ?_, fun x hxa ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hv m.unpair.1 m.unpair.2
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha hxa)
  obtain ⟨k, rfl⟩ := he i
  obtain ⟨n, hxn⟩ := mem_iUnion.mp (hx k ⟨hxa, hi⟩)
  exact mem_iUnion.mpr ⟨Nat.pair k n, by simpa only [W, Nat.unpair_pair] using hxn⟩

/-- Pull back the covers along a continuous map and lift the resulting choices. -/
theorem Selects.image (h : Selects S) {g : X → Y} (hg : Continuous g) :
    Selects (g '' S) := by
  intro A ha U hn ho hc
  let W (n) := (fun V ↦ g ⁻¹' V) '' U n
  have hW (n) : S ∩ g ⁻¹' A ⊆ ⋃₀ W n := by
    rintro x ⟨-, hx⟩
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (hc n hx)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv, hy⟩
  obtain ⟨V, hv, hs⟩ := h _ inter_subset_left W (fun n ↦ (hn n).image _)
    (fun n ↦ forall_mem_image.mpr fun v hv ↦ (ho n v hv).preimage hg) hW
  choose F hf he using hv
  refine ⟨F, hf, fun y hy ↦ ?_⟩
  obtain ⟨x, hxs, rfl⟩ := ha hy
  obtain ⟨n, hxn⟩ := mem_iUnion.mp (hs ⟨hxs, hy⟩)
  rw [← he n] at hxn
  exact mem_iUnion.mpr ⟨n, hxn⟩

/-- Embedded subspaces inherit ordinary Rothberger selection. -/
theorem Selects.rothberger (h : Selects S) {e : Y → X} (he : IsEmbedding e)
    (hs : range e ⊆ S) : Wins .point .one .sequence Y := by
  apply Wins.of_selections
  intro U hu
  let W (n) := {V : Set X | IsOpen V ∧ e ⁻¹' V ∈ U n}
  have lift (n) (V) (hv : V ∈ U n) : ∃ B ∈ W n, e ⁻¹' B = V := by
    obtain ⟨B, hb, heq⟩ := he.isInducing.isOpen_iff.mp ((hu n).2.1 V hv)
    exact ⟨B, ⟨hb, heq.symm ▸ hv⟩, heq⟩
  have hn (n) : (W n).Nonempty := by
    obtain ⟨V, hv⟩ := (hu n).1
    obtain ⟨B, hb, -⟩ := lift n V hv
    exact ⟨B, hb⟩
  have hc (n) : range e ⊆ ⋃₀ W n := by
    rintro _ ⟨y, rfl⟩
    obtain ⟨V, hv, hy⟩ := (hu n).2.2.2 {y} ⟨_, rfl⟩
    obtain ⟨B, hb, rfl⟩ := lift n V hv
    exact mem_sUnion.mpr ⟨B, hb, hy rfl⟩
  obtain ⟨B, hb, hcov⟩ := h _ hs W hn (fun _ _ hv ↦ hv.1) hc
  refine ⟨fun n ↦ {e ⁻¹' B n}, fun n ↦ ⟨singleton_subset_iff.mpr (hb n).2, _, rfl⟩, ?_⟩
  rintro _ ⟨y, rfl⟩
  obtain ⟨n, hy⟩ := mem_iUnion.mp (hcov (mem_range_self y))
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hy⟩

end TopologyByExample.LuzinBoolean
