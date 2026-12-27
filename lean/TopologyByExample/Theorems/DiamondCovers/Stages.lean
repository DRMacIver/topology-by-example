/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondMetaLindelof

/-!
# Countable initial segments and diamond on the first uncountable ordinal

The guesses for characteristic functions on a bounded copy of ℕ already
enumerate all subsets of ℕ. This removes a separate cardinal arithmetic
assumption from arguments that only need CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics
open DiamondMetaLindelof

/-- The functional diamond principle on all stationary subsets of ω₁. -/
abbrev AllGuesses : Prop := ∀ S : Set Stage, IsStationary S → DiamondOn S

/-- Specialize the stationary system to a constant sequence. -/
theorem guesses_of_stat (h : DiamondForStationarySystems) : AllGuesses :=
  diamondOn_of_diamondStat (h _ aleph0_lt_aleph_one isRegular_aleph_one)

/-- A countable subset of ω₁ lies in a proper initial segment. -/
theorem bounded {A : Set Stage} (ha : A.Countable) : ∃ b, A ⊆ Iio b := by
  by_contra hn
  have hc : IsCofinal A := by
    intro b
    by_contra h
    exact hn ⟨b, fun a ha ↦ lt_of_not_ge (fun hba ↦ h ⟨a, ha, hba⟩)⟩
  have h := (Order.cof_le hc).trans (le_aleph0_iff_set_countable.mpr ha)
  rw [cof_stage] at h
  exact aleph0_lt_aleph_one.not_ge h

/-- Functional diamond on ω₁ implies CH. -/
theorem ch_of_guesses (h : AllGuesses) : (𝔠 : Cardinal.{0}) ≤ ℵ₁ := by
  classical
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  obtain ⟨γ, hγ⟩ := h Set.univ IsStationary.univ
  let e := Infinite.natEmbedding Stage
  obtain ⟨b, hb⟩ := bounded (countable_range e)
  obtain ⟨a, ha⟩ := exists_gt b
  let code (A : Set ℕ) (i : Stage) := if i ∈ e '' A then a else b
  let decode (α : Stage) := {n | ∃ hn : e n < α, γ α ⟨e n, hn⟩ = a}
  have he (A : Set ℕ) : ∃ α, decode α = A := by
    obtain ⟨α, ⟨-, hg⟩, hα⟩ := hγ (code A) (isClub_Ioi b)
    refine ⟨α, Set.ext fun n ↦ ?_⟩
    have hn : e n < α := lt_trans (hb (mem_range_self n)) hα
    have hv := hg ⟨e n, hn⟩
    change code A (e n) = _ at hv
    constructor
    · rintro ⟨hn', hp⟩
      have heq : code A (e n) = a := hv.trans hp
      simpa [code, ha.ne] using heq
    · exact fun hA ↦ ⟨hn, hv.symm.trans (ite_eq_left (mem_image_of_mem e hA))⟩
  have hle := Cardinal.mk_le_of_surjective (f := decode) he
  rwa [mk_set_nat, stages] at hle

/-- A family of sets with countable fibres over ω₁ has size at most ℵ₁. -/
theorem embed_of_countable_fibres {I : Type*} (r : I → Stage)
    (h : ∀ a, {i | r i = a}.Countable) : Nonempty (I ↪ Stage) := by
  have step (a : Stage) : Nonempty ({i // r i = a} ↪ ℕ) := by
    have : Countable {i // r i = a} := h a
    obtain ⟨f, hf⟩ := Countable.exists_injective_nat {i // r i = a}
    exact ⟨⟨f, hf⟩⟩
  let e (a : Stage) := (step a).some
  let f (i : I) : Stage × ℕ := (r i, e (r i) ⟨i, rfl⟩)
  have hf : Function.Injective f := by
    intro i j he
    obtain ⟨a, hi⟩ : ∃ a, r i = a := ⟨_, rfl⟩
    have hj : r j = a := (congrArg Prod.fst he).symm.trans hi
    have aux (x : I) {a : Stage} (hx : r x = a) : (f x).2 = e a ⟨x, hx⟩ := by subst a; rfl
    exact congrArg Subtype.val ((e a).injective
      ((aux i hi).symm.trans ((congrArg Prod.snd he).trans (aux j hj))))
  obtain ⟨g⟩ : Nonempty (Stage × ℕ ↪ Stage) := by
    rw [← Cardinal.le_def, mk_prod, lift_id, lift_id, mk_nat, stages,
      mul_aleph0_eq aleph0_lt_aleph_one.le]
  exact ⟨(⟨f, hf⟩ : I ↪ (Stage × ℕ)).trans g⟩

end TopologyByExample.DiamondCovers
