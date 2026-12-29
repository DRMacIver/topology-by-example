/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.LinkedNames
public import TopologyByExample.Forcing.IndependentSplitting.Cohen
import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion

/-!
# Rows of a Cohen real

Arrange the bits on the natural numbers as countably many rows. The position of the
first one in a row codes a finite set of natural numbers. Two compatible conditions
leaving a row untouched can be extended together to give it any prescribed code.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller IndependentSplitting Filter

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {H : Set ZFSet.{u}} {p q r X : ZFSet.{u}} {j : ℕ} {b : Finset ℕ}

private def untouched (p : ZFSet.{u}) (j : ℕ) : Prop :=
  ∀ k : ℕ, ZFSet.pair (en (j, k)) ∅ ∉ p ∧ ZFSet.pair (en (j, k)) {∅} ∉ p

private def writes (p : ZFSet.{u}) (j : ℕ) (b : Finset ℕ) : Prop :=
  ZFSet.pair (en (j, Coded.enc b)) {∅} ∈ p ∧
    ∀ k < Coded.enc b, ZFSet.pair (en (j, k)) ∅ ∈ p

private theorem def_untouched {p : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {i : (ℕ → ZFSet.{u}) → ℕ} (hp : DefTerm U p) (hi : Term U i) :
    DefinablePred U fun ρ ↦ untouched (p ρ) (i ρ) := by
  have h := defTerm_en (hi.shift.prodMk (Term.ofDef (α := ℕ) (.var 0)))
  exact all_coded (.and (.not (.mem' (h.pair (.const (empty_mem U))) hp.shift))
    (.not (.mem' (h.pair (.const (one_mem U))) hp.shift)))

private theorem def_writes {p : (ℕ → ZFSet.{u}) → ZFSet.{u}} {i : (ℕ → ZFSet.{u}) → ℕ}
    {a : (ℕ → ZFSet.{u}) → Finset ℕ} (hp : DefTerm U p) (hi : Term U i) (ha : Term U a) :
    DefinablePred U fun ρ ↦ writes (p ρ) (i ρ) (a ρ) := by
  have hk : Term U fun ρ ↦ de ℕ (ρ 0) := .ofDef (.var 0)
  exact .and (.mem' ((defTerm_en (hi.prodMk ha.enc)).pair (.const (one_mem U))) hp)
    (all_coded (.imp (hk.lt ha.enc.shift) (.mem'
      ((defTerm_en (hi.shift.prodMk hk)).pair (.const (empty_mem U))) hp.shift)))

private theorem eventually_untouched (hp : p ∈ cohen U) : ∀ᶠ j in atTop, untouched p j := by
  let row (z : ZFSet.{u}) := (de (ℕ × ℕ) (FSFrame.pairFst z)).1
  obtain ⟨m, hm⟩ := ((mem_cohen.mp hp).1.image row).bddAbove
  filter_upwards [eventually_gt_atTop m] with j hj k
  have h (a : ZFSet.{u}) : ZFSet.pair (en (j, k)) a ∉ p := fun ha ↦ hj.not_ge
    (hm ⟨_, ha, by simp [row, FSFrame.pairFst_pair]⟩)
  exact ⟨h _, h _⟩

private theorem writes_mono (hp : writes p j b) (hpq : p ⊆ q) : writes q j b :=
  ⟨hpq hp.1, fun k hk ↦ hpq (hp.2 k hk)⟩

private theorem writes_eq {a : Finset ℕ} (hp : p ∈ cohen U) (ha : writes p j a)
    (hb : writes p j b) : a = b := by
  have he : Coded.enc a = Coded.enc b := le_antisymm
    (le_of_not_gt fun h ↦ (mem_cohen.mp hp).2.2 _ (ha.2 _ h) hb.1)
    (le_of_not_gt fun h ↦ (mem_cohen.mp hp).2.2 _ (hb.2 _ h) ha.1)
  simpa using congrArg (Coded.dec (α := Finset ℕ)) he

private theorem exists_writes (hp : p ∈ cohen U) (hj : untouched p j) (b : Finset ℕ) :
    ∃ q ∈ cohen U, p ⊆ q ∧ writes q j b := by
  let z (k : ℕ) : ZFSet.{u} := ZFSet.pair (en (j, k)) (if k = Coded.enc b then {∅} else ∅)
  have hf := (Set.finite_Iic (Coded.enc b)).image z
  obtain ⟨F, hF, hm⟩ := exists_mem_finSubsetsIn (prod_two_mem (N := U)) hf (by
    rintro _ ⟨k, -, rfl⟩
    refine ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In (en_mem_omega _), mem_two.mpr ?_⟩
    split <;> simp)
  have hco : F ∈ cohen U := by
    refine mem_cohen.mpr ⟨finite_of_mem_finSubsetsIn prod_two_mem hF,
      subset_of_mem_finSubsetsIn prod_two_mem hF, fun ξ h0 h1 ↦ ?_⟩
    obtain ⟨k, -, h0⟩ := (hm _).mp h0
    obtain ⟨l, -, h1⟩ := (hm _).mp h1
    have he := (ZFSet.pair_inj.mp h0).1.trans (ZFSet.pair_inj.mp h1).1.symm
    have hkl : k = l := by simpa using congrArg (de (ℕ × ℕ)) he
    subst l
    exact IndependentSplitting.zero_ne_one (ZFSet.pair_inj.mp (h0.symm.trans h1)).2
  refine ⟨p ∪ F, union_mem_cohen hp hco ?_, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    writes_mono (p := F) ?_ fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  · intro ξ a ha d _ h1 h2
    obtain ⟨k, -, h⟩ := (hm _).mp h2
    obtain rfl := (ZFSet.pair_inj.mp h).1
    rcases mem_two.mp ha with rfl | rfl
    · exact ((hj k).1 h1).elim
    · exact ((hj k).2 h1).elim
  · exact ⟨(hm _).mpr ⟨Coded.enc b, Set.mem_Iic.mpr le_rfl, by simp [z]⟩,
      fun k hk ↦ (hm _).mpr ⟨k, hk.le, by simp [z, hk.ne]⟩⟩

/-- In the extension by finite binary functions on `ω₁` we can prescribe arbitrary
values on the free rows of a single sequence of finite sets. -/
theorem exists_cohen_rows (hX : IsGenExt U V (cohen U) (cohenLe U) H) (hXV : X ∈ V)
    (hH : ∀ p, p ∈ X ↔ p ∈ H) :
    ∃ x : ℕ → Finset ℕ, RealFun V x ∧
      Nonempty (Rows U (cohen U) (cohenLe U) H x Set.univ) := by
  let A (j : ℕ) := {b | ∃ p ∈ X, writes p j b}
  let x (j : ℕ) := least (A j)
  have hx : RealFun V x := by
    have hi : Term V (fun ρ ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (hi.snd.eq (Term.least (.setOf
      (.bex' (.const hXV) (def_writes (.var 0) hi.fst.shift.shift (.ofDef (.var 1))))))))
  refine ⟨x, hx, ⟨untouched, def_untouched, fun p hp ↦ eventually_untouched hp, writes,
    def_writes, ?_, ?_, ?_⟩⟩
  · intro p hp j b hb
    obtain ⟨q, hq, hq'⟩ := least_mem (S := A j) ⟨b, p, (hH p).mpr hp, hb⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hX.directed p hp q ((hH q).mp hq)
    exact writes_eq (hX.subset r hr) (writes_mono hq' (pair_mem_cohenLe.mp hrq).2.2)
      (writes_mono hb (pair_mem_cohenLe.mp hrp).2.2)
  · exact fun _ _ _ _ h _ _ hp ↦ writes_mono hp (pair_mem_cohenLe.mp h).2.2
  · rintro p hp q hq ⟨r, hr, hrp, hrq⟩ j h1 h2 b -
    have hpq : p ∪ q ∈ cohen U := mem_cohen_of_subset hr fun _ h ↦ (ZFSet.mem_union.mp h).elim
      ((pair_mem_cohenLe.mp hrp).2.2 ·) ((pair_mem_cohenLe.mp hrq).2.2 ·)
    have hj : untouched (p ∪ q) j := by
      intro k
      simp only [ZFSet.mem_union, not_or]
      exact ⟨⟨(h1 k).1, (h2 k).1⟩, ⟨(h1 k).2, (h2 k).2⟩⟩
    obtain ⟨s, hs, hss, hsb⟩ := exists_writes hpq hj b
    exact ⟨s, hs, pair_mem_cohenLe.mpr ⟨hs, hp, fun _ h ↦ hss (ZFSet.mem_union.mpr (.inl h))⟩,
      pair_mem_cohenLe.mpr ⟨hs, hq, fun _ h ↦ hss (ZFSet.mem_union.mpr (.inr h))⟩, hsb⟩

end TopologyByExample.RandomAutomorphisms
