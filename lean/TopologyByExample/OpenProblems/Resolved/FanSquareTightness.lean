/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.SquareSequence.FanTightness
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import TopologyByExample.Cardinals.SparseTwin002

/-!
# Tightness of a square of sequential fans

Choose uncountably many spines with distinct binary codes. For each pair, put a point
of the square at a common level where their codes differ. The vertex belongs to the
closure since every pair of neighbourhoods gives two codes with equal finite prefixes
up to a common cutoff. A countable collection can be avoided by discarding on each
spine only the finitely many levels assigned to pairs with earlier spines in an enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FanSquare

open PorterWoodsMonkSetTheory SquareSequence

private abbrev Fan (I : Type) := Option (I × ℕ)

/-- The fan topology used by both catalogue questions. -/
local instance fan (I : Type) : TopologicalSpace (Fan I) := fanTopology I

variable {I J : Type}

private theorem collide (hJ : ℵ₀ < #J) (c : J ↪ (ℕ → Bool)) (m : J → ℕ) :
    ∃ i j, i ≠ j ∧ m i = m j ∧ ∀ n < m i, c i n = c j n := by
  let f : J → Σ k : ℕ, Fin k → Bool := fun i ↦ ⟨m i, fun n ↦ c i n.val⟩
  have hn : ¬Function.Injective f := fun h ↦ hJ.not_ge ((mk_le_of_injective h).trans mk_le_aleph0)
  unfold Function.Injective at hn
  push Not at hn
  obtain ⟨i, j, he, hij⟩ := hn
  refine ⟨i, j, hij, congrArg Sigma.fst he, fun n h ↦ ?_⟩
  let g (s : Σ k : ℕ, Fin k → Bool) := if a : n < s.1 then s.2 ⟨n, a⟩ else false
  have hj : n < m j := h.trans_eq (congrArg Sigma.fst he)
  simpa [g, f, h, hj] using congrArg g he

private theorem cutoff {U : Set (Fan I)} (hu : IsOpen U) (hv : none ∈ U) (i : I) :
    ∃ m : ℕ, ∀ n ≥ m, some (i, n) ∈ U := by
  obtain ⟨k, hk⟩ := ((fan_isOpen_iff I U).mp hu hv i).bddAbove
  exact ⟨k + 1, fun _ h ↦ by_contra fun hn ↦ (Nat.not_le_of_gt h) (hk hn)⟩

private def pairs (e : J ↪ I) (d : J → J → ℕ) : Set (Fan I × Fan I) :=
  {p | ∃ i j, i ≠ j ∧ p = (some (e i, d i j), some (e j, d i j))}

private theorem accumulates (hJ : ℵ₀ < #J) (e : J ↪ I) (c : J ↪ (ℕ → Bool))
    (d : J → J → ℕ) (hd : ∀ i j, i ≠ j → c i (d i j) ≠ c j (d i j)) :
    (none, none) ∈ closure (pairs e d) := by
  rw [mem_closure_iff]
  intro O ho hv
  obtain ⟨U, V, hu, hw, hU, hV, hs⟩ := isOpen_prod_iff.mp ho none none hv
  choose m hm using fun i : J ↦ cutoff (hu.inter hw) ⟨hU, hV⟩ (e i)
  obtain ⟨i, j, hij, he, ha⟩ := collide hJ c m
  have h : m i ≤ d i j := le_of_not_gt fun h ↦ hd i j hij (ha _ h)
  exact ⟨_, hs ⟨(hm i _ h).1, (hm j _ (he.ge.trans h)).2⟩, i, j, hij, rfl⟩

private theorem avoids (e : J ↪ I) (d : J → J → ℕ) {B : Set (Fan I × Fan I)}
    (hs : B ⊆ pairs e d) (hc : B.Countable) : (none, none) ∉ closure B := by
  classical
  choose i j _ hp using fun b : B ↦ hs b.property
  let S := range i ∪ range j
  have : Countable B := hc.to_subtype
  have : Countable S := ((countable_range i).union (countable_range j)).to_subtype
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat S
  let bad (a : S) : Set ℕ :=
    (fun b : S ↦ d a b) '' (r ⁻¹' Iic (r a)) ∪ (fun b : S ↦ d b a) '' (r ⁻¹' Iic (r a))
  have fin (a : S) : (bad a).Finite := by
    have hf := (finite_Iic (r a)).preimage hr.injOn
    exact (hf.image _).union (hf.image _)
  let U : Set (Fan I) := {p | ∀ a : S, ∀ n, p = some (e a, n) → n ∉ bad a}
  have hu : IsOpen U := by
    refine (fan_isOpen_iff I U).mpr fun _ k ↦ ?_
    by_cases h : ∃ a : S, e a = k
    · obtain ⟨a, rfl⟩ := h
      refine (fin a).subset fun n hn ↦ ?_
      by_contra hgood
      apply hn
      intro b m he
      obtain ⟨he', rfl⟩ := Prod.mk.inj (Option.some.inj he)
      obtain rfl : a = b := Subtype.ext (e.injective he')
      exact hgood
    · refine finite_empty.subset fun n hn ↦ ?_
      exact (hn fun a m he ↦ (h ⟨a, (Prod.mk.inj (Option.some.inj he)).1.symm⟩).elim).elim
  have hv : none ∈ U := fun _ _ h ↦ nomatch h
  intro hcl
  obtain ⟨p, ⟨h₁, h₂⟩, hb⟩ := mem_closure_iff.mp hcl (U ×ˢ U) (hu.prod hu) ⟨hv, hv⟩
  let b : B := ⟨p, hb⟩
  let x : S := ⟨i b, Or.inl (mem_range_self _)⟩
  let y : S := ⟨j b, Or.inr (mem_range_self _)⟩
  rcases le_total (r x) (r y) with h | h
  · exact h₂ y _ (congrArg Prod.snd (hp b)) (Or.inr ⟨x, h, rfl⟩)
  · exact h₁ x _ (congrArg Prod.fst (hp b)) (Or.inl ⟨y, h, rfl⟩)

private theorem lower (hI : #I = aleph 2) : ℵ₁ ≤ topTightness (Fan I × Fan I) := by
  classical
  let A := (ℵ₁ : Cardinal.{0}).out
  have hA : #A = ℵ₁ := mk_out _
  obtain ⟨e⟩ : Nonempty (A ↪ I) := show #A ≤ #I by
    rw [hA, hI, aleph_two_eq_succ_aleph_one]
    exact Order.le_succ _
  obtain ⟨c⟩ : Nonempty (A ↪ (ℕ → Bool)) := show #A ≤ #(ℕ → Bool) by
    simp only [hA, mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0]
    exact aleph_one_le_iff.mpr aleph0_lt_continuum
  have hd (i j : A) : ∃ n, i ≠ j → c i n ≠ c j n := by
    by_cases he : i = j
    · exact ⟨0, fun h ↦ (h he).elim⟩
    obtain ⟨n, hn⟩ := Function.ne_iff.mp (c.injective.ne he)
    exact ⟨n, fun _ ↦ hn⟩
  choose d hd using hd
  rw [aleph_one_le_iff, ← not_le]
  intro h
  obtain ⟨B, hs, hc, hb⟩ := Solutions.TbeOp0434.topTightness_le_iff.mp h _ _
    (accumulates (aleph0_lt_aleph_one.trans_eq hA.symm) e c d hd)
  exact avoids e d hs (le_aleph0_iff_set_countable.mp hc) hb

private def relabel (e : I ≃ J) : Fan I ≃ₜ Fan J where
  toEquiv := (e.prodCongr (Equiv.refl ℕ)).optionCongr
  continuous_toFun := continuous_def.mpr fun U h ↦ (fan_isOpen_iff I _).mpr fun hv i ↦
    (fan_isOpen_iff J U).mp h hv (e i)
  continuous_invFun := continuous_def.mpr fun U h ↦ (fan_isOpen_iff J _).mpr fun hv j ↦
    (fan_isOpen_iff I U).mp h hv (e.symm j)

/-- TBE-OP-2134 is equivalent to TBE-OP-1284 for the plain fan statements. -/
public theorem equivalent :
    PIdealDichotomyImpliesTightnessSquareSequentialFanAlephOne ↔
    TightnessSquareSequentialFanOmegaTwoLessThanAlephTwo := by
  constructor
  · intro h
    let A := (aleph 2 : Cardinal.{0}).out
    refine ⟨A, mk_out _, ?_⟩
    change topTightness (Fan A × Fan A) < aleph 2
    rw [show topTightness (Fan A × Fan A) = ℵ₁ from h A (mk_out _),
      aleph_two_eq_succ_aleph_one]
    exact Order.lt_succ _
  · rintro ⟨A, ha, ht⟩ I hi
    change topTightness (Fan A × Fan A) < aleph 2 at ht
    change topTightness (Fan I × Fan I) = ℵ₁
    obtain ⟨e⟩ := Cardinal.eq.mp (hi.trans ha.symm)
    have he := Cardinals.tightness_homeomorph ((relabel e).prodCongr (relabel e))
    rw [aleph_two_eq_succ_aleph_one, Order.lt_succ_iff] at ht
    refine le_antisymm ?_ (lower hi)
    refine (le_max_right ℵ₀ _).trans (he.le.trans ?_)
    exact max_le aleph0_lt_aleph_one.le ht

end TopologyByExample.OpenProblems.Resolved.FanSquare
