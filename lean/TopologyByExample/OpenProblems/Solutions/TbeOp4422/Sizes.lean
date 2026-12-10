/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.Algebra.Group.Submonoid.Membership

/-!
# Large torsion layers of an abelian group

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

/-- The subgroup annihilated by the indicated exponent, in multiplicative notation. -/
abbrev layer (G : Type) [CommGroup G] (n : ℕ) : Subgroup G := (powMonoidHom n).ker

/-- A small subset of a torsion group generates a small subgroup at each uncountable cardinal. -/
theorem closure_small {G : Type} [CommGroup G] {κ : Cardinal} (hκ : ℵ₀ < κ)
    (ht : ∀ x : G, IsOfFinOrder x) {s : Set G} (hs : #s < κ) : #(Subgroup.closure s) < κ := by
  have h : (Subgroup.closure s : Set G) = range (FreeMonoid.lift ((↑) : s → G)) := by
    change ((Subgroup.closure s).toSubmonoid : Set G) = _
    rw [Subgroup.closure_toSubmonoid_of_isOfFinOrder (fun x _ ↦ ht x), Submonoid.closure_eq_mrange]
    rfl
  change #(Subgroup.closure s : Set G) < κ
  rw [h]
  apply mk_range_le.trans_lt
  rw [Cardinal.mk_congr FreeMonoid.toListEquiv]
  exact ((mk_list_le_max s).trans_lt (max_lt hκ hs))

/-- Bounding a set by the size of its image and the size of a subgroup containing fiber ratios. -/
theorem fiber_bound {G Y : Type} [CommGroup G] (S : Set G) (f : S → Y) (N : Subgroup G)
    (h : ∀ a b : S, f a = f b → a.val / b.val ∈ N) : #S ≤ #Y * #N := by
  classical
  choose rep hrep using fun y : range f ↦ y.property
  let code (a : S) : Y × N :=
    (f a, ⟨a.val / (rep ⟨f a, mem_range_self a⟩).val, h _ _ (hrep ⟨f a, mem_range_self a⟩).symm⟩)
  have inj : Injective code := by
    intro a b hab
    have he : f a = f b := congrArg Prod.fst hab
    have hs := congrArg (fun c : Y × N ↦ c.2.val) hab
    change a.val / (rep _).val = b.val / (rep _).val at hs
    have hr : (⟨f a, mem_range_self a⟩ : range f) = ⟨f b, mem_range_self b⟩ := Subtype.ext he
    rw [hr] at hs
    exact Subtype.ext (div_left_inj.mp hs)
  simpa using mk_le_of_injective inj

/-- Some prime-torsion layer is large at a cardinal of uncountable cofinality. -/
theorem large_prime {G : Type} [CommGroup G] {κ : Cardinal} (hg : #G = κ)
    (hc : ℵ₀ < κ.ord.cof) (ht : ∀ x : G, IsOfFinOrder x) :
    ∃ p : ℕ, p.Prime ∧ κ ≤ #(layer G p) := by
  have hκ := hc.trans_le (Ordinal.cof_ord_le _)
  obtain ⟨n, hn⟩ := infinite_pigeonhole_card (fun x : G ↦ orderOf x) κ hg.ge hκ.le (by simpa)
  have hpos : 0 < n := by
    by_contra! hh
    have he : (fun x : G ↦ orderOf x) ⁻¹' {n} = ∅ := by
      ext z
      simp only [mem_preimage, mem_singleton_iff, notMem_empty, iff_false]
      have ho := (ht z).orderOf_pos
      omega
    have hx : κ ≤ 0 := by simpa [he] using hn
    exact (Cardinal.aleph0_pos.trans hκ).not_ge hx
  have hex : ∃ n : ℕ, 0 < n ∧ κ ≤ #(layer G n) :=
    ⟨n, hpos, hn.trans (mk_le_mk_of_subset fun x hx ↦ by
      change x ^ n = 1
      change orderOf x = n at hx
      rw [← hx, pow_orderOf_eq_one])⟩
  let n := Nat.find hex
  obtain ⟨hn0, hlarge⟩ := Nat.find_spec hex
  refine ⟨n, ?_, hlarge⟩
  have hn2 : 2 ≤ n := by
    by_contra! h
    have hn1 : n = 1 := by omega
    have hu : (layer G n : Set G) = {1} := by ext x; simp [layer, hn1]
    change κ ≤ #(layer G n : Set G) at hlarge
    rw [hu, mk_singleton] at hlarge
    exact (one_lt_aleph0.trans hκ).not_ge hlarge
  by_contra hp
  obtain ⟨a, b, ha, hb, he⟩ := (Nat.not_prime_iff_exists_mul_eq hn2).mp hp
  have hap : 0 < a := by by_contra! hh; simp [Nat.eq_zero_of_le_zero hh] at he; omega
  have hbp : 0 < b := by by_contra! hh; simp [Nat.eq_zero_of_le_zero hh] at he; omega
  have haS : #(layer G a) < κ := lt_of_not_ge fun h ↦
    (Nat.find_min hex ha) ⟨hap, h⟩
  have hbS : #(layer G b) < κ := lt_of_not_ge fun h ↦
    (Nat.find_min hex hb) ⟨hbp, h⟩
  let f (x : layer G n) : layer G b := ⟨x.val ^ a, by
    change (x.val ^ a) ^ b = 1
    rw [← pow_mul, he]
    exact x.property⟩
  apply (not_lt_of_ge hlarge)
  apply (fiber_bound (layer G n : Set G) f (layer G a) ?_).trans_lt (mul_lt_of_lt hκ.le hbS haS)
  intro x y hxy
  change (x.val / y.val) ^ a = 1
  rw [div_pow, div_eq_one]
  exact congrArg Subtype.val hxy

end TopologyByExample.OpenProblems.Solutions.TbeOp4422
