/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerConditions
public import TopologyByExample.Spaces.SplitPowerLarge

/-!
# Centred classes of partial matchings

A countable dense subset of the product of discrete code spaces
supplies total codes extending every finitely specified assignment.
At fixed level, matching and total code, take unions of supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal SetTheory

variable {D E I : Type}

/-- A dense map attains every neighbourhood condition. -/
theorem dense_pick {A Y : Type} [TopologicalSpace Y] {f : A → Y} (hf : DenseRange f)
    {x : Y} {p : Y → Prop} (h : ∀ᶠ y in 𝓝 x, p y) : ∃ a, p (f a) := by
  obtain ⟨y, hy, a, rfl⟩ := mem_closure_iff_nhds.mp (hf x) _ h
  exact ⟨a, hy⟩

theorem total_codes [Countable D] [Countable E] (hi : #I ≤ 𝔠) :
    ∃ v : ℕ → I → Code D E, ∀ (F : Finset I) (c : I → Code D E),
      ∃ k, ∀ i ∈ F, c i = v k i := by
  let : TopologicalSpace (Code D E) := ⊥
  have : DiscreteTopology (Code D E) := ⟨rfl⟩
  have := SplitPower.power_separable (X := Code D E) hi
  obtain ⟨v, hv⟩ := exists_dense_seq (I → Code D E)
  refine ⟨v, fun F c ↦ dense_pick hv (x := c) (p := fun w ↦ ∀ i ∈ F, c i = w i) ?_⟩
  apply (eventually_all_finset _).mpr
  intro i _
  exact (((continuous_apply i).tendsto c).eventually
    ((isOpen_discrete {c i}).mem_nhds rfl)).mono fun _ h ↦ Eq.symm h

namespace Condition

variable (Q : I → Slot D E) (r : I)

/-- Conditions using restrictions of a common assignment. -/
def block (n : ℕ) (K : Finset (D × E)) (c : I → Code D E) : Set (Condition Q r) :=
  {p | p.level = n ∧ p.pairs = K ∧ ∀ i ∈ p.active, p.code i = c i}

theorem centred (n : ℕ) (K : Finset (D × E)) (c : I → Code D E) :
    IsCentred (block Q r n K c) := by
  classical
  intro F hF
  rcases F.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · exact ⟨Classical.ofNonempty, fun q hq ↦ False.elim (Finset.notMem_empty q hq)⟩
  have h (q : Condition Q r) (hq : q ∈ F) :
      q.level = n ∧ q.pairs = K ∧ ∀ i ∈ q.active, q.code i = c i :=
    hF (Finset.mem_coe.mpr hq)
  let A := F.biUnion Condition.active
  have hv (i : I) (hi : i ∈ A) : (Q i).Fits ((Q i).decode (c i)) K := by
    obtain ⟨q, hq, hi⟩ := Finset.mem_biUnion.mp hi
    rw [← (h q hq).2.2 i hi, ← (h q hq).2.1]
    exact q.valid i hi
  refine ⟨⟨n, K, A, Finset.mem_biUnion.mpr ⟨p, hp, p.root⟩, c, hv⟩, fun q hq ↦ ?_⟩
  refine ⟨(h q hq).1.le, (h q hq).2.1.subset, Finset.subset_biUnion_of_mem _ hq,
    fun i hi ↦ ?_⟩
  change (Q i).agree _ ((Q i).decode (q.code i)) ((Q i).decode (c i))
  rw [(h q hq).2.2 i hi]
  exact (Q i).refl _ _

theorem sigma_centred [Countable D] [Countable E] (hi : #I ≤ 𝔠) :
    IsSigmaCentred (Condition Q r) := by
  obtain ⟨v, hv⟩ := total_codes (D := D) (E := E) hi
  let C (a : ℕ × Finset (D × E) × ℕ) := block Q r a.1 a.2.1 (v a.2.2)
  refine ⟨range C, countable_range _, ?_, eq_univ_of_forall fun p ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact centred Q r _ _ _
  obtain ⟨k, hk⟩ := hv p.active p.code
  exact mem_sUnion.mpr ⟨_, mem_range_self (f := C) (p.level, p.pairs, k), rfl, rfl, hk⟩

end Condition

end TopologyByExample.MartinPower
