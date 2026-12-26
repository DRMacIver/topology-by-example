/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Promises

/-!
# Boundedness of bad rows

This is the dense set argument of Eisworth, Nyikos and Shelah,
*Gently killing S-spaces*. Put every bad test on a fixed support into
one multivalued promise. A single witness for its survival contradicts
badness, without an internal choice of one test per ordinal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Scheme

variable (D : Scheme V) {p q t a b z f u α β E : ZFSet.{u}}

/-- A legal promise with unbounded domain can always be added without changing the points. -/
theorem issue (hp : p ∈ D.system.poset.P) (hu : u ∈ D.U) (hf : f ∈ D.lists)
    (hl : D.Legal u f) (hc : D.Cofinal f) :
    D.system.poset.Le (insert (D.promise u f (p ∩ D.X)) p) p := by
  obtain ⟨hv, hs, hct, ht⟩ := D.system.mem_conds.mp hp
  let a := p ∩ D.X
  let t := D.promise u f a
  have ha : a ∈ D.sets := D.mem_sets.mpr ⟨inter_mem hv D.points,
    fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  have he : t ∈ D.entries := ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
    ⟨by simp, ZFSet.pair_mem_prod.mpr ⟨by simp, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hf⟩, ha⟩⟩⟩))
  have hm := trans D.system.mem he
  have hsub : ∀ x ∈ insert t p, x ∈ D.X → x ∈ p := by
    intro x hx hx'
    rcases ZFSet.mem_insert_iff.mp hx with rfl | h
    · exact (D.promise_not_point hx').elim
    exact h
  refine D.system.le_iff.mpr ⟨D.system.mem_conds.mpr ⟨insert_mem hm hv, ?_,
    isCountableIn_insert hm hv hct, ?_⟩, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
  · intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | h
    · exact he
    exact hs h
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | h
  · exact D.promise_iff.mpr ⟨hu, hf, ha, hl, D.live_mono (D.live_start hc p) hsub⟩
  rcases show D.Test x p from ht x h with ⟨hx', hsmall⟩ | ⟨v, h₁, g, h₂, b, h₃, he', hl', h₄⟩
  · exact Or.inl ⟨hx', D.mono (insert_mem hm hv) hv hsub hx hx' hsmall⟩
  exact Or.inr ⟨v, h₁, g, h₂, b, h₃, he', hl', D.live_mono h₄ hsub⟩

/-- There is a strengthening in E obeying this test. -/
def Good (p E z : ZFSet.{u}) : Prop := ∃ q ∈ E, p ⊆ q ∧ Avoid p q z

/-- The list of all bad rows for a single dense set, support and starting condition. -/
def bad (u p E : ZFSet.{u}) :=
  ZFSet.sep (fun r ↦ ZFSet.pair u r ∈ D.rules ∧ ∃ β ∈ aleph1In V, ∃ z ∈ D.sets,
    r = ZFSet.pair β z ∧ ¬ Good p E z) D.rows

/-- Bad lists are internal. -/
theorem bad_mem (hu : u ∈ D.U) (hp : p ∈ D.system.poset.P) (he : E ∈ V) :
    D.bad u p E ∈ D.lists := by
  have hu' := trans D.supports hu
  have hp' := trans D.system.poset.P_mem hp
  have hr := D.tests
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hs := D.sets_mem
  refine (mem_powersetIn D.rows_mem).mpr ⟨sep_mem_of_definable ?_ D.rows_mem, ZFSet.sep_subset⟩
  unfold Good Avoid
  zfdef

/-- The bad list cannot be cofinal. -/
theorem bad_bounded (hu : u ∈ D.U) (hp : p ∈ D.system.poset.P) (he : E ∈ V)
    (hden : D.system.poset.IsDense E) : ¬ D.Cofinal (D.bad u p E) := by
  intro hc
  have hi := D.issue hp hu (D.bad_mem hu hp he) (fun _ h ↦ (ZFSet.mem_sep.mp h).2.1) hc
  obtain ⟨q, hq, hle⟩ := hden _ hi.mem_left
  have ht := (D.system.le_iff.mp hle).2.2 (ZFSet.mem_insert _ _)
  have live := (D.promise_iff.mp ((D.system.mem_conds.mp hle.mem_left).2.2.2 _ ht)).2.2.2.2
  obtain ⟨β, -, -, z, -, hb, ha⟩ := live _ omega_mem_aleph1In
  obtain ⟨-, -, γ, -, y, -, heq, hng⟩ := ZFSet.mem_sep.mp hb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact hng ⟨q, hq, (D.system.le_iff.mp (hle.trans hi)).2.2,
    fun _ hx hz ↦ (ZFSet.mem_inter.mp (ha _ hx hz)).1⟩

/-- Above a bound every allowed test on this support has a successful dense extension. -/
theorem tail_good (hu : u ∈ D.U) (hp : p ∈ D.system.poset.P) (he : E ∈ V)
    (hden : D.system.poset.IsDense E) :
    ∃ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β → ∀ z ∈ D.sets,
      ZFSet.pair u (ZFSet.pair β z) ∈ D.rules → Good p E z := by
  by_contra! hn
  apply D.bad_bounded hu hp he hden
  intro α hα
  obtain ⟨β, hβ, hab, z, hz, hr, hg⟩ := hn α hα
  exact ⟨β, hβ, hab, z, hz, ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hz⟩, hr, _, hβ, _, hz, rfl, hg⟩⟩

end Scheme

end TopologyByExample.Forcing.ENS
