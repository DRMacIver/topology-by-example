/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.AlephOneUnions
import TopologyByExample.Forcing.Cardinals.CountableSubsets
import TopologyByExample.Forcing.Cohen.Inclusion
import TopologyByExample.Forcing.MartinAxiom.Statement
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Increasing enumerations of unbounded sets of countable ordinals

In a transitive model of ZFC every unbounded subset of the first uncountable ordinal is the range of
a strictly increasing function on the first uncountable ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : ZFSet.{u}}

private def Above (α r D y : ZFSet.{u}) : Prop := ∀ β ∈ α, ∀ x ∈ D, ZFSet.pair β x ∈ r → x ∈ y

/-- Every unbounded subset of `ω₁` has a strictly increasing enumeration in the model. -/
theorem exists_increasing_enumeration (hD : D ∈ V) (hDs : D ⊆ aleph1In V)
    (hu : ∀ α ∈ aleph1In V, ∃ β ∈ D, α ∈ β) : ∃ e ∈ V, ZFSet.IsFunc (aleph1In V) D e ∧
      (∀ α ∈ aleph1In V, ∀ β ∈ α, apply e β ∈ apply e α) ∧
      ∀ z ∈ D, ∃ α ∈ aleph1In V, apply e α = z := by
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hω := omega_mem (M := V)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_alephNatIn 1 ZFSet.omega_zero
  obtain ⟨d₀, hd₀, -⟩ := hu _ h0
  -- Ordinals which are not members are larger.
  have hsub {y z} (hy : y ∈ D) (hz : z ∈ D) (h : z ∉ y) : y ⊆ z := by
    rcases (ho.mem (hDs hy)).mem_trichotomous (ho.mem (hDs hz)) with h' | rfl | h'
    · exact (ho.mem (hDs hz)).isTransitive _ h'
    · exact fun _ h ↦ h
    · exact (h h').elim
  obtain ⟨e, he, hstep⟩ := exists_ord_seq_of_step h1 ho hD hd₀
    (Step := fun α r y ↦ Above α r D y ∧ ∀ z ∈ D, Above α r D z → y ⊆ z)
    (by unfold Above; zfdef) fun α hα r hr hrf _ ↦ by
      have hαV := trans h1 hα
      have hrn := isFunction_of_isFunc hrf
      have hrD : ran r ⊆ D := fun x hx ↦ by
        obtain ⟨β, hβ⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp (hrf.1 hβ)).2
      have hc : IsCountableIn V (ran r) := by
        refine isCountableIn_of_hasSurjectionIn (ran_mem hr) hαV ⟨r, hr, ⟨fun z hz ↦ ?_, hrf.2⟩,
          fun x hx ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hα)
        · obtain ⟨β, hβ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hβ, mem_ran.mpr ⟨β, hz⟩⟩
        · obtain ⟨β, hβ⟩ := mem_ran.mp hx
          exact ⟨β, (ZFSet.pair_mem_prod.mp (hrf.1 hβ)).1, hβ⟩
      obtain ⟨γ, hγ, hγr⟩ : ∃ γ ∈ aleph1In V, ∀ x ∈ ran r, γ ∉ x := by
        obtain ⟨γ, hγ, h⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hr)
          (fun x hx ↦ hDs (hrD hx)) hc
        exact ⟨γ, hγ, fun x hx h' ↦ ZFSet.mem_asymm h' (h x hx)⟩
      obtain ⟨z, hz, hγz⟩ := hu γ hγ
      let S : Set ZFSet.{u} := {z | z ∈ D ∧ Above α r D z}
      have hzS : z ∈ S := ⟨hz, fun β _ x hx hβx ↦ by
        have hxr := mem_ran.mpr ⟨β, hβx⟩
        rcases (ho.mem (hDs hx)).mem_trichotomous (ho.mem hγ) with h | rfl | h
        · exact (ho.mem (hDs hz)).isTransitive _ hγz h
        · exact hγz
        · exact (hγr x hxr h).elim⟩
      have hm := WellFounded.min_mem ZFSet.mem_wf S ⟨z, hzS⟩
      exact ⟨_, hm.1, hm.2, fun y hy hyA ↦ hsub hm.1 hy
        (WellFounded.not_lt_min ZFSet.mem_wf S (show y ∈ S from ⟨hy, hyA⟩))⟩
  obtain ⟨heV, hef⟩ := (mem_funsIn h1 hD).mp he
  have hen := isFunction_of_isFunc hef
  have hea {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (apply e α) ∈ e :=
    pair_apply_mem hen ((dom_eq_of_isFunc hef).symm ▸ hα)
  have hAb {α z} (hα : α ∈ aleph1In V) : Above α (restrict e α) D z ↔
      ∀ β ∈ α, apply e β ∈ z := by
    constructor
    · intro h β hβ
      have hβ1 := ho.isTransitive _ hα hβ
      exact h β hβ _ (apply_mem_codomain hef hβ1) (mem_restrict.mpr ⟨hea hβ1, β, hβ, _, rfl⟩)
    · intro h β hβ x _ hx
      rw [← apply_eq_of_mem hen (mem_restrict.mp hx).1]
      exact h β hβ
  have hinc : ∀ α ∈ aleph1In V, ∀ β ∈ α, apply e β ∈ apply e α :=
    fun α hα ↦ (hAb hα).mp (hstep α hα).1
  refine ⟨e, heV, hef, hinc, fun z hz ↦ ?_⟩
  -- The value at an ordinal is at least this ordinal.
  have hge : ∀ α, α ∈ aleph1In V → α ⊆ apply e α := by
    intro α
    induction α using ZFSet.inductionOn with
    | _ α ih =>
      intro hα β hβ
      have hβ1 := ho.isTransitive _ hα hβ
      have hoα := ho.mem (hDs (apply_mem_codomain hef hα))
      have hoβ := ho.mem (hDs (apply_mem_codomain hef hβ1))
      rcases (ho.mem hβ1).mem_trichotomous hoβ with h | h | h
      · exact hoα.isTransitive _ (hinc α hα β hβ) h
      · exact h ▸ h.symm ▸ hinc α hα β hβ
      · exact (ZFSet.mem_irrefl _ (ih β hβ hβ1 h)).elim
  let S : Set ZFSet.{u} := {α | α ∈ aleph1In V ∧ z ⊆ apply e α}
  have hm := WellFounded.min_mem ZFSet.mem_wf S ⟨z, hDs hz, hge z (hDs hz)⟩
  refine ⟨_, hm.1, subset_antisymm ((hstep _ hm.1).2 z hz ((hAb hm.1).mpr fun β hβ ↦ ?_)) hm.2⟩
  have hβ1 := ho.isTransitive _ hm.1 hβ
  by_contra h
  exact WellFounded.not_lt_min ZFSet.mem_wf S
    (show β ∈ S from ⟨hβ1, hsub hz (apply_mem_codomain hef hβ1) h⟩) hβ

end TopologyByExample.Forcing
