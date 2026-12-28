/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.PsiBranchMap
public import TopologyByExample.Spaces.PsiSelectingSet

/-!
# Strict Fréchet selection in compactified branch spaces

A point of the compactification belongs to the compact neighbourhood
of a branch according to a closed condition on its label. Diagonalise
sequences escaping each of these compact neighbourhoods using indexed
γ selection on the branch set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function OnePoint

namespace TopologyByExample.PsiPartitions.branches

open Ellentuck PsiSpace SelectionPrinciples

variable {X : Set Bits}

private abbrev block (x : X) : Set (branches X).Space :=
  basic ⟨_, mem_range_self x⟩ ∅

private theorem isOpen_miss (p : OnePoint (branches X).Space) :
    IsOpen {x : X | p ∉ OnePoint.some '' block x} := by
  cases p using OnePoint.rec with
  | infty =>
    exact (eq_univ_of_forall (s := {x : X | ∞ ∉ OnePoint.some '' block x})
      fun _ ↦ OnePoint.infty_notMem_image_coe).symm ▸ isOpen_univ
  | coe z =>
    have he (x : X) : OnePoint.some z ∈ OnePoint.some '' block x ↔ z ∈ block x := by
      refine ⟨?_, mem_image_of_mem _⟩
      rintro ⟨y, hy, h⟩
      exact OnePoint.coe_injective h ▸ hy
    rcases (branches X).cases_space z with ⟨n, rfl⟩ | ⟨y, rfl⟩
    · let k := (FullTree.repr n).2
      convert isOpen_codes (X := X) ({n}ᶜ) k using 1
      ext x
      simp only [mem_ofPred_eq, he, Data.pt, block, inl_mem_basic_iff, Finset.notMem_empty,
        not_false_eq_true, and_true, mem_compl_iff, mem_singleton_iff]
      change n ∉ range (prefixCode x.val) ↔ prefixCode x.val k ≠ n
      refine not_congr ⟨?_, fun h ↦ ⟨k, h⟩⟩
      rintro ⟨i, hi⟩
      have hk : k = i := by
        unfold k
        rw [← hi, FullTree.repr_length]
      rwa [hk]
    · convert (isClosed_singleton (x := y)).isOpen_compl using 1
      ext x
      rw [mem_ofPred_eq, he, mem_compl_iff, mem_singleton_iff]
      apply not_congr
      constructor
      · intro h
        exact ((branches X).injective (congrArg Subtype.val (inr_mem_basic_iff.mp h))).symm
      rintro rfl
      exact mem_basic _ _

private theorem escapes {a : ℕ → OnePoint (branches X).Space}
    (he : ∀ p : (branches X).Space, ∃ U ∈ 𝓝 p, ∀ᶠ n in atTop, a n ∉ OnePoint.some '' U) :
    Tendsto a atTop (𝓝 ∞) := by
  classical
  choose U hu ht using he
  refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.mpr fun K hk ↦ ?_
  obtain ⟨s, -, hs⟩ := hk.2.elim_nhds_subcover U fun x _ ↦ hu x
  filter_upwards [(eventually_all_finset s).mpr fun p _ ↦ ht p] with n hn
  cases h : a n using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe z =>
    refine Or.inl ⟨z, fun hz ↦ ?_, rfl⟩
    obtain ⟨p, hp, hmem⟩ := mem_iUnion₂.mp (hs hz)
    exact hn p hp ⟨z, hmem, h.symm⟩

private theorem diagonal {a : ℕ → ℕ → OnePoint (branches X).Space}
    (hx : IsEventualSelectionSet X) (ha : ∀ n, Tendsto (a n) atTop (𝓝 ∞)) :
    ∃ g : ℕ → ℕ, Tendsto (fun n ↦ a n (g n)) atTop (𝓝 ∞) := by
  classical
  have : T2Space (branches X).Space := (branches X).t2Space
  choose G ho hg using fun n m ↦ isOpen_induced_iff.mp (isOpen_miss (a n m))
  have hel (x : X) (n m : ℕ) : x.val ∈ G n m ↔ a n m ∉ OnePoint.some '' block x := by
    change x ∈ Subtype.val ⁻¹' G n m ↔ _
    rw [hg]
    rfl
  let E (n : ℕ) := (branches X).pt '' Iio n
  have hl (n : ℕ) : ∀ᶠ m in atTop, a n m ∉ OnePoint.some '' E n := by
    have he := ((finite_Iio n).image (branches X).pt).isCompact
    exact (ha n).eventually ((isOpen_compl_image_coe.mpr ⟨he.isClosed, he⟩).eventually_mem
      infty_notMem_image_coe)
  choose k hk using fun n ↦ eventually_atTop.mp (hl n)
  have he : ∀ x ∈ X, ∀ n, ∀ᶠ m in atTop, x ∈ G n (max (k n) m) := by
    intro x h n
    have hc : IsCompact (block (X := X) ⟨x, h⟩) := isCompact_basic _ _
    obtain ⟨j, hj⟩ := eventually_atTop.mp ((ha n).eventually
      ((isOpen_compl_image_coe.mpr ⟨hc.isClosed, hc⟩).eventually_mem infty_notMem_image_coe))
    exact (eventually_ge_atTop j).mono fun m hm ↦
      (hel ⟨x, h⟩ n _).mpr (hj _ (hm.trans (le_max_right _ _)))
  obtain ⟨g, hdiag⟩ := hx (fun n m ↦ G n (max (k n) m)) (fun n _ ↦ ho n _) he
  refine ⟨fun n ↦ max (k n) (g n), escapes fun p ↦ ?_⟩
  rcases (branches X).cases_space p with ⟨r, rfl⟩ | ⟨x, rfl⟩
  · refine ⟨_, (isOpen_singleton_nat r).mem_nhds (mem_singleton _), ?_⟩
    filter_upwards [eventually_gt_atTop r] with n hn
    exact fun h ↦ hk n _ (le_max_left _ _) (image_mono
      (singleton_subset_iff.mpr (mem_image_of_mem (branches X).pt hn)) h)
  · refine ⟨block x, (PsiSpace.isOpen_basic _ _).mem_nhds (PsiSpace.mem_basic _ _), ?_⟩
    exact (hdiag x x.property).mono fun n hn ↦ (hel x n _).mp hn

/-- Indexed γ selection on the branch set gives strict Fréchet selection in
the one-point compactification. -/
theorem compact_strict (h : IsEventualSelectionSet X) :
    StrictlyFrechetUrysohn (OnePoint (branches X).Space) := by
  intro A p hp
  induction p using OnePoint.rec with
  | coe x =>
    exact StrictlyFrechetUrysohn.of_firstCountable.at_open_image
      continuous_coe isOpenMap_coe A x hp
  | infty =>
    choose a ha ht using fun n ↦
      compact_strong X (fun _ ↦ A n) ∞ antitone_const (fun _ ↦ hp n)
    obtain ⟨g, hg⟩ := diagonal h ht
    exact ⟨_, fun n ↦ ha n (g n), hg⟩

/-- The compactification for the chosen uncountable set of branches. -/
theorem selectingSet_strict :
    StrictlyFrechetUrysohn (OnePoint (branches selectingSet).Space) :=
  compact_strict selectingSet_selection

end TopologyByExample.PsiPartitions.branches
