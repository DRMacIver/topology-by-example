/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedBands
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A necessary finite selection principle

An omitted marker records the inning of an open set. A three-color
rectangle forces finite bounds on the indices chosen within each inning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

private theorem escapes_marks (x : ℕ → X) {f : Set X → ℕ} (hm : ∀ u ∈ U, x (f u) ∉ u) :
    Escapes U f := by
  intro A hs ha n
  obtain ⟨u, hu, h⟩ := ha.2.2.2 _ ((finite_Iic n).image x)
  exact ⟨u, hu, lt_of_not_ge fun he ↦ hm _ (hs hu) (h (mem_image_of_mem x he))⟩

omit [TopologicalSpace X] in
private theorem point_outside (x : ℕ ↪ X) {F : Set X} (hf : F.Finite) :
    ∃ n, x n ∉ F := by
  by_contra! h
  exact infinite_univ ((hf.preimage_embedding x).subset fun i _ ↦ h i)

variable [T1Space X]

private theorem legal_marks (x : ℕ ↪ X) : Legal .omega (range fun i ↦ ({x i}ᶜ : Set X)) := by
  apply legal_of (forall_mem_range.mpr fun _ ↦ isClosed_singleton.isOpen_compl)
  · rintro ⟨i, hi⟩
    exact (show x i ∈ ({x i}ᶜ : Set X) from hi.symm.subset (mem_univ _)) rfl
  · intro F hF
    obtain ⟨i, hi⟩ := point_outside x hF
    refine ⟨_, mem_range_self i, ?_⟩
    rintro _ h rfl
    exact hi h

private def marked (x : ℕ ↪ X) (V : ℕ → ℕ → Set X) : Set (Set X) :=
  {u | ∃ i j, u = V i j ∩ {x i}ᶜ}

private theorem legal_marked (x : ℕ ↪ X) (V : ℕ → ℕ → Set X)
    (hv : ∀ i, Legal .omega (range (V i))) : Legal .omega (marked x V) := by
  apply legal_of
  · rintro _ ⟨i, j, rfl⟩
    exact ((hv i).2.1 _ (mem_range_self j)).inter isClosed_singleton.isOpen_compl
  · rintro ⟨i, j, he⟩
    exact (show x i ∈ V i j ∩ ({x i}ᶜ : Set X) from he ▸ mem_univ _).2 rfl
  · intro F hF
    obtain ⟨i, hi⟩ := point_outside x hF
    obtain ⟨u, ⟨j, rfl⟩, hu⟩ := (hv i).2.2.2 F hF
    refine ⟨_, ⟨i, j, rfl⟩, subset_inter hu ?_⟩
    rintro _ h rfl
    exact hi h

/-- On a T₁ space with countable ω-subcovers, the polarized relation
forces the ω-Menger property. -/
theorem Polarized.omega_menger (h : Polarized X) (hc : CountableSubcover .omega X) :
    Wins .omega .fin .sequence X := by
  classical
  apply omega_menger_of
  intro U hu
  have : Infinite X := by
    refine ⟨fun hfin ↦ ?_⟩
    obtain ⟨u, hm, hs⟩ := (hu 0).2.2.2 univ finite_univ
    exact (legal_iff.mp (hu 0)).1.not_univ (eq_univ_of_univ_subset hs ▸ hm)
  let x := Infinite.natEmbedding X
  choose W hw hW hL using fun n ↦ countable_sub hc (hu n)
  choose V hv using fun n ↦ (hW n).exists_eq_range (hL n).1
  have hl := legal_marked x V (fun i ↦ hv i ▸ hL i)
  have hr := legal_marks x
  choose! l r he using fun u (hu' : u ∈ marked x V) ↦
    show ∃ i j, u = V i j ∩ {x i}ᶜ from hu'
  choose! t ht using fun u (hu' : u ∈ range fun i ↦ ({x i}ᶜ : Set X)) ↦
    show ∃ i, {x i}ᶜ = u from hu'
  have ha : Escapes (marked x V) l := by
    apply escapes_marks x
    intro u hm'
    exact fun h' ↦ ((he u hm').subset h').2 rfl
  have hb : Escapes (range fun i ↦ ({x i}ᶜ : Set X)) t := by
    apply escapes_marks x
    intro u hm'
    exact fun h' ↦ ((ht u hm').symm.subset h') rfl
  obtain ⟨A, hs, hA, B, hs', hB, hC⟩ := avoid_bands h hl hr ha hb r
  choose v hV hT using hb B hs' hB
  refine ⟨fun i ↦ V i '' Iio (t (v i)), fun i ↦ ⟨?_, (finite_Iio _).image _⟩, fun F hF ↦ ?_⟩
  · exact (image_subset_range ..).trans ((hv i).symm.subset.trans (hw i))
  · obtain ⟨u, hm, hFu⟩ := hA.2.2.2 F hF
    have hr' := hC u hm _ (hV (l u)) (hT _).le
    exact ⟨_, mem_iUnion.mpr ⟨l u, mem_image_of_mem _ hr'⟩,
      hFu.trans ((he u (hs hm)).subset.trans inter_subset_left)⟩

end TopologyByExample.PolarizedCovers
