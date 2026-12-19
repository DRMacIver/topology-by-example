/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Tactic.TypeStar

/-!
# Density of spaces of countable spread

In an R₁ space of countable spread, each point has countably many open
neighbourhoods whose intersection lies in the closure of a countable set.
Closing off under these countable sets and witnesses to failures of covering
gives a dense set of size at most the continuum. The same bound holds on
a countable union of zero-dimensional subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.SpreadDensity

open Cardinals CardinalFunctions.CountableSpread

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

private theorem neighbourhoods [R1Space X] (x : X) :
    ∃ (C : Set X) (U : ℕ → Set X), C.Countable ∧ (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
      ∀ p ∉ closure C, ∃ n, p ∉ U n := by
  choose! V W hv hw hyv hxw hd using fun (y : X) (hy : ¬ Inseparable y x) ↦ r1_separation hy
  obtain ⟨C, hs, hc, hcov⟩ := exists_countable_cover CountableSpread.out
    {y | ¬ Inseparable y x} V fun y hy ↦ ⟨hv y hy, hyv y hy⟩
  obtain ⟨U, hu⟩ := ((hc.image W).insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨insert x C, U, hc.insert x, fun n ↦ ?_, fun p hp ↦ ?_⟩
  · have hm : U n ∈ insert univ (W '' C) := hu ▸ mem_range_self n
    rcases hm with h | ⟨y, hy, he⟩
    · rw [h]
      exact ⟨isOpen_univ, mem_univ x⟩
    rw [← he]
    exact ⟨hw y (hs hy), hxw y (hs hy)⟩
  have hne : ¬ Inseparable p x := fun h ↦ hp
    (closure_mono (singleton_subset_iff.mpr (mem_insert x C)) h.symm.specializes.mem_closure)
  have hm := (hcov hne).resolve_left fun h ↦ hp (closure_mono (subset_insert _ _) h)
  obtain ⟨y, hy, hpy⟩ := mem_iUnion₂.mp hm
  have hr : W y ∈ range U := hu ▸ mem_insert_of_mem univ (mem_image_of_mem W hy)
  obtain ⟨n, hn⟩ := hr
  exact ⟨n, hn.symm ▸ disjoint_left.mp (hd y (hs hy)) hpy⟩

/-- An R₁ space of countable spread has a dense subset of size at most the continuum. -/
theorem r1 [R1Space X] : density X ≤ 𝔠 := by
  classical
  apply (density_le_iff aleph0_le_continuum).mpr
  rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
  · exact ⟨∅, fun x ↦ isEmptyElim x, by simp⟩
  choose C U hc hu homit using neighbourhoods (X := X)
  let B (s : ℕ → X) (i : ℕ → ℕ) := closure (range s) ∪ ⋃ n, U (s n) (i n)
  let pick (s : ℕ → X) (i : ℕ → ℕ) :=
    if h : (B s i)ᶜ.Nonempty then h.choose else x₀
  let F (s : ℕ → X) := C (s 0) ∪ range (pick s)
  have hF (s : ℕ → X) : #(F s) ≤ 𝔠 := by
    have hr : #(range (pick s)) ≤ 𝔠 := by
      simpa [aleph0_power_aleph0] using mk_range_le_lift (f := pick s)
    exact (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr (hc _)).trans aleph0_le_continuum) hr)
  obtain ⟨H, h₀, hsize, hclosed⟩ :=
    exists_closed_under aleph0_le_continuum continuum_power_aleph0 F hF x₀
  refine ⟨H, fun p ↦ ?_, hsize⟩
  by_contra hp
  have hCH (x : X) (hx : x ∈ H) : C x ⊆ H :=
    subset_union_left.trans (hclosed (fun _ ↦ x) fun _ ↦ hx)
  choose! i hi using fun x (hx : x ∈ H) ↦ homit x p fun h ↦ hp (closure_mono (hCH x hx) h)
  obtain ⟨D, hD, hd, hcov⟩ := exists_countable_cover CountableSpread.out H
    (fun x ↦ U x (i x)) fun x _ ↦ hu x (i x)
  obtain ⟨s, hs⟩ := (hd.insert x₀).exists_eq_range (insert_nonempty _ _)
  have hsH : range s ⊆ H := hs ▸ insert_subset h₀ hD
  have hmiss : (B s (i ∘ s))ᶜ.Nonempty := by
    refine ⟨p, ?_⟩
    rintro (h | h)
    · exact hp (closure_mono hsH h)
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact hi _ (hsH (mem_range_self n)) hn
  have hsub : H ⊆ B s (i ∘ s) := by
    intro x hx
    rcases hcov hx with h | h
    · exact Or.inl (closure_mono (hs ▸ subset_insert x₀ D) h)
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    have hy' : y ∈ range s := hs ▸ mem_insert_of_mem x₀ hy
    obtain ⟨n, rfl⟩ := hy'
    exact Or.inr (mem_iUnion.mpr ⟨n, hxy⟩)
  have hm : pick s (i ∘ s) ∈ B s (i ∘ s) :=
    hsub (hclosed s (fun n ↦ hsH (mem_range_self n)) (Or.inr (mem_range_self _)))
  rw [show pick s (i ∘ s) = hmiss.choose from dite_eq_left hmiss] at hm
  exact hmiss.choose_spec hm

/-- Every countable-dimensional space of countable spread has density at most
the continuum, with no separation assumption. -/
theorem dimensional [CountableDimensionalSpace X] : density X ≤ 𝔠 := by
  obtain ⟨A, hA, hz⟩ := CountableDimensionalSpace.out (X := X)
  have hex (n : ℕ) : ∃ D : Set (A n), Dense D ∧ #D ≤ 𝔠 := by
    have := hz n
    have : CountableSpread (A n) := countableSpread_of_embedding IsEmbedding.subtypeVal
    exact (density_le_iff aleph0_le_continuum).mp r1
  choose D hd hc using hex
  let E (n : ℕ) := Subtype.val '' D n
  refine (density_le_iff aleph0_le_continuum).mpr ⟨⋃ n, E n, ?_, ?_⟩
  · intro x
    obtain ⟨n, hx⟩ := iUnion_eq_univ_iff.mp hA x
    exact closure_mono (subset_iUnion E n)
      (image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hx⟩, hd n _, rfl⟩)
  have h := mk_iUnion_le_lift E
  simp only [lift_uzero, mk_nat, lift_aleph0] at h
  exact h.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum
    (ciSup_le' fun n ↦ mk_image_le.trans (hc n)))

end TopologyByExample.SpreadDensity
