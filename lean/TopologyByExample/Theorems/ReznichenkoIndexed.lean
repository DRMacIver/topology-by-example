/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.ReznichenkoBasic
public import TopologyByExample.Theorems.CpTightness

/-!
# Grouping indexed covers and thinning point-finite blocks

An indexed cover allows repeated sets. Choose one representative for each
selected member, preserving disjointness of blocks. A finite-to-one projection
of the labels still gives disjoint blocks after passing to a subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A groupable subcover can be chosen on the original labels. -/
theorem SelectionPrinciples.groupable_indexed {ι : Type*} {P : Set X → Prop}
    (h : ∀ U ∈ omegaCovers X, (∀ V ∈ U, P V) → ∃ W ⊆ U, OmegaGroupable W)
    (u : ι → Set X) (ho : ∀ i, IsOpen (u i)) (hu : ∀ i, P (u i))
    (hp : ∀ i, u i ≠ univ) (hc : ∀ F : Finset X, ∃ i, (F : Set X) ⊆ u i) :
    ∃ B : ℕ → Set ι, (∀ n, (B n).Finite) ∧ Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      ∀ F : Finset X, ∀ᶠ n in atTop, ∃ i ∈ B n, (F : Set X) ⊆ u i := by
  have hw : range u ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr ho) ?_ fun F ↦ ?_
    · rintro ⟨i, hi⟩
      exact hp i hi
    obtain ⟨i, hi⟩ := hc F
    exact ⟨_, mem_range_self i, hi⟩
  obtain ⟨V, hv, -, B, hf, hd, he, hs⟩ := h _ hw (forall_mem_range.mpr hu)
  choose t ht using fun U : V ↦ hv U.property
  let C (n : ℕ) : Set V := Subtype.val ⁻¹' B n
  refine ⟨fun n ↦ t '' C n, fun n ↦ ((hf n).1.preimage Subtype.val_injective.injOn).image _,
    fun i j hij ↦ Set.disjoint_left.mpr ?_, fun F ↦ (hs F).mono ?_⟩
  · rintro _ ⟨v, hvi, rfl⟩ ⟨w, hwj, hw⟩
    have eq : w.val = v.val := (ht w).symm.trans ((congrArg u hw).trans (ht v))
    exact Set.disjoint_left.mp (hd hij) hvi (eq ▸ (show w.val ∈ B j from hwj))
  rintro n ⟨U, hu, hF⟩
  have hm : U ∈ V := he ▸ mem_iUnion.mpr ⟨n, hu⟩
  exact ⟨_, mem_image_of_mem t (show (⟨U, hm⟩ : V) ∈ C n from hu), (ht ⟨U, hm⟩).symm ▸ hF⟩

/-- Point-finite blocks that eventually meet every neighbourhood can be
thinned to pairwise disjoint blocks. -/
theorem ReznichenkoSpace.of_pointFinite (h : ∀ (A : Set X) (x : X),
    x ∈ closure A → x ∉ A → ∃ B : ℕ → Set X, (∀ n, (B n).Finite ∧ B n ⊆ A) ∧
      (∀ y, ∀ᶠ n in atTop, y ∉ B n) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∀ᶠ n in atTop, (B n ∩ U).Nonempty) :
    ReznichenkoSpace X := by
  apply iff_sets.mpr
  intro A x hc hx
  obtain ⟨B, hb, hp, he⟩ := h A x hc hx
  have hd (i : ℕ) : ∀ᶠ j in atTop, Disjoint (B i) (B j) :=
    ((eventually_all_finite (hb i).1).mpr fun y _ ↦ hp y).mono fun _ hj ↦
      Set.disjoint_left.mpr fun y hy ↦ hj y hy
  choose t ht using fun n : ℕ ↦ eventually_atTop.mp ((eventually_gt_atTop n).and
    ((eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ hd i))
  let u : ℕ → ℕ := Nat.rec 0 fun _ k ↦ t k
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ (ht (u n) _ le_rfl).1
  have hdis {i j : ℕ} (hij : i < j) : Disjoint (B (u i)) (B (u j)) :=
    (ht (u i) _ (hm.monotone hij : u (i + 1) ≤ u j)).2 _ (mem_Iic.mpr le_rfl)
  refine ⟨B ∘ u, fun n ↦ hb _, fun i j hij ↦ ?_, fun U ho hxu ↦
    hm.tendsto_atTop.eventually (he U ho hxu)⟩
  exact (lt_or_gt_of_ne hij).elim (fun h ↦ hdis h) fun h ↦ (hdis h).symm

end TopologyByExample
