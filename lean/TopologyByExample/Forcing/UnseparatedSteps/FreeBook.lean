/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.NoTree
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Bookkeeping at the free stages

In the iteration which adds free sequences and destroys Souslin trees, the stages of three kinds are
reserved for the guesses. A bookkeeping function which takes every small value arbitrarily late can
be shifted by three stages. The new function takes every small value at arbitrarily late stages
which are not reserved.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration FarRelationRows

variable {M : CTM.{u}}

/-- The set `x` is the largest element of `y`. -/
private def Last (y x : ZFSet.{u}) : Prop := x ∈ y ∧ ∀ w ∈ y, w = x ∨ w ∈ x

private theorem Last.unique {y x x' : ZFSet.{u}} (h : Last y x) (h' : Last y x') : x = x' := by
  rcases h.2 x' h'.1 with h1 | h1
  · exact h1.symm
  · rcases h'.2 x h.1 with h2 | h2
    exacts [h2, (ZFSet.mem_asymm h1 h2).elim]

private theorem last_succ (x : ZFSet.{u}) : Last (insert x x) x :=
  ⟨ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩

/-- The stage `β` comes three steps after `γ`. -/
private def Third (β γ : ZFSet.{u}) : Prop := ∃ y ∈ β, Last β y ∧ ∃ x ∈ y, Last y x ∧ Last x γ

private theorem Third.unique {β γ γ' : ZFSet.{u}} (h : Third β γ) (h' : Third β γ') : γ = γ' := by
  obtain ⟨y, -, h1, x, -, h2, h3⟩ := h
  obtain ⟨y', -, h1', x', -, h2', h3'⟩ := h'
  obtain rfl := h1.unique h1'
  obtain rfl := h2.unique h2'
  exact h3.unique h3'

/-- The bookkeeping function takes every small value at arbitrarily late stages of none of the three
reserved kinds. -/
@[expose] def IsFreeBook (M : CTM.{u}) (b : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b ∧
    ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ (β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M) ∧
        ZFSet.pair β x ∈ b

/-- **There is a bookkeeping function for the free stages**, if there is a bookkeeping function. -/
theorem exists_isFreeBook {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) :
    ∃ b' ∈ M.carrier, IsFreeBook M b' := by
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  let R (β z : ZFSet.{u}) : Prop := (∃ γ ∈ aleph2In M.carrier, Third β γ ∧ ZFSet.pair γ z ∈ b) ∨
    ((∀ γ ∈ aleph2In M.carrier, ¬ Third β γ) ∧ z = ∅)
  let b' := ZFSet.pairSep R (aleph2In M.carrier) (PartitionForcing.Small M.carrier)
  have hb' : b' ∈ M.carrier :=
    pairSep_mem (by unfold R Third Last; zfdef) h2 PartitionForcing.small_mem
  have hm {β z : ZFSet.{u}} : ZFSet.pair β z ∈ b' ↔ β ∈ aleph2In M.carrier ∧
      z ∈ PartitionForcing.Small M.carrier ∧ R β z := Filling.pair_mem_pairSep
  refine ⟨b', hb', ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩, fun x hx α hα ↦ ?_⟩
  · obtain ⟨β, hβ, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩
  · by_cases h : ∃ γ ∈ aleph2In M.carrier, Third β γ
    · obtain ⟨γ, hγ, h⟩ := h
      obtain ⟨z, hz, hu⟩ := hbf.2 γ hγ
      refine ⟨z, hm.mpr ⟨hβ, (ZFSet.pair_mem_prod.mp (hbf.1 hz)).2, .inl ⟨γ, hγ, h, hz⟩⟩,
        fun z' hz' ↦ ?_⟩
      rcases (hm.mp hz').2.2 with ⟨γ', -, h', hz'⟩ | ⟨h', -⟩
      · exact hu z' (h.unique h' ▸ hz')
      · exact (h' γ hγ h).elim
    · push Not at h
      refine ⟨∅, hm.mpr ⟨hβ, PartitionForcing.small_empty, .inr ⟨h, rfl⟩⟩, fun z' hz' ↦ ?_⟩
      rcases (hm.mp hz').2.2 with ⟨γ', hγ', h', -⟩ | ⟨-, h'⟩
      exacts [(h γ' hγ' h').elim, h']
  · obtain ⟨γ, hγ, hαγ, hγx⟩ := hbs x hx α hα
    have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have h1 := succ_mem hγ
    have h2 := succ_mem h1
    have h3 := succ_mem h2
    refine ⟨_, h3, hαγ.trans ((hsub _).trans ((hsub _).trans (hsub _))), ⟨succ_notMem_limits,
      fun h ↦ noLast_succ _ ((succ_mem_nexts h3).mp h), fun h ↦
        noLast_succ _ ((succ_succ_mem_thirds h3).mp h)⟩, hm.mpr ⟨h3, hx, .inl ⟨γ, hγ, ?_, hγx⟩⟩⟩
    exact ⟨_, ZFSet.mem_insert _ _, last_succ _, _, ZFSet.mem_insert _ _, last_succ _, last_succ _⟩

end TopologyByExample.Forcing.FarQSetRows
