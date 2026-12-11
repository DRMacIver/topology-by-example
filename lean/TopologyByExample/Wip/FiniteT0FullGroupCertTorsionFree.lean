/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Tactic.Group
public import TopologyByExample.Wip.FiniteT0FullGroupCertExamples

/-!
# Torsion-free presented groups

Torsion-freeness is not decided by a finite computation, so it is proved by hand for the groups
needed:

* free groups (Mathlib's `FreeGroup` has unique roots), hence every presentation with no
  relators (`Pres.torsionFree_of_rels_eq_nil`; the examples `free1`, `free2`, `free3`);
* `ℤ² = ⟨a, b | [a, b]⟩` (`Examples.freeAbelian2_torsionFree`): every element is `a ^ m * b ^ n`,
  and the two homomorphisms to `ℤ` recover `m` and `n`;
* the Klein-bottle group `⟨a, b | b a b⁻¹ a⟩` (`Examples.klein_torsionFree`): every element is
  `a ^ m * b ^ n`; the homomorphism to `ℤ` recording `n` and the action on `ℤ` by `a ↦ (· + 1)`,
  `b ↦ (-·)` recover `n` and then `m`. This is the group `ℤ ⋊ ℤ`.

Torsion-freeness is transported by injective homomorphisms (`TorsionFree.of_injective`) and so by
isomorphisms, for instance the Tietze isomorphism `Examples.kleinTietzeEquiv`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

theorem TorsionFree.of_injective {G H : Type*} [Group G] [Group H] (f : G →* H)
    (hf : Function.Injective f) (h : TorsionFree H) : TorsionFree G := fun g n hn hg =>
  hf (by rw [map_one]; exact h (f g) n hn (by rw [← map_pow, hg, map_one]))

theorem TorsionFree.of_mulEquiv {G H : Type*} [Group G] [Group H] (e : G ≃* H)
    (h : TorsionFree H) : TorsionFree G :=
  TorsionFree.of_injective e.toMonoidHom e.injective h

theorem torsionFree_freeGroup (α : Type*) : TorsionFree (FreeGroup α) := fun g n hn hg =>
  HasUniqueRoots.pow_left_injective hn (by simp only [hg, one_pow])

/-- A presentation with no relators presents a free group, which is torsion-free. -/
theorem Pres.torsionFree_of_rels_eq_nil (P : Pres) (h : P.rels = []) : TorsionFree P.Group := by
  let f : P.Group →* FreeGroup (Fin P.gens) :=
    PresentedGroup.toGroup (f := FreeGroup.of) (by
      rintro _ ⟨r, hr, rfl⟩
      simp [h] at hr)
  refine TorsionFree.of_injective f ?_ (torsionFree_freeGroup _)
  intro x y hxy
  induction x using PresentedGroup.induction_on with
  | H z =>
    induction y using PresentedGroup.induction_on with
    | H z' =>
      have hz : ∀ u, f (PresentedGroup.mk P.relSet u) = u := fun u => by
        simp only [f, PresentedGroup.toGroup, PresentedGroup.mk]
        exact congrFun (congrArg DFunLike.coe (FreeGroup.lift_of_eq_id _)) u
      rw [hz, hz] at hxy
      rw [hxy]

namespace Examples

/-! ### Free groups -/

theorem free1_torsionFree : TorsionFree free1.Group := free1.torsionFree_of_rels_eq_nil rfl

theorem free2_torsionFree : TorsionFree free2.Group := free2.torsionFree_of_rels_eq_nil rfl

theorem free3_torsionFree : TorsionFree free3.Group := free3.torsionFree_of_rels_eq_nil rfl

/-! ### `ℤ²` -/

section FreeAbelian2

local notation "Ga" => PresentedGroup.of (rels := freeAbelian2.relSet) (0 : Fin 2)
local notation "Gb" => PresentedGroup.of (rels := freeAbelian2.relSet) (1 : Fin 2)

theorem freeAbelian2_normalForm (g : freeAbelian2.Group) :
    ∃ m n : ℤ, g = Ga ^ m * Gb ^ n := by
  have hc := freeAbelian2_mul_comm
  obtain ⟨w, rfl⟩ := freeAbelian2.elem_surjective g
  refine freeAbelian2.elem_induction (Q := fun g => ∃ m n : ℤ, g = Ga ^ m * Gb ^ n)
    ⟨0, 0, by simp⟩ (fun l w ⟨m, n, hw⟩ => ?_) w
  rw [hw]
  rcases freeAbelian2.elem_letter l with ⟨s, hs | hs⟩ | hs <;> rw [hs]
  · fin_cases s
    · refine ⟨m + 1, n, ?_⟩
      change Ga * (Ga ^ m * Gb ^ n) = Ga ^ (m + 1) * Gb ^ n
      rw [← mul_assoc, ← zpow_one_add, add_comm]
    · refine ⟨m, n + 1, ?_⟩
      change Gb * (Ga ^ m * Gb ^ n) = Ga ^ m * Gb ^ (n + 1)
      rw [← mul_assoc, hc Gb, mul_assoc, ← zpow_one_add, add_comm]
  · fin_cases s
    · refine ⟨m - 1, n, ?_⟩
      change Ga⁻¹ * (Ga ^ m * Gb ^ n) = Ga ^ (m - 1) * Gb ^ n
      rw [← mul_assoc, ← zpow_neg_one, ← zpow_add, add_comm, sub_eq_add_neg]
    · refine ⟨m, n - 1, ?_⟩
      change Gb⁻¹ * (Ga ^ m * Gb ^ n) = Ga ^ m * Gb ^ (n - 1)
      rw [← mul_assoc, hc Gb⁻¹, mul_assoc, ← zpow_neg_one, ← zpow_add, add_comm,
        sub_eq_add_neg]
  · exact ⟨m, n, by rw [one_mul]⟩

/-- The second coordinate. -/
def freeAbelian2Z' : ZRep := ⟨[0, 1]⟩

theorem freeAbelian2Z'_check : freeAbelian2Z'.check freeAbelian2 = true := by decide +kernel

theorem freeAbelian2_torsionFree : TorsionFree freeAbelian2.Group := by
  intro g k hk hg
  obtain ⟨m, n, rfl⟩ := freeAbelian2_normalForm g
  have ha := congrArg (ZRep.hom freeAbelian2Z_check) hg
  have hb := congrArg (ZRep.hom freeAbelian2Z'_check) hg
  have e0 : Ga = freeAbelian2.elem [0] := freeAbelian2.of_eq_elem (0 : Fin 2)
  have e1 : Gb = freeAbelian2.elem [2] := freeAbelian2.of_eq_elem (1 : Fin 2)
  simp only [map_pow, map_mul, map_zpow, map_one, e0, e1, ZRep.hom_elem] at ha hb
  have ha' : (k : ℤ) * m = 0 := by
    have := congrArg Multiplicative.toAdd ha
    simpa [ZRep.wordWeight, ZRep.weight, freeAbelian2Z] using this
  have hb' : (k : ℤ) * n = 0 := by
    have := congrArg Multiplicative.toAdd hb
    simpa [ZRep.wordWeight, ZRep.weight, freeAbelian2Z'] using this
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk
  rw [(mul_eq_zero.1 ha').resolve_left hk', (mul_eq_zero.1 hb').resolve_left hk']
  simp

end FreeAbelian2

/-! ### The Klein-bottle group -/

section Klein

local notation "Ka" => PresentedGroup.of (rels := klein.relSet) (0 : Fin 2)
local notation "Kb" => PresentedGroup.of (rels := klein.relSet) (1 : Fin 2)

theorem klein_conj : Kb * Ka * Kb⁻¹ = Ka⁻¹ := by
  have h : klein.elem [2, 0, 3, 0] = 1 :=
    PresentedGroup.one_of_mem ⟨_, List.mem_singleton_self _, rfl⟩
  rw [show [2, 0, 3, 0] = [2 * 1] ++ [2 * 0] ++ [2 * 1 + 1] ++ [2 * 0] from rfl] at h
  simp only [Pres.elem_append, Pres.elem_gen klein (show 0 < 2 by decide),
    Pres.elem_gen klein (show 1 < 2 by decide), Pres.elem_gen_inv klein (show 1 < 2 by decide)]
    at h
  exact eq_inv_of_mul_eq_one_left h

theorem klein_conj' : Kb⁻¹ * Ka * Kb = Ka⁻¹ := by
  have h := klein_conj
  calc Kb⁻¹ * Ka * Kb = Kb⁻¹ * (Kb * Ka * Kb⁻¹)⁻¹ * Kb := by rw [h, _root_.inv_inv]
    _ = Ka⁻¹ := by group

theorem klein_normalForm (g : klein.Group) : ∃ m n : ℤ, g = Ka ^ m * Kb ^ n := by
  obtain ⟨w, rfl⟩ := klein.elem_surjective g
  refine klein.elem_induction (Q := fun g => ∃ m n : ℤ, g = Ka ^ m * Kb ^ n)
    ⟨0, 0, by simp⟩ (fun l w ⟨m, n, hw⟩ => ?_) w
  rw [hw]
  have hgen : ∀ m : ℤ, Kb * Ka ^ m = Ka ^ (-m) * Kb := fun m => by
    rw [zpow_neg, ← inv_zpow, ← klein_conj, conj_zpow]; group
  have hb := hgen m
  have hb' : Kb⁻¹ * Ka ^ m = Ka ^ (-m) * Kb⁻¹ := by
    calc Kb⁻¹ * Ka ^ m = Kb⁻¹ * (Kb * Ka ^ (-m) * Kb⁻¹) := by rw [hgen (-m), neg_neg]; group
      _ = Ka ^ (-m) * Kb⁻¹ := by group
  rcases klein.elem_letter l with ⟨s, hs | hs⟩ | hs <;> rw [hs]
  · fin_cases s
    · exact ⟨m + 1, n, by
        change Ka * (Ka ^ m * Kb ^ n) = Ka ^ (m + 1) * Kb ^ n
        rw [← mul_assoc, ← zpow_one_add, add_comm]⟩
    · exact ⟨-m, n + 1, by
        change Kb * (Ka ^ m * Kb ^ n) = Ka ^ (-m) * Kb ^ (n + 1)
        rw [← mul_assoc, hb, mul_assoc, ← zpow_one_add, add_comm]⟩
  · fin_cases s
    · exact ⟨m - 1, n, by
        change Ka⁻¹ * (Ka ^ m * Kb ^ n) = Ka ^ (m - 1) * Kb ^ n
        rw [← mul_assoc, ← zpow_neg_one, ← zpow_add, add_comm, sub_eq_add_neg]⟩
    · exact ⟨-m, n - 1, by
        change Kb⁻¹ * (Ka ^ m * Kb ^ n) = Ka ^ (-m) * Kb ^ (n - 1)
        rw [← mul_assoc, hb', mul_assoc, ← zpow_neg_one, ← zpow_add, add_comm, sub_eq_add_neg]⟩
  · exact ⟨m, n, by rw [one_mul]⟩

/-- The action of `a` (translation) and `b` (negation) on `ℤ`. -/
def kleinGens (s : Fin klein.gens) : Equiv.Perm ℤ :=
  if s.val = 0 then Equiv.addRight 1 else Equiv.neg ℤ

theorem kleinGens_rel : FreeGroup.lift kleinGens (evalWord klein.gens [2, 0, 3, 0]) = 1 := by
  have h1 : (1 : ℕ) < klein.gens := by decide
  have h0 : (0 : ℕ) < klein.gens := by decide
  rw [show [2, 0, 3, 0] = [2 * 1, 2 * 0, inv (2 * 1), 2 * 0] from rfl]
  simp only [evalWord_cons, evalWord_nil, letter_inv, letter_two_mul h1, letter_two_mul h0,
    mul_one, map_mul, map_inv, FreeGroup.lift_apply_of]
  ext x
  simp [kleinGens, Equiv.Perm.mul_apply, Equiv.Perm.inv_def]

/-- The action of the Klein-bottle group on `ℤ`: `a` translates and `b` negates. -/
def kleinAction : klein.Group →* Equiv.Perm ℤ :=
  PresentedGroup.toGroup (f := kleinGens) (by
    rintro _ ⟨r, hr, rfl⟩
    rw [show klein.rels = [[2, 0, 3, 0]] from rfl, List.mem_singleton] at hr
    subst hr
    exact kleinGens_rel)

theorem addRight_one_zpow_apply (m x : ℤ) : (Equiv.addRight (1 : ℤ) ^ m) x = x + m := by
  induction m using Int.induction_on generalizing x with
  | zero => simp
  | succ m ih => rw [zpow_add_one, Equiv.Perm.mul_apply, ih]; simp; omega
  | pred m ih =>
    rw [zpow_sub_one, Equiv.Perm.mul_apply, ih]
    simp only [Equiv.Perm.inv_def, Equiv.addRight_symm, Equiv.coe_addRight]
    omega

theorem kleinAction_apply_zero (m n : ℤ) : kleinAction (Ka ^ m * Kb ^ n) 0 = m := by
  have ha : kleinAction Ka = Equiv.addRight 1 := PresentedGroup.toGroup.of _
  have hb : kleinAction Kb = Equiv.neg ℤ := PresentedGroup.toGroup.of _
  
  rw [map_mul, map_zpow, map_zpow, ha, hb, Equiv.Perm.mul_apply,
    Equiv.Perm.zpow_apply_eq_self_of_apply_eq_self (f := Equiv.neg ℤ)
      (show Equiv.neg ℤ 0 = 0 by simp) n, addRight_one_zpow_apply, zero_add]

theorem klein_torsionFree : TorsionFree klein.Group := by
  intro g k hk hg
  obtain ⟨m, n, rfl⟩ := klein_normalForm g
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk
  -- the `b`-exponent vanishes
  have hz := congrArg (ZRep.hom kleinZ_check) hg
  have e0 : Ka = klein.elem [0] := klein.of_eq_elem (0 : Fin 2)
  have e1 : Kb = klein.elem [2] := klein.of_eq_elem (1 : Fin 2)
  simp only [map_pow, map_mul, map_zpow, map_one, e0, e1, ZRep.hom_elem] at hz
  have hn : (k : ℤ) * n = 0 := by
    have := congrArg Multiplicative.toAdd hz
    simpa [ZRep.wordWeight, ZRep.weight, kleinZ] using this
  rw [(mul_eq_zero.1 hn).resolve_left hk'] at hg ⊢
  -- then the `a`-exponent vanishes
  simp only [zpow_zero, mul_one] at hg ⊢
  rw [← zpow_natCast, ← zpow_mul] at hg
  have := kleinAction_apply_zero (m * k) 0
  rw [zpow_zero, mul_one, hg, map_one] at this
  have hm : m * k = 0 := by simpa using this.symm
  rw [(mul_eq_zero.1 hm).resolve_right hk', zpow_zero]

/-- The Klein-bottle group in the presentation `⟨x, y | x² y²⟩` is torsion-free. -/
theorem kleinXY_torsionFree : TorsionFree kleinXY.Group :=
  TorsionFree.of_mulEquiv kleinTietzeEquiv.symm klein_torsionFree

end Klein

end Examples

end TopologyByExample.GroupCert
