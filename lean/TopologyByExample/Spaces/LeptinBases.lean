/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCardinality

/-!
# Cofinal families of column tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP Cardinals

variable {I J : Type} {κ : Cardinal.{0}}

/-- A family of countable subsets cofinal under inclusion. -/
def CofinalTests (C : Set (Set I)) : Prop :=
  (∀ A ∈ C, A.Countable) ∧ ∀ K : Set I, K.Countable → ∃ A ∈ C, K ⊆ A

theorem countable_windows [Countable J] {A : Set I} (ha : A.Countable) :
    (range (fun t : Power I J × Finset J ↦ window t.1 t.2 A)).Countable := by
  obtain ⟨E, he, hs⟩ := sample (id : Power I J → Power I J) A
  have : Countable E := (he ha).to_subtype
  let f (t : E × Finset J) := window t.1.val t.2 A
  apply (countable_range f).mono
  rintro _ ⟨⟨x, R⟩, rfl⟩
  obtain ⟨e, he', h⟩ := hs x R
  refine ⟨(⟨e, he'⟩, R), Set.ext fun y ↦ ?_⟩
  exact ⟨fun hy j hj ↦ (hy j hj).trans (h j hj), fun hy j hj ↦ (hy j hj).trans (h j hj).symm⟩

theorem weight_upper (J : Type) [Countable J] (hk : ℵ₀ ≤ κ) {C : Set (Set I)}
    (hc : CofinalTests C) (hs : #C ≤ κ) : Cardinals.weight (Power I J) ≤ κ := by
  let B (A : C) := range (fun t : Power I J × Finset J ↦ window t.1 t.2 A.val)
  apply (weight_le_iff hk).mpr
  refine ⟨⋃ A, B A, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro V hv
    obtain ⟨A, ⟨x, R⟩, rfl⟩ := mem_iUnion.mp hv
    exact window_open _ _ (hc.1 _ A.property)
  · intro x U hu ho
    obtain ⟨R, K, hK, h⟩ := small (ho.mem_nhds hu)
    obtain ⟨A, ha, ht⟩ := hc.2 K hK
    refine ⟨window x R A, mem_iUnion.mpr ⟨⟨A, ha⟩, (x, R), rfl⟩, mem_window, ?_⟩
    exact fun y hy ↦ h (fun j hj ↦ (hy j hj).mono ht)
  exact (mk_iUnion_le _).trans (mul_le_of_le hk hs (ciSup_le' fun A ↦
    (countable_windows (J := J) (hc.1 _ A.property)).le_aleph0.trans hk))

theorem test_inclusion {j : J} {x y : Power I J} {R : Finset J}
    {A K : Set I} (h : window y R A ⊆ window x {j} K) : K ⊆ A := by
  intro i hi
  by_contra hn
  let z : Power I J := fun r ↦ trim A (y r)
  let w : Power I J := fun r ↦ ⟨insert i (z r).val, (finite _).insert i⟩
  have hz : z ∈ window y R A := fun _ _ ↦ (trim_agree _).symm
  have hw : w ∈ window y R A := by
    intro r hr k hk
    exact ⟨fun hh ↦ hh.elim (fun he ↦ (hn ((show k = i from he) ▸ hk)).elim)
      (hz r hr k hk).mp, fun hh ↦ Or.inr ((hz r hr k hk).mpr hh)⟩
  have hpos : i ∈ (x j).val :=
    (h hw j (Finset.mem_singleton_self _) i hi).mp (mem_insert _ _)
  exact hn ((h hz j (Finset.mem_singleton_self _) i hi).mpr hpos).2

end TopologyByExample.Leptin
