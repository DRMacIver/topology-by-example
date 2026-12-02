/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSupportBounds
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# Compact Cantor copies avoiding countable sets

Inside any embedded Cantor space, one can choose another compact Cantor copy
disjoint from a prescribed countable set. The countable-power homeomorphism
provides uncountably many disjoint slices. This gives a direct compact-set
proof that concentration on a countable core excludes uncountable compact
subsets, without a separate Borel perfect-set theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.ScaleSets

/-- Cantor space has uncountably many points. -/
theorem not_countable_cantor : ¬Countable (ℕ → Bool) := by
  have he : #(ℕ → Bool) = 𝔠 := by simp
  intro h
  have hb := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [he] at hb
  exact not_le_of_gt aleph0_lt_continuum hb

/-- A Cantor copy contains a further Cantor copy avoiding any countable ambient subset. -/
theorem exists_cantor_copy_avoiding_countable {X : Type*} [TopologicalSpace X]
    (e : (ℕ → Bool) → X) (he : Continuous e) (hi : Function.Injective e)
    {Q : Set X} (hQ : Q.Countable) :
    ∃ j : (ℕ → Bool) → X, Continuous j ∧ Function.Injective j ∧
      range j ⊆ range e ∧ Disjoint (range j) Q := by
  classical
  let H := cantorSpaceHomeomorphNatToCantorSpace
  let bad : Set (ℕ → Bool) := (fun z ↦ H z 0) '' (e ⁻¹' Q)
  have hbad : bad.Countable := (hQ.preimage hi).image _
  obtain ⟨y, hy⟩ : ∃ y, y ∉ bad := by
    by_contra! h
    exact not_countable_cantor (countable_univ_iff.mp
      (hbad.mono (show Set.univ ⊆ bad from fun x _ ↦ h x)))
  let slice (x : ℕ → Bool) (n : ℕ) := if n = 0 then y else x
  have hs : Continuous slice := by
    apply continuous_pi
    intro n
    change Continuous (fun x : ℕ → Bool ↦ if n = 0 then y else x)
    split_ifs <;> fun_prop
  have hsi : Function.Injective slice := by
    intro x z h
    simpa only [slice, ite_eq_right Nat.one_ne_zero] using congrFun h 1
  let j := e ∘ H.symm ∘ slice
  refine ⟨j, he.comp (H.symm.continuous.comp hs), hi.comp (H.symm.injective.comp hsi),
    ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact mem_range_self _
  · apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ hxQ
    apply hy
    refine ⟨H.symm (slice x), hxQ, ?_⟩
    simp [slice]

attribute [local instance] PiNat.metricSpace in
/-- An uncountable closed Cantor subset contains a compact continuum-sized set avoiding Q. -/
theorem exists_large_compact_avoiding_countable {K Q : Set (ℕ → Bool)}
    (hK : IsClosed K) (hunc : ¬K.Countable) (hQ : Q.Countable) :
    ∃ C : Set (ℕ → Bool), IsCompact C ∧ C ⊆ K ∧ Disjoint C Q ∧ #C = 𝔠 := by
  obtain ⟨e, heK, he, hi⟩ := hK.exists_nat_bool_injection_of_not_countable hunc
  obtain ⟨j, hj, hji, hje, hjQ⟩ := exists_cantor_copy_avoiding_countable e he hi hQ
  refine ⟨range j, isCompact_range hj, hje.trans heK, hjQ, ?_⟩
  rw [mk_range_eq _ hji]
  simp

/-- Concentration on a countable core forces every compact subset to be countable. -/
theorem countable_compact_of_concentrated {A Q : Set (ℕ → Bool)} {κ : Cardinal}
    (hA : ConcentratedOn A Q κ) (hQ : Q.Countable) (hκ : κ ≤ 𝔠)
    {K : Set (ℕ → Bool)} (hK : IsCompact K) (hKA : K ⊆ A) : K.Countable := by
  by_contra hunc
  obtain ⟨C, hC, hCK, hd, hc⟩ := exists_large_compact_avoiding_countable hK.isClosed hunc hQ
  have hQC : Q ⊆ Cᶜ := fun _ hq hc ↦ Set.disjoint_left.mp hd hc hq
  have hlt := hA Cᶜ hC.isClosed.isOpen_compl hQC
  have hs : C ⊆ A \ Cᶜ := fun _ hx ↦ ⟨hKA (hCK hx), not_not_intro hx⟩
  have hbad := (mk_le_mk_of_subset hs).trans_lt (hlt.trans_le hκ)
  rw [hc] at hbad
  exact lt_irrefl _ hbad

end TopologyByExample.ScaleSets
