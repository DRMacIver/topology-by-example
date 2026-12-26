/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.TypeStar

/-!
# Simultaneously generic tuples in a countable sum of compacta

Assign countably many sample points to each copy of a compact Hausdorff
space of countable π-weight. Baire's theorem allows every tuple of
distinct indices to meet all the prescribed dense open conditions, while
each nonempty open set contains samples at infinitely many indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames.Hausdorff

variable {I J Z : Type*} [TopologicalSpace Z]

/-- Restrict a tuple to the selected coordinates and attach fixed integers. -/
abbrev coords (e : I → J) (k : I → ℕ) (a : J → Z) (i : I) : ℕ × Z :=
  (k i, a (e i))

/-- Selecting coordinates and attaching integer labels is continuous. -/
theorem continuous_coords (e : I → J) (k : I → ℕ) :
    Continuous (coords (Z := Z) e k) :=
  continuous_pi fun i ↦ continuous_const.prodMk (continuous_apply (e i))

/-- Selecting distinct coordinates and attaching finitely many integer labels is open. -/
theorem isOpenMap_coords [Finite I] {e : I → J} (he : Function.Injective e) (k : I → ℕ) :
    IsOpenMap (coords (Z := Z) e k) := by
  classical
  intro U hu
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨a, ha, rfl⟩
  let lift (v : I → ℕ × Z) (j : J) := if h : ∃ i, e i = j then (v h.choose).2 else a j
  have hl : Continuous lift := by
    refine continuous_pi fun j ↦ ?_
    by_cases h : ∃ i, e i = j
    · simp only [lift, dite_eq_left h]
      exact (continuous_apply _).snd
    · simp only [lift, dite_eq_right h]
      exact continuous_const
  have hself : lift (coords e k a) = a := by
    funext j
    by_cases h : ∃ i, e i = j
    · simp only [lift, dite_eq_left h, h.choose_spec]
    · simp only [lift, dite_eq_right h]
  let S := ⋂ i, (fun v : I → ℕ × Z ↦ (v i).1) ⁻¹' {k i}
  have hs : IsOpen S := isOpen_iInter_of_finite fun i ↦
    (isOpen_discrete _).preimage (continuous_apply i).fst
  refine ⟨S ∩ lift ⁻¹' U, ?_, hs.inter (hu.preimage hl),
    mem_iInter.mpr (fun i ↦ rfl), by rw [mem_preimage, hself]; exact ha⟩
  rintro v ⟨hm, hv⟩
  refine ⟨lift v, hv, funext fun i ↦ Prod.ext (Eq.symm (mem_iInter.mp hm i)) ?_⟩
  have h : ∃ j, e j = e i := ⟨i, rfl⟩
  simp only [lift, dite_eq_left h, he h.choose_spec]

private theorem dense_samples (k : ℕ) (S : Finset (ℕ × ℕ)) {B : Set Z} (hb : IsOpen B)
    (hne : B.Nonempty) :
    ∀ᶠ a : ℕ × ℕ → Z in residual _, ∃ j, (k, j) ∉ S ∧ a (k, j) ∈ B := by
  classical
  apply residual_of_dense_open
  · refine isOpen_iff_forall_mem_open.mpr ?_
    rintro a ⟨j, hj, ha⟩
    exact ⟨_, fun b h ↦ ⟨j, hj, h⟩, hb.preimage (continuous_apply (k, j)), ha⟩
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨a, ha⟩
  obtain ⟨T, O, ho, hs⟩ := isOpen_pi_iff.mp hu _ ha
  obtain ⟨j, hj⟩ := (Set.finite_range (fun i : ↥(T ∪ S : Finset (ℕ × ℕ)) ↦ i.val.2)).exists_notMem
  have hj' : (k, j) ∉ T ∪ S := fun h ↦ hj ⟨⟨_, h⟩, rfl⟩
  obtain ⟨z, hz⟩ := hne
  let b := Function.update a (k, j) z
  refine ⟨b, hs ?_, j, fun h ↦ hj' (Finset.mem_union_right _ h), ?_⟩
  · intro i hi
    have hne : i ≠ (k, j) := by
      rintro rfl
      exact hj' (Finset.mem_union_left _ hi)
    rw [show b i = a i from Function.update_of_ne hne _ _]
    exact (ho i hi).2
  rw [show b (k, j) = z from Function.update_self _ _ _]
  exact hz

/-- Samples can be chosen densely after any finite deletion and so that
every tuple of distinct indices satisfies countably many dense open conditions. -/
theorem generic_samples [T2Space Z] [CompactSpace Z] [Nonempty Z] [hp : CountablePiWeight Z]
    (R : (n : ℕ) → ℕ → Set (Fin n → ℕ × Z)) (ho : ∀ n m, IsOpen (R n m))
    (hd : ∀ n m, Dense (R n m)) :
    ∃ p : ℕ × ℕ → ℕ × Z,
      (∀ S : Set (ℕ × ℕ), S.Finite → ∀ V : Set (ℕ × Z), IsOpen V → V.Nonempty →
        ∃ j ∉ S, p j ∈ V) ∧
      ∀ n (e : Fin n → ℕ × ℕ), Function.Injective e → ∀ m, p ∘ e ∈ R n m := by
  classical
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := hp.out
  let Y := ℕ × ℕ → Z
  have h₁ : ∀ᶠ a : Y in residual Y, ∀ k, ∀ S : Finset (ℕ × ℕ), ∀ b ∈ B,
      ∃ j, (k, j) ∉ S ∧ a (k, j) ∈ b :=
    eventually_countable_forall.mpr fun k ↦ eventually_countable_forall.mpr fun S ↦
      (eventually_countable_ball hc).mpr fun b h ↦ dense_samples k S (hb b h).1 (hb b h).2
  have h₂ : ∀ᶠ a : Y in residual Y, ∀ n (e : Fin n → ℕ × ℕ), Function.Injective e →
      ∀ m, coords e (Prod.fst ∘ e) a ∈ R n m := by
    refine eventually_countable_forall.mpr fun n ↦ eventually_countable_forall.mpr fun e ↦ ?_
    by_cases he : Function.Injective e
    · refine (eventually_countable_forall.mpr fun m ↦
        (show ∀ᶠ a : Y in residual Y, coords e (Prod.fst ∘ e) a ∈ R n m from
          residual_of_dense_open ((ho n m).preimage (continuous_coords _ _))
            ((hd n m).preimage (isOpenMap_coords he _)))).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h ↦ (he h).elim
  obtain ⟨a, ha, hgood⟩ := (dense_of_mem_residual (h₁.and h₂)).nonempty
  refine ⟨fun j ↦ (j.1, a j), ?_, hgood⟩
  rintro S hf V hv ⟨⟨k, z⟩, hz⟩
  obtain ⟨b, h, hs⟩ := hr _ (hv.preimage (continuous_const.prodMk continuous_id :
    Continuous (fun y : Z ↦ (k, y)))) ⟨z, hz⟩
  obtain ⟨j, hj, hm⟩ := ha k hf.toFinset b h
  exact ⟨(k, j), fun h ↦ hj (hf.mem_toFinset.mpr h), hs hm⟩

end TopologyByExample.CoverGames.Hausdorff
