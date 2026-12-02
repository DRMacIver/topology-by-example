/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaImplications
public import TopologyByExample.Theorems.OmegaEnumeration

/-!
# Omega-cover selections below the dominating number

Finite subsets of a space smaller than the dominating number still form a
family of that size. Coding finite subsets rather than individual points gives
omega-cover selections. Increasing finite-union covers also prove the
finite-gamma-to-omega implication into finite-union open-to-omega selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Taking finite subsets preserves the bound by an uncountable cardinal. -/
theorem mk_finset_lt_of_aleph0_lt {κ : Cardinal} (hκ : ℵ₀ < κ) (hX : #X < κ) :
    #(Finset X) < κ := by
  classical
  have hle : #(Finset X) ≤ #(List X) := mk_le_of_surjective List.toFinset_surjective
  exact (hle.trans (mk_list_le_max X)).trans_lt (max_lt hκ hX)

omit [TopologicalSpace X] in
/-- Finite initial unions increase with the cutoff. -/
theorem sUnion_initialSelection_mono (U : ℕ → Set X) :
    Monotone (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X))) := by
  classical
  intro a b hab x hx
  obtain ⟨V, hV, hxV⟩ := hx
  obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hV
  exact mem_sUnion_initialSelection ((Nat.le_of_lt_succ (Finset.mem_range.mp hj)).trans hab) hxV

/-- Finite gamma-to-omega selection yields finite-union open-to-omega selection. -/
theorem uFinite_open_omega_of_sFinite_gamma_omega [LindelofSpace X]
    (h : SFinite (gammaCovers X) (omegaCovers X)) :
    UFinite (openCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (↑(initialSelection (U n) k) : Set (Set X))
  have hV (n : ℕ) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (h𝒰 n) (hn n) (hU n) (hc n)
  obtain ⟨G, hG, hω⟩ := h (fun n ↦ range (V n)) hV
  choose k hk using fun n ↦
    exists_bound_finite_subfamily (sUnion_initialSelection_mono (U n)) (G n) (hG n)
  let F (n : ℕ) := initialSelection (U n) (k n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  have hfinite (A : Finset X) : ∃ n, (↑A : Set X) ⊆ V n (k n) := by
    obtain ⟨W, hW, hAW⟩ := hω.2.finite_subset A
    obtain ⟨n, hn⟩ := mem_iUnion.mp hW
    exact ⟨n, fun x hx ↦ hk n ⟨W, hn, hAW hx⟩⟩
  have hout : IsCover (range (fun n ↦ V n (k n))) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, hx⟩ := hfinite {x}
      exact ⟨_, mem_range_self n, hx (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, he⟩
      exact hn n (F n) (hF n) he
  refine ⟨F, hF, ⟨⟨hout, ?_⟩, ⟨hout, ?_⟩⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (h𝒰 n) (hF n)
  · intro A
    obtain ⟨n, hn⟩ := hfinite A
    exact ⟨_, mem_range_self n, hn⟩

/-- Finite-union open-to-omega selection implies Menger selection. -/
theorem menger_of_uFinite_open_omega
    (h : UFinite (openCovers X) (omegaCovers X)) : Menger X :=
  menger_of_uFinite_open_open (h.mono subset_rfl omegaCovers_subset_openCovers)

/-- On Lindelöf spaces, finite gamma-to-omega selection implies Menger selection. -/
theorem menger_of_sFinite_gamma_omega [LindelofSpace X]
    (h : SFinite (gammaCovers X) (omegaCovers X)) : Menger X :=
  menger_of_uFinite_open_omega (uFinite_open_omega_of_sFinite_gamma_omega h)

/-- On Lindelöf spaces, finite omega-to-omega selection implies Menger selection. -/
theorem menger_of_sFinite_omega_omega [LindelofSpace X]
    (h : SFinite (omegaCovers X) (omegaCovers X)) : Menger X :=
  menger_of_sFinite_gamma_omega (h.mono gammaCovers_subset_omegaCovers subset_rfl)

/-- Below d, single selections from gamma covers can form an omega cover. -/
theorem sOne_gamma_omega_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) :
    SOne (gammaCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (A : Finset X) (n : ℕ) : ∃ k, ∀ m ≥ k, (↑A : Set X) ⊆ U n m := by
    apply eventually_atTop.mp
    exact A.eventually_all.mpr fun x _ ↦
      (h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x
  choose f hf using he
  have hcard : #(Finset X) < dominatingNumber := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hX
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hcard :
    #(range f) < dominatingNumber)
  have hfinite (A : Finset X) : ∃ n, (↑A : Set X) ⊆ U n (g n) := by
    have hex : ∃ n, f A n ≤ g n := by
      by_contra! h
      exact hg (f A) (mem_range_self A) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨n, hf A n (g n) hn⟩
  have hout : IsCover (range fun n ↦ U n (g n)) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, hn⟩ := hfinite {x}
      exact ⟨_, mem_range_self n, hn (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, hn⟩
      exact (h𝒰 n).1.not_univ (hn ▸ hU n (g n))
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨hout, ?_⟩, ⟨hout, ?_⟩⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n (g n))
  · intro A
    obtain ⟨n, hn⟩ := hfinite A
    exact ⟨_, mem_range_self n, hn⟩

/-- Below d, second-countable spaces admit finite omega-to-omega selections. -/
theorem sFinite_omega_omega_of_cardinal_lt_dominatingNumber [SecondCountableTopology X]
    (hX : #X < dominatingNumber) : SFinite (omegaCovers X) (omegaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hc using fun n ↦ exists_omegaCover_enumeration (h𝒰 n).1 (h𝒰 n).2
  choose f hf using fun (A : Finset X) n ↦ hc n A
  have hcard : #(Finset X) < dominatingNumber := mk_finset_lt_of_aleph0_lt
    (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hX
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hcard :
    #(range f) < dominatingNumber)
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  have hfinite (A : Finset X) : ∃ n, ∃ W ∈ F n, (↑A : Set X) ⊆ W := by
    have hex : ∃ n, f A n ≤ g n := by
      by_contra! h
      exact hg (f A) (mem_range_self A) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    refine ⟨n, U n (f A n), ?_, hf A n⟩
    exact Finset.mem_image.mpr ⟨f A n,
      Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩
  let : Nonempty X := (h𝒰 0).1.toIsCover.nonempty_type
  have hout := isOpenCover_iUnion_selections (fun n ↦ (h𝒰 n).1) F hF (fun x ↦ by
    obtain ⟨n, W, hW, hx⟩ := hfinite {x}
    exact ⟨n, W, hW, hx (Finset.mem_singleton_self x)⟩)
  refine ⟨F, hF, hout, hout.toIsCover, ?_⟩
  intro A
  obtain ⟨n, W, hW, hAW⟩ := hfinite A
  exact ⟨W, mem_iUnion.mpr ⟨n, hW⟩, hAW⟩

end TopologyByExample.SelectionPrinciples
