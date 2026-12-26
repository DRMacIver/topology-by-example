/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LastPositions.Steps
public import TopologyByExample.Theorems.TinyBundle014

/-!
# Open and clopen gamma covers from last positions

Clopen sets in a subspace containing the core can be lifted to closed
ambient sets containing each of their core points in the interior.
In contrast, the complements of the last-position labels give open
gamma covers obstructing every diagonal selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.LastPositions

open SelectionPrinciples ScaleSets

private theorem dense_core : Dense D := by
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  obtain ⟨_, ⟨z, n, rfl⟩, hz, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx hu
  exact ⟨truncate x n, hsub (fun k hk ↦ (truncate_apply_of_lt x hk).trans (hz k hk)),
    truncate_mem_finiteSupport x n⟩

variable {X : Set C}

private theorem lift_clopen (hx : D ⊆ X) {U : Set X} (hu : IsClopen U) :
    ∃ F : {A : Set C // Admissible A}, ∀ x : X, x.val ∈ F.val ↔ x ∈ U := by
  obtain ⟨V, hv, hvu⟩ := isOpen_induced_iff.mp hu.isOpen
  obtain ⟨F, hf, hfu⟩ := isClosed_induced_iff.mp hu.isClosed
  have hvf : V ⊆ F := by
    intro x hxv
    by_contra hxf
    obtain ⟨y, ⟨hyv, hyf⟩, hyd⟩ := dense_core.inter_open_nonempty _
      (hv.inter hf.isOpen_compl) ⟨x, hxv, hxf⟩
    have he := Set.ext_iff.mp (hvu.trans hfu.symm) (⟨y, hx hyd⟩ : X)
    exact hyf (he.mp hyv)
  refine ⟨⟨F, hf, ?_⟩, fun x ↦ Set.ext_iff.mp hfu x⟩
  intro x hd hxf
  have he := Set.ext_iff.mp (hfu.trans hvu.symm) (⟨x, hx hd⟩ : X)
  exact mem_of_superset (hv.mem_nhds (he.mp hxf)) hvf

/-- Matrices of admissible closed sets suffice for all clopen γ-covers. -/
public theorem clopen_selection (hx : D ⊆ X)
    (h : ∀ M : Matrix, (∀ n x, x ∈ X → ∀ᶠ m in atTop, x ∈ (M n m).val) →
      ∃ k, ∀ x ∈ X, ∀ᶠ n in atTop, x ∈ selected M k n) :
    SOne {𝒰 ∈ gammaCovers X | ∀ U ∈ 𝒰, IsClopen U} (gammaCovers X) := by
  intro A hA
  choose U hm hi using fun n ↦ (hA n).1.2.exists_injective_sequence
  choose M hM using fun n m ↦ lift_clopen hx ((hA n).2 _ (hm n m))
  have ht (n) (x) (hx : x ∈ X) : ∀ᶠ m in atTop, x ∈ (M n m).val := by
    let y : X := ⟨x, hx⟩
    exact ((hA n).1.2.eventually_mem_of_injective (hm n) (hi n) y).mono
      fun m hy ↦ (hM n m y).mpr hy
  obtain ⟨k, hk⟩ := h M ht
  let V n := U n (k n)
  have hp (n) : V n ≠ univ := fun he ↦ (hA n).1.1.not_univ (he ▸ hm n (k n))
  have hv (x : X) : ∀ᶠ n in atTop, x ∈ V n :=
    (hk x.val x.property).mono fun n hn ↦ (hM n (k n) x).mp hn
  have hg := isGammaCover_range_of_eventually V hp hv
  refine ⟨V, fun n ↦ hm n (k n), ⟨hg.toIsCover, ?_⟩, hg⟩
  rintro _ ⟨n, rfl⟩
  exact ((hA n).2 _ (hm n (k n))).isOpen

private def avoid (X : Set C) (q : ℕ) := {x : X | x.val ∉ label q}

private theorem distinguish (hx : D ⊆ X) (q : ℕ) :
    ∃ x : X, ∀ p, x ∈ avoid X p ↔ p ≠ q := by
  let x : C := fun p ↦ decide (p = q)
  have hd : x ∈ D := by
    change (ScaleSets.support x).Finite
    exact (finite_singleton q).subset (fun _ h ↦ of_decide_eq_true h)
  refine ⟨⟨x, hx hd⟩, fun p ↦ ?_⟩
  change x ∉ label p ↔ p ≠ q
  constructor
  · rintro h rfl
    exact h ⟨by simp [x], fun k hk _ ↦ by simp [x, hk.ne']⟩
  exact fun h he ↦ h (of_decide_eq_true he.1)

private theorem row_cover (hx : D ⊆ X) (j : ℕ) :
    range (fun k ↦ avoid X (Nat.pair j k)) ∈ gammaCovers X := by
  have hp (k) : avoid X (Nat.pair j k) ≠ univ := by
    intro he
    obtain ⟨x, hy⟩ := distinguish hx (Nat.pair j k)
    exact (hy _).mp (he.symm ▸ mem_univ x) rfl
  have ht (x : X) : ∀ᶠ k in atTop, x ∈ avoid X (Nat.pair j k) := by
    by_cases h : ∃ k, x.val ∈ label (Nat.pair j k)
    · obtain ⟨i, hi⟩ := h
      filter_upwards [eventually_gt_atTop i] with k hk hmem
      have he := unique_label hi hmem (by simp [row])
      exact hk.ne (Nat.pair_eq_pair.mp he).2
    exact Eventually.of_forall fun k hk ↦ h ⟨k, hk⟩
  have hg := isGammaCover_range_of_eventually (fun k ↦ avoid X (Nat.pair j k)) hp ht
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro _ ⟨k, rfl⟩
  exact (closed_label (Nat.pair j k)).isOpen_compl.preimage continuous_subtypeVal

/-- The label complements witness failure of the open γ-selection principle. -/
public theorem not_open_selection (hx : D ⊆ X)
    (h : ∀ g : ℕ → ℕ, ∃ x ∈ X, ∀ n, ∃ j ≥ n, x ∈ label (Nat.pair j (g j))) :
    ¬SOne (gammaCovers X) (gammaCovers X) := by
  intro hs
  obtain ⟨U, hu, hg⟩ := hs _ (row_cover hx)
  choose g he using hu
  change ∀ n, avoid X (Nat.pair n (g n)) = U n at he
  have hi : Function.Injective U := by
    intro i j hij
    have hp : Nat.pair i (g i) = Nat.pair j (g j) := by
      obtain ⟨x, hx'⟩ := distinguish hx (Nat.pair j (g j))
      by_contra hne
      have hh := (hx' _).mpr hne
      rw [he, hij, ← he] at hh
      exact (hx' _).mp hh rfl
    exact (Nat.pair_eq_pair.mp hp).1
  obtain ⟨x, hxx, hxg⟩ := h g
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hg.2.eventually_mem_of_injective (fun i ↦ mem_range_self i) hi ⟨x, hxx⟩)
  obtain ⟨j, hj, hq⟩ := hxg N
  have hh := hN j hj
  rw [← he] at hh
  exact hh hq

end TopologyByExample.LastPositions
