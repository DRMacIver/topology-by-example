/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.Heavy

/-!
# Substitutions represented by variable maps

Choosing distinct representatives for a list that includes all the heavy
variables gives a substitution of monomials both separating and tight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology

variable {α : Type*} {D : Filter α} {F : α → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  {u v : α → ℕ → ℕ}

/-- The monomial substitution induced by a field of variable maps. -/
def imageVar (v : α → ℕ → ℕ) (x : α) (s : Finset ℕ) := s.image (v x)

/-- Different positions are distinct in the limit. -/
def Distinct (D : Filter α) (v : α → ℕ → ℕ) :=
  ∀ i j, i ≠ j → ∀ᶠ x in D, v x i ≠ v x j

/-- Every selected position is represented. -/
def Covers (D : Filter α) (v w : α → ℕ → ℕ) :=
  ∀ j, ∃ i, ∀ᶠ x in D, v x i = w x j

theorem Distinct.finite (h : Distinct D v) (s : Finset ℕ) :
    ∀ᶠ x in D, Set.InjOn (v x) s := by
  have hh : ∀ᶠ x in D, ∀ i ∈ s, ∀ j ∈ s, v x i = v x j → i = j := by
    refine s.finite_toSet.eventually_all.mpr fun i _ ↦ s.finite_toSet.eventually_all.mpr
      fun j _ ↦ ?_
    by_cases he : i = j
    · exact .of_forall fun _ _ ↦ he
    exact (h i j he).mono fun _ hn he ↦ (hn he).elim
  exact hh.mono fun _ hx _ hi _ hj ↦ hx _ hi _ hj

theorem Distinct.separates (h : Distinct D v) : Separates D (imageVar v) := by
  refine ⟨fun m ↦ (h.finite m).mono fun x hx ↦ Finset.card_image_of_injOn hx,
    fun m n hne ↦ (h.finite (m ∪ n)).mono fun x hx he ↦ hne ?_⟩
  apply Finset.Subset.antisymm
  · intro i hi
    obtain ⟨j, hj, hj'⟩ := Finset.mem_image.mp
      (show v x i ∈ imageVar v x n by rw [← he]; exact Finset.mem_image_of_mem _ hi)
    rw [← hx (Finset.mem_union_right _ hj) (Finset.mem_union_left _ hi) hj']
    exact hj
  intro i hi
  obtain ⟨j, hj, hj'⟩ := Finset.mem_image.mp
    (show v x i ∈ imageVar v x m by rw [he]; exact Finset.mem_image_of_mem _ hi)
  rw [← hx (Finset.mem_union_left _ hj) (Finset.mem_union_right _ hi) hj']
  exact hj

theorem Distinct.agrees {z z' : ℕ → Bool} (h : Distinct D v)
    (hz : ∀ i, ∀ᶠ x in D, z (v x i) = z' i) (g : Series ℕ) :
    Agrees D (imageVar v) g z z' := by
  intro m _
  filter_upwards [h.finite m, m.finite_toSet.eventually_all.mpr fun i _ ↦ hz i] with x hx he
  rw [char, char, imageVar, Finset.prod_image hx]
  exact Finset.prod_congr rfl fun i hi ↦ congrArg sign (he i hi)

/-- Every significant input variable belongs to a bounded finite
collection of representative positions. -/
theorem Covers.tight (h : Covers D v fun x ↦ selectVar (u x) (F x))
    {n : ℕ} (hw : ∀ᶠ x in D, Weight (F x n) d C) :
    Tight D (imageVar v) fun x ↦ F x n := by
  intro ε he
  obtain ⟨s, hs⟩ := selectVar_finite hw u ε he
  choose j hj using h
  refine ⟨(s.image j).powerset, ?_⟩
  filter_upwards [hs, s.finite_toSet.eventually_all.mpr fun i _ ↦ hj i] with x hx he'
  intro m hm
  let t := (s.image j).filter fun k ↦ v x k ∈ m
  refine ⟨t, Finset.mem_powerset.mpr (Finset.filter_subset ..), ?_⟩
  ext i
  constructor
  · intro hi
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hi
    exact (Finset.mem_filter.mp hk).2
  intro hi
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp (hx _ hm hi)
  exact Finset.mem_image.mpr ⟨_, Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ ha,
    by rw [he' _ ha]; exact hi⟩, he' _ ha⟩

end Walsh

end TopologyByExample.Forcing.CaptureSmall
