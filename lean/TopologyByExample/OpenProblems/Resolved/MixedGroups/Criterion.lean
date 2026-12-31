/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Closure

/-!
# A criterion for countably compact group topologies without convergent sequences

For each exponent that can occur, require a cyclic subgroup of that order
disjoint from any previously generated small subgroup. No decomposition
of the ambient abelian group into summands is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

open Wallace
open HighRank (blocks)

variable {G I : Type} [AddCommGroup G]

/-- There are enough independent cyclic generators of order `m`.
Order zero means infinite order. -/
def Supply (G : Type) [AddCommGroup G] (κ : Cardinal.{0}) (m : ℕ) : Prop :=
  ∀ H : AddSubgroup G, #H < κ → ∃ x : G, x ∉ H ∧ m • x = 0 ∧
    ∀ q : ℤ, q • x ∈ H → (m : ℤ) ∣ q

variable [LinearOrder I]

/-- All source terms through the current stage and all strictly earlier targets. -/
def prior (C : I → Set G) (i : I) (f : ∀ j, j < i → G) : AddSubgroup G :=
  AddSubgroup.closure ((⋃ j : Iic i, C j.val) ∪ range (fun j : Iio i ↦ f j.val j.property))

theorem prior_small {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hI : ∀ i : I, #(Iio i) < κ)
    {C : I → Set G} (hC : ∀ i, (C i).Countable) (i : I) (f : ∀ j, j < i → G) :
    #(prior C i f) < κ := by
  apply (mk_closure _).trans_lt
  refine max_lt ((mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt hκ.le ?_
    (mk_range_le.trans_lt (hI i)))) hκ
  have hle : #(Iic i) < κ := by
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (Cardinal.add_lt_of_lt hκ.le (hI i) (one_le_aleph0.trans_lt hκ))
  apply (mk_iUnion_le _).trans_lt
  apply Cardinal.mul_lt_of_lt hκ.le hle
  exact lt_of_le_of_lt (ciSup_le fun j : Iic i ↦
    le_aleph0_iff_set_countable.mpr (hC j.val)) hκ

theorem prior_mem {C : I → Set G} {i : I} {f : ∀ j, j < i → G}
    {x : G} (hx : x ∈ C i) : x ∈ prior C i f :=
  AddSubgroup.subset_closure (Or.inl (mem_iUnion.mpr ⟨⟨i, le_rfl⟩, hx⟩))

theorem prior_mono (C : I → Set G) (e : I → G) {i j : I} (h : i < j) :
    prior C i (fun k _ ↦ e k) ⊔ AddSubgroup.zmultiples (e i) ≤
      prior C j (fun k _ ↦ e k) := by
  apply sup_le
  · apply AddSubgroup.closure_mono
    refine union_subset_union ?_ ?_
    · intro x hx
      obtain ⟨k, hk⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨⟨k.val, k.property.trans h.le⟩, hk⟩
    · rintro _ ⟨k, rfl⟩
      exact ⟨⟨k.val, k.property.trans h⟩, rfl⟩
  · exact AddSubgroup.zmultiples_le.mpr (AddSubgroup.subset_closure
      (Or.inr ⟨⟨i, h⟩, rfl⟩))

variable [WellFoundedLT I] [DecidableEq G]

/-- Make all choices of generators and prepared subsequences simultaneously. -/
theorem make_system {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hI : ∀ i : I, #(Iio i) < κ)
    (h : ∀ m (s : ℕ → G), Regular m s → Supply G κ m)
    (u : I → ℕ → G) (hu : ∀ i, Injective (u i)) :
    ∃ (A : System I G) (φ : I → ℕ ↪ ℕ) (a : I → G),
      (∀ i, Prepared (A.m i) (fun n ↦ A.s i n - A.e i)) ∧
      (∀ i n, A.s i n = u i (φ i n) - a i) ∧ (∀ i, a i ∈ A.H i) := by
  choose σ a m hm using fun i ↦ regular_subsequence (u i) (hu i)
  let t (i : I) (n : ℕ) := u i (σ i n) - a i
  let C (i : I) := insert (a i) (range (t i))
  have hC (i : I) : (C i).Countable := (countable_range _).insert _
  let P (i : I) (f : ∀ j, j < i → G) (x : G) :=
    x ∉ prior C i f ∧ m i • x = 0 ∧ ∀ q : ℤ, q • x ∈ prior C i f → (m i : ℤ) ∣ q
  obtain ⟨e, he⟩ := recursive_choice P fun i f _ ↦
    h _ _ (hm i) _ (prior_small hκ hI hC i f)
  choose τ hτ using fun i ↦ ((hm i).translate (he i).2.1).prepare
  let A : System I G := {
    m := m
    s := fun i n ↦ t i (τ i n)
    e := e
    H := fun i ↦ prior C i (fun j _ ↦ e j)
    mem := fun i n ↦ prior_mem (mem_insert_of_mem _ (mem_range_self _))
    monotone := fun _ _ hij ↦ prior_mono C e hij
    free := fun i ↦ (he i).2.2
    fresh := fun i ↦ (he i).1
    kill := fun i ↦ (he i).2.1
    kill_seq := fun i n ↦ (hm i).kill (τ i n) }
  refine ⟨A, fun i ↦ (τ i).trans (σ i), a, fun i ↦ ?_, fun _ _ ↦ rfl, ?_⟩
  · exact hτ i
  · intro i
    exact prior_mem (C := C) (i := i) (f := fun j _ ↦ e j) (mem_insert _ _)


end TopologyByExample.OpenProblems.Resolved.MixedGroups
