/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Basic
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Theorems.PromotedGroupTheoryHigman
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FullGroupCertTorsionFree
section _Consolidated_001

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
      simp only [h, List.not_mem_nil] at hr)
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
    ⟨0, 0, by simp only [Fin.isValue, zpow_ofNat, pow_zero, mul_one]⟩ (fun l w ⟨m, n, hw⟩ => ?_) w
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
    simpa only [mul_eq_zero, Int.natCast_eq_zero, ZRep.wordWeight, freeAbelian2Z, List.map_cons,
        ZRep.weight, Nat.zero_div, List.length_cons, List.length_nil, zero_add, Nat.reduceAdd,
        Order.lt_two_iff, zero_le, ↓reduceIte, Nat.zero_mod, List.getD_eq_getElem?_getD,
        getElem?_pos, List.getElem_cons_zero, Option.getD_some, List.map_nil, List.sum_cons,
        List.sum_nil, add_zero, Nat.div_self, Std.le_refl, Nat.mod_self, List.getElem_cons_succ,
        ofAdd_zero, one_zpow, mul_one, toAdd_pow, toAdd_zpow, toAdd_ofAdd, Int.zsmul_eq_mul,
        Int.nsmul_eq_mul, toAdd_one] using this
  have hb' : (k : ℤ) * n = 0 := by
    have := congrArg Multiplicative.toAdd hb
    simpa only [mul_eq_zero, Int.natCast_eq_zero, ZRep.wordWeight, freeAbelian2Z', List.map_cons,
        ZRep.weight, Nat.zero_div, List.length_cons, List.length_nil, zero_add, Nat.reduceAdd,
        Order.lt_two_iff, zero_le, ↓reduceIte, Nat.zero_mod, List.getD_eq_getElem?_getD,
        getElem?_pos, List.getElem_cons_zero, Option.getD_some, List.map_nil, List.sum_cons,
        List.sum_nil, add_zero, ofAdd_zero, one_zpow, Nat.div_self, Std.le_refl, Nat.mod_self,
        List.getElem_cons_succ, one_mul, toAdd_pow, toAdd_zpow, toAdd_ofAdd, Int.zsmul_eq_mul,
        mul_one, Int.nsmul_eq_mul, toAdd_one] using this
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk
  rw [(mul_eq_zero.1 ha').resolve_left hk', (mul_eq_zero.1 hb').resolve_left hk']
  simp only [Fin.isValue, zpow_ofNat, pow_zero, mul_one]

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
    ⟨0, 0, by simp only [Fin.isValue, zpow_ofNat, pow_zero, mul_one]⟩ (fun l w ⟨m, n, hw⟩ => ?_) w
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
  simp only [kleinGens, one_ne_zero, ↓reduceIte, Equiv.Perm.inv_def, Equiv.neg_symm,
      Equiv.Perm.mul_apply, Equiv.coe_addRight, Equiv.neg_apply, neg_add_rev, Int.reduceNeg,
      neg_add_cancel_comm, neg_neg, Equiv.Perm.coe_one, id_eq]

/-- The action of the Klein-bottle group on `ℤ`: `a` translates and `b` negates. -/
def kleinAction : klein.Group →* Equiv.Perm ℤ :=
  PresentedGroup.toGroup (f := kleinGens) (by
    rintro _ ⟨r, hr, rfl⟩
    rw [show klein.rels = [[2, 0, 3, 0]] from rfl, List.mem_singleton] at hr
    subst hr
    exact kleinGens_rel)

theorem addRight_one_zpow_apply (m x : ℤ) : (Equiv.addRight (1 : ℤ) ^ m) x = x + m := by
  induction m using Int.induction_on generalizing x with
  | zero => simp only [zpow_ofNat, pow_zero, Equiv.Perm.coe_one, id_eq, add_zero]
  | succ m ih => rw [zpow_add_one, Equiv.Perm.mul_apply, ih]; simp only [Equiv.coe_addRight]; omega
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
    simpa only [mul_eq_zero, Int.natCast_eq_zero, ZRep.wordWeight, kleinZ, List.map_cons,
        ZRep.weight, Nat.zero_div, List.length_cons, List.length_nil, zero_add, Nat.reduceAdd,
        Order.lt_two_iff, zero_le, ↓reduceIte, Nat.zero_mod, List.getD_eq_getElem?_getD,
        getElem?_pos, List.getElem_cons_zero, Option.getD_some, List.map_nil, List.sum_cons,
        List.sum_nil, add_zero, ofAdd_zero, one_zpow, Nat.div_self, Std.le_refl, Nat.mod_self,
        List.getElem_cons_succ, one_mul, toAdd_pow, toAdd_zpow, toAdd_ofAdd, Int.zsmul_eq_mul,
        mul_one, Int.nsmul_eq_mul, toAdd_one] using this
  rw [(mul_eq_zero.1 hn).resolve_left hk'] at hg ⊢
  -- then the `a`-exponent vanishes
  simp only [zpow_zero, mul_one] at hg ⊢
  rw [← zpow_natCast, ← zpow_mul] at hg
  have := kleinAction_apply_zero (m * k) 0
  rw [zpow_zero, mul_one, hg, map_one] at this
  have hm : m * k = 0 := by simpa only [mul_eq_zero, Int.natCast_eq_zero, Equiv.Perm.coe_one,
      id_eq] using this.symm
  rw [(mul_eq_zero.1 hm).resolve_right hk', zpow_zero]

/-- The Klein-bottle group in the presentation `⟨x, y | x² y²⟩` is torsion-free. -/
theorem kleinXY_torsionFree : TorsionFree kleinXY.Group :=
  TorsionFree.of_mulEquiv kleinTietzeEquiv.symm klein_torsionFree

end Klein

end Examples

end TopologyByExample.GroupCert

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FullHigmanPres
section _Consolidated_002

/-!
# Higman's group as a certificate presentation

The finite model of the presentation complex of Higman's group (`presentation` in
`tools/finite_poset_constructions.py`, recipe `higman`) uses the relators
`b a b⁻¹ a⁻¹ a⁻¹`, `c b c⁻¹ b⁻¹ b⁻¹`, `d c d⁻¹ c⁻¹ c⁻¹`, `a d a⁻¹ d⁻¹ d⁻¹`. This file writes that
presentation in the word encoding of the group certificates (`GroupCert.Pres`: the letter `2 * s`
is the generator `s` and `2 * s + 1` its inverse), identifies the group it presents with
`HigmanGroup` (`higmanPresEquiv`), and transfers the group-theoretic facts proved there:
`higmanPres.Group` is infinite, torsion-free, nonabelian and perfect.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

open TopologyByExample.GroupTheory

/-- The presentation of Higman's group used for its finite model, in the certificate encoding. -/
def higmanPres : Pres :=
  ⟨4, [[2, 0, 3, 1, 1], [4, 2, 5, 3, 3], [6, 4, 7, 5, 5], [0, 6, 1, 7, 7]]⟩

theorem higmanPres_relSet : higmanPres.relSet = Set.range higmanRelator := by
  ext y
  simp only [Pres.relSet, higmanPres, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro ⟨r, hr, rfl⟩
    rcases hr with rfl | rfl | rfl | rfl
    · exact ⟨0, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨1, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨2, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨3, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
  · rintro ⟨i, rfl⟩
    fin_cases i
    · exact ⟨_, Or.inl rfl, by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨_, Or.inr (Or.inl rfl), by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨_, Or.inr (Or.inr (Or.inl rfl)),
        by simp [evalWord, letter, higmanRelator, mul_assoc]⟩
    · exact ⟨_, Or.inr (Or.inr (Or.inr rfl)),
        by simp [evalWord, letter, higmanRelator, mul_assoc]⟩

/-- The certificate presentation presents Higman's group. -/
def higmanPresEquiv : higmanPres.Group ≃* HigmanGroup :=
  @QuotientGroup.quotientMulEquivOfEq (FreeGroup (Fin 4)) _
    (Subgroup.normalClosure higmanPres.relSet)
    (Subgroup.normalClosure (Set.range higmanRelator))
    Subgroup.normalClosure_normal Subgroup.normalClosure_normal
    (congrArg Subgroup.normalClosure higmanPres_relSet)

instance : IsMulTorsionFree higmanPres.Group :=
  higmanPresEquiv.injective.isMulTorsionFree higmanPresEquiv.toMonoidHom

/-- Torsion-freeness in the form used for fundamental groups by the certificates. -/
theorem higmanPres_torsionFree (g : higmanPres.Group) (n : ℕ) (hn : n ≠ 0) (hg : g ^ n = 1) :
    g = 1 :=
  (pow_eq_one_iff_left hn).1 hg

instance : Infinite higmanPres.Group :=
  Infinite.of_injective _ higmanPresEquiv.symm.injective

theorem higmanPres_exists_mul_ne_mul : ∃ g h : higmanPres.Group, g * h ≠ h * g := by
  obtain ⟨g, h, hgh⟩ := HigmanGroup.exists_mul_ne_mul
  refine ⟨higmanPresEquiv.symm g, higmanPresEquiv.symm h, fun he => hgh ?_⟩
  simpa only [map_mul, MulEquiv.apply_symm_apply] using congrArg higmanPresEquiv he

instance : Group.IsPerfect higmanPres.Group :=
  Group.IsPerfect.ofSurjective (f := higmanPresEquiv.symm.toMonoidHom)
    higmanPresEquiv.symm.surjective

end TopologyByExample.GroupCert

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FullPi1CertBridge
section _Consolidated_003

/-!
# The edge-path presentation of a code as a certificate presentation

For the space of a code `c` (a finite T₀ space given by bit masks) and a rooted spanning tree of
its comparability graph given as plain data (`TreeData`: a root, a parent and a depth for each
label), this file computes the edge-path presentation of the fundamental group as a
certificate presentation `GroupCert.Pres` (`edgePres`), and proves once and for all that it
presents the fundamental group:

* `edgeList c`: the strictly comparable pairs `(a, b)`, listed by `b` and then by `a`; the
  generator of the pair `(a, b)` is its position `gidx c a b` in this list;
* `edgePres c t`: generators the pairs, relators `e_ab e_bc e_ac⁻¹` for each chain `a < b < c`
  (`triangleWords`) and the tree edges (`treeWords`);
* `TreeData.tree`: the rooted tree of a tree datum that passes the Boolean check `treeCheck`;
* `edgePathMulEquiv`: `EdgePathGroup (t.tree h) ≃* (edgePres c t).Group`, from
  `PresentedGroup.equivPresentedGroup` and the equality of relator sets
  (`image_relators_eq_relSet`);
* `fundamentalGroupMulEquiv`: `FundamentalGroup c.Space (t.rootPoint h) ≃* (edgePres c t).Group`;
* `pathConnectedSpace`: a valid tree datum shows that the space is path-connected;
* `edgePres_eq_edgePresT`: for evaluation by the kernel, `edgePres` rewritten with an explicit
  list of pairs and a packed table of generator indices (`IdxTable`), each checked once.

The second part transfers the four fundamental-group coordinates of the finite-space study
(simply connected; abelian, finite and torsion-free fundamental groups) along an isomorphism
`π₁(X, x₀) ≃* G` for a path-connected space `X`, and packs them in `Pi1Values`
(`Pi1Values.agrees_of_mulEquiv`). The generated files `FiniteT0FullPi1Cert*.lean` combine these
with Tietze certificates (`GroupCert.Tietze`) to presentations whose properties are certified.

The presentation is Barmak's edge-path presentation (*Algebraic Topology of Finite Topological
Spaces and Applications*, LNM 2032, §2.4), proved in `FiniteT0FullEdgePath.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory TopologyByExample.GroupCert TopologyByExample.FinitePoset.EdgePath

namespace TopologyByExample.FinitePoset

/-- The strict order of a code, decided from the order. -/
instance Code.instDecidableLTSpace (c : Code) : DecidableLT c.Space :=
  decidableLTOfDecidableLE

namespace Pi1Cert

/-! ### Strictly comparable pairs -/

variable (c : Code)

/-- The strict order on labels, as a Boolean: `a < b` and bit `a` of the row of `b` is set. -/
def ltb (a b : ℕ) : Bool := Nat.blt a b && bit (c.row b) a

variable {c}

theorem lt_iff_ltb {x y : c.Space} : x < y ↔ ltb c x.val y.val = true := by
  simp only [ltb, Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit]
  constructor
  · intro h
    exact ⟨lt_of_le_of_ne (Code.val_le_of_le h.le) fun he ↦ h.ne (Code.Space.ext he), h.le⟩
  · rintro ⟨hv, hb⟩
    exact lt_of_le_not_ge hb fun hyx ↦ absurd (Code.val_le_of_le hyx) (not_le.mpr hv)

theorem lt_of_ltb {a b : ℕ} (h : ltb c a b = true) : a < b ∧ b < c.n := by
  simp only [ltb, Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at h
  refine ⟨h.1, ?_⟩
  by_contra hb
  rw [c.row_of_le (not_lt.mp hb), Nat.zero_testBit] at h
  exact Bool.false_ne_true h.2

/-- The point of a label in range. -/
def pt {a : ℕ} (h : a < c.n) : c.Space := ⟨a, h⟩

theorem pt_lt_pt {a b : ℕ} (h : ltb c a b = true) :
    pt ((lt_of_ltb h).1.trans (lt_of_ltb h).2) < pt (lt_of_ltb h).2 :=
  lt_iff_ltb.mpr h

variable (c)

/-- The strictly comparable pairs `(a, b)`, listed by `b` and then by `a`. -/
def edgeList : List (ℕ × ℕ) :=
  (List.range c.n).flatMap fun b ↦ ((List.range b).filter fun a ↦ ltb c a b).map (·, b)

variable {c}

theorem mem_edgeList {a b : ℕ} : (a, b) ∈ edgeList c ↔ ltb c a b = true := by
  simp only [edgeList, List.mem_flatMap, List.mem_range, List.mem_map, List.mem_filter,
    Prod.mk.injEq]
  constructor
  · rintro ⟨b', -, a', ⟨-, h⟩, rfl, rfl⟩
    exact h
  · intro h
    exact ⟨b, (lt_of_ltb h).2, a, ⟨(lt_of_ltb h).1, h⟩, rfl, rfl⟩

theorem ltb_of_mem_edgeList {e : ℕ × ℕ} (h : e ∈ edgeList c) : ltb c e.1 e.2 = true :=
  mem_edgeList.mp h

theorem nodup_edgeList : (edgeList c).Nodup := by
  refine List.nodup_flatMap.mpr ⟨fun b _ ↦ ?_, ?_⟩
  · exact (List.nodup_range.filter _).map fun a a' h ↦ (Prod.mk.inj h).1
  · refine List.nodup_range.pairwise_of_forall_ne fun b _ b' _ hne ↦ ?_
    simp only [Function.onFun, List.disjoint_left, List.mem_map]
    rintro _ ⟨a, -, rfl⟩ ⟨a', -, h⟩
    exact hne (Prod.mk.inj h).2.symm

variable (c)

/-- The generator index of the pair `(a, b)`. -/
def gidx (a b : ℕ) : ℕ := (edgeList c).idxOf (a, b)

variable {c}

theorem gidx_lt {a b : ℕ} (h : ltb c a b = true) : gidx c a b < (edgeList c).length :=
  List.idxOf_lt_length_of_mem (mem_edgeList.mpr h)

/-- The generators of the edge-path group of a code are numbered by `gidx`. -/
def edgeEquiv : Edge c.Space ≃ Fin (edgeList c).length where
  toFun e := ⟨gidx c e.val.1.val e.val.2.val, gidx_lt (lt_iff_ltb.mp e.property)⟩
  invFun i :=
    have h := ltb_of_mem_edgeList (List.getElem_mem i.isLt)
    ⟨(pt ((lt_of_ltb h).1.trans (lt_of_ltb h).2), pt (lt_of_ltb h).2), lt_iff_ltb.mpr h⟩
  left_inv e := by
    obtain ⟨⟨x, y⟩, h⟩ := e
    have hm := mem_edgeList.mpr (lt_iff_ltb.mp h)
    have := List.getElem_idxOf (List.idxOf_lt_length_of_mem hm)
    apply Subtype.ext
    simp only [gidx, pt]
    rw [Prod.ext_iff] at this ⊢
    exact ⟨Code.Space.ext this.1, Code.Space.ext this.2⟩
  right_inv i := by
    apply Fin.ext
    simp only [gidx, pt]
    exact nodup_edgeList.idxOf_getElem i i.isLt

@[simp]
theorem edgeEquiv_apply (e : Edge c.Space) :
    (edgeEquiv e : ℕ) = gidx c e.val.1.val e.val.2.val := rfl

/-! ### Tree data -/

/-- A rooted spanning tree of the comparability graph, as plain data. -/
structure TreeData where
  /-- The label of the root. -/
  root : ℕ
  /-- The parent of each label (ignored at the root). -/
  parent : List ℕ
  /-- The depth of each label. -/
  depth : List ℕ

namespace TreeData

variable (t : TreeData)

/-- The parent of a label. -/
def par (v : ℕ) : ℕ := t.parent.getD v 0

/-- The depth of a label. -/
def dep (v : ℕ) : ℕ := t.depth.getD v 0

variable (c)

/-- The condition on one label other than the root: its parent is a strictly comparable
label of smaller depth. -/
def nodeOk (v : ℕ) : Bool :=
  (ltb c (t.par v) v || ltb c v (t.par v)) && Nat.blt (t.dep (t.par v)) (t.dep v)

/-- The tree datum is valid for `c`. -/
def check : Bool :=
  Nat.blt t.root c.n && (List.range c.n).all fun v ↦ Nat.beq v t.root || t.nodeOk c v

variable {c} {t}

theorem root_lt (h : t.check c = true) : t.root < c.n := by
  simp only [check, Bool.and_eq_true, Nat.blt_eq] at h
  exact h.1

theorem nodeOk_of_check (h : t.check c = true) {v : ℕ} (hv : v < c.n) (hr : v ≠ t.root) :
    t.nodeOk c v = true := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    Nat.beq_eq] at h
  exact (h.2 v hv).resolve_left hr

theorem par_lt (h : t.check c = true) {v : ℕ} (hv : v < c.n) (hr : v ≠ t.root) :
    t.par v < c.n := by
  have := nodeOk_of_check h hv hr
  simp only [nodeOk, Bool.and_eq_true, Bool.or_eq_true] at this
  rcases this.1 with h' | h'
  · exact (lt_of_ltb h').1.trans hv
  · exact (lt_of_ltb h').2

/-- The root as a point. -/
def rootPoint (h : t.check c = true) : c.Space := ⟨t.root, root_lt h⟩

open scoped Classical in
/-- The parent function on points (the root is its own parent). -/
noncomputable def parentPoint (h : t.check c = true) (x : c.Space) : c.Space :=
  if hx : x.val = t.root then x else ⟨t.par x.val, par_lt h x.lt hx⟩

theorem parentPoint_val (h : t.check c = true) (x : c.Space) (hx : x ≠ rootPoint h) :
    (parentPoint h x).val = t.par x.val := by
  have hx' : x.val ≠ t.root := fun e ↦ hx (Code.Space.ext e)
  simp only [parentPoint, hx', ↓reduceDIte]

/-- The rooted tree of a valid tree datum. -/
noncomputable def tree (h : t.check c = true) : RootedTree (rootPoint h) where
  parent := parentPoint h
  depth x := t.dep x.val
  comparable v hv := by
    have hv' : v.val ≠ t.root := fun e ↦ hv (Code.Space.ext e)
    have := nodeOk_of_check h v.lt hv'
    simp only [nodeOk, Bool.and_eq_true, Bool.or_eq_true] at this
    rw [lt_iff_ltb, lt_iff_ltb, parentPoint_val h v hv]
    exact this.1
  depth_lt v hv := by
    have hv' : v.val ≠ t.root := fun e ↦ hv (Code.Space.ext e)
    have := nodeOk_of_check h v.lt hv'
    simp only [nodeOk, Bool.and_eq_true, Nat.blt_eq] at this
    rw [parentPoint_val h v hv]
    exact this.2

end TreeData

/-! ### The presentation -/

variable (c)

/-- The relator word `e_ab e_bz e_az⁻¹` of a chain `a < b < z`. -/
def triangleWord (a b z : ℕ) : List ℕ := [2 * gidx c a b, 2 * gidx c b z, 2 * gidx c a z + 1]

/-- The triangle relators, one for each chain `a < b < z`. -/
def triangleWords : List (List ℕ) :=
  (edgeList c).flatMap fun e ↦
    ((List.range c.n).filter fun z ↦ ltb c e.2 z).map fun z ↦ triangleWord c e.1 e.2 z

/-- The relator word of the tree edge joining `v` to its parent. -/
def treeWord (t : TreeData) (v : ℕ) : List ℕ :=
  bif ltb c (t.par v) v then [2 * gidx c (t.par v) v] else [2 * gidx c v (t.par v)]

/-- The tree relators, one for each label other than the root. -/
def treeWords (t : TreeData) : List (List ℕ) :=
  ((List.range c.n).filter fun v ↦ decide (v ≠ t.root)).map (treeWord c t)

/-- The edge-path presentation of the space of `c` with respect to the tree datum `t`. -/
def edgePres (t : TreeData) : Pres := ⟨(edgeList c).length, triangleWords c ++ treeWords c t⟩

variable {c}

theorem evalWord_gen {k i : ℕ} (hi : i < k) :
    evalWord k [2 * i] = FreeGroup.of ⟨i, hi⟩ := by
  simp only [evalWord, List.map_cons, letter_two_mul hi, List.map_nil, List.prod_cons,
      List.prod_nil, mul_one]

theorem evalWord_triple {k i j l : ℕ} (hi : i < k) (hj : j < k) (hl : l < k) :
    evalWord k [2 * i, 2 * j, 2 * l + 1] =
      FreeGroup.of ⟨i, hi⟩ * FreeGroup.of ⟨j, hj⟩ * (FreeGroup.of ⟨l, hl⟩)⁻¹ := by
  have h : 2 * l + 1 = GroupCert.inv (2 * l) := by unfold GroupCert.inv; omega
  simp [evalWord, h, letter_inv, letter_two_mul hi, letter_two_mul hj, letter_two_mul hl,
    mul_assoc]

theorem ltb_trans {a b z : ℕ} (hab : ltb c a b = true) (hbz : ltb c b z = true) :
    ltb c a z = true := by
  have h1 := pt_lt_pt hab
  have h2 := pt_lt_pt hbz
  have : pt ((lt_of_ltb hab).1.trans (lt_of_ltb hab).2) < pt (lt_of_ltb hbz).2 :=
    h1.trans (by convert h2 using 1)
  exact lt_iff_ltb.mp this

/-! ### Fast evaluation

The kernel evaluates list traversals slowly, so searching `edgeList c` for each generator index
dominates the cost of evaluating `edgePres`. A certificate instead supplies the list of pairs
and a table of indices packed into one natural number (`IdxTable`), read with shifts; the
table is checked once against the list (`IdxTable.check`), and `edgePres_eq_edgePresT` replaces
the searches by table reads. -/

/-- A table of generator indices, `width` bits per pair `(a, b)` at position `a * n + b`. -/
structure IdxTable where
  /-- The bits per entry. -/
  width : ℕ
  /-- The packed entries. -/
  bits : ℕ

/-- The entry of the pair `(a, b)` for `n` points. -/
def IdxTable.look (tb : IdxTable) (n a b : ℕ) : ℕ :=
  (tb.bits >>> (tb.width * (a * n + b))) % 2 ^ tb.width

/-- Every pair of `E` has its position as its entry, from position `i` on. -/
def IdxTable.checkFrom (tb : IdxTable) (n : ℕ) : ℕ → List (ℕ × ℕ) → Bool
  | _, [] => true
  | i, e :: es => Nat.beq (tb.look n e.1 e.2) i && tb.checkFrom n (i + 1) es

theorem IdxTable.look_of_checkFrom (tb : IdxTable) (n : ℕ) :
    ∀ (i : ℕ) (E : List (ℕ × ℕ)), tb.checkFrom n i E = true → ∀ (j : ℕ) (h : j < E.length),
      tb.look n E[j].1 E[j].2 = i + j
  | _, [], _ => by simp only [List.length_nil, not_lt_zero, IsEmpty.forall_iff, implies_true]
  | i, e :: es, h => by
    simp only [checkFrom, Bool.and_eq_true, Nat.beq_eq] at h
    intro j hj
    cases j with
    | zero => simpa only [List.getElem_cons_zero, add_zero] using h.1
    | succ j =>
      have := look_of_checkFrom tb n (i + 1) es h.2 j (by simpa using hj)
      simp only [List.getElem_cons_succ]
      omega

/-- `edgePres` with the pairs given as a list and the indices read from a table. -/
def edgePresT (c : Code) (E : List (ℕ × ℕ)) (tb : IdxTable) (t : TreeData) : Pres :=
  ⟨E.length, (E.flatMap fun e ↦ ((List.range c.n).filter fun z ↦ ltb c e.2 z).map fun z ↦
      [2 * tb.look c.n e.1 e.2, 2 * tb.look c.n e.2 z, 2 * tb.look c.n e.1 z + 1]) ++
    ((List.range c.n).filter fun v ↦ decide (v ≠ t.root)).map fun v ↦
      bif ltb c (t.par v) v then [2 * tb.look c.n (t.par v) v]
      else [2 * tb.look c.n v (t.par v)]⟩

theorem look_eq_gidx {tb : IdxTable} (htb : tb.checkFrom c.n 0 (edgeList c) = true) {a b : ℕ}
    (hab : ltb c a b = true) : tb.look c.n a b = gidx c a b := by
  have hm := mem_edgeList.mpr hab
  have hi := List.idxOf_lt_length_of_mem hm
  have := tb.look_of_checkFrom c.n 0 _ htb _ hi
  rw [List.getElem_idxOf hi, Nat.zero_add] at this
  exact this

theorem edgePres_eq_edgePresT {E : List (ℕ × ℕ)} (hE : edgeList c = E) {tb : IdxTable}
    (htb : tb.checkFrom c.n 0 E = true) {t : TreeData} (ht : t.check c = true) :
    edgePres c t = edgePresT c E tb t := by
  subst hE
  simp only [edgePres, edgePresT, triangleWords, treeWords, triangleWord]
  congr 2
  · refine List.flatMap_congr fun e he ↦ List.map_congr_left fun z hz ↦ ?_
    have hab := ltb_of_mem_edgeList he
    have hbz := (List.mem_filter.mp hz).2
    rw [look_eq_gidx htb hab, look_eq_gidx htb hbz, look_eq_gidx htb (ltb_trans hab hbz)]
  · refine List.map_congr_left fun v hv ↦ ?_
    simp only [List.mem_filter, List.mem_range, decide_eq_true_eq] at hv
    have hok := TreeData.nodeOk_of_check ht hv.1 hv.2
    simp only [TreeData.nodeOk, Bool.and_eq_true, Bool.or_eq_true] at hok
    cases hb : ltb c (t.par v) v
    · rw [look_eq_gidx htb (hok.1.resolve_left (by simp [hb]))]
      simp only [treeWord, hb, cond_eq_ite, Bool.false_eq_true, ↓reduceIte]
    · rw [look_eq_gidx htb hb]
      simp only [treeWord, hb, cond_eq_ite, ↓reduceIte]

theorem freeGroupCongr_of (e : Edge c.Space) :
    FreeGroup.freeGroupCongr edgeEquiv (FreeGroup.of e) = FreeGroup.of (edgeEquiv e) := by
  simp only [FreeGroup.freeGroupCongr_apply, FreeGroup.map.of]

theorem image_triangle (t : TreeData) (r : Triangle c.Space) :
    FreeGroup.freeGroupCongr edgeEquiv (triangleRelator r) ∈ (edgePres c t).relSet := by
  obtain ⟨⟨a, b, z⟩, hab, hbz⟩ := r
  have hab' := lt_iff_ltb.mp hab
  have hbz' := lt_iff_ltb.mp hbz
  have haz' := ltb_trans hab' hbz'
  refine ⟨triangleWord c a.val b.val z.val, List.mem_append_left _ ?_, ?_⟩
  · simp only [triangleWords, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range]
    exact ⟨(a.val, b.val), mem_edgeList.mpr hab', z.val, ⟨z.lt, hbz'⟩, rfl⟩
  · simp only [triangleRelator, map_mul, map_inv, freeGroupCongr_of]
    exact evalWord_triple (gidx_lt hab') (gidx_lt hbz') (gidx_lt haz')

theorem treeWord_eq (t : TreeData) (h : t.check c = true) (v : c.Space)
    (hv : v ≠ TreeData.rootPoint h) :
    evalWord (edgePres c t).gens (treeWord c t v.val) =
      FreeGroup.freeGroupCongr edgeEquiv (FreeGroup.of ((TreeData.tree h).edge v hv)) := by
  have hp : ((TreeData.tree h).parent v).val = t.par v.val := TreeData.parentPoint_val h v hv
  rw [freeGroupCongr_of]
  cases hb : ltb c (t.par v.val) v.val
  · have hlt : ¬ (TreeData.tree h).parent v < v := by
      rw [lt_iff_ltb, hp, hb]
      exact Bool.false_ne_true
    have hb' : ltb c v.val (t.par v.val) = true := by
      rw [← hp]
      exact lt_iff_ltb.mp (((TreeData.tree h).comparable v hv).resolve_left hlt)
    simp only [RootedTree.edge, hlt, ↓reduceDIte, treeWord, hb, Bool.cond_false]
    refine (evalWord_gen (k := (edgeList c).length) (gidx_lt hb')).trans ?_
    congr 1
    apply Fin.ext
    simp only [edgeEquiv_apply, hp]
  · have hlt : (TreeData.tree h).parent v < v := by
      rw [lt_iff_ltb, hp, hb]
    simp only [RootedTree.edge, hlt, ↓reduceDIte, treeWord, hb, Bool.cond_true]
    refine (evalWord_gen (k := (edgeList c).length) (gidx_lt hb)).trans ?_
    congr 1
    apply Fin.ext
    simp only [edgeEquiv_apply, hp]

theorem image_relators_eq_relSet (t : TreeData) (h : t.check c = true) :
    FreeGroup.freeGroupCongr edgeEquiv '' (TreeData.tree h).relators =
      (edgePres c t).relSet := by
  ext x
  constructor
  · rintro ⟨_, ⟨r | ⟨v, hv⟩, rfl⟩, rfl⟩
    · exact image_triangle t r
    · refine ⟨treeWord c t v.val, List.mem_append_right _ ?_, treeWord_eq t h v hv⟩
      simp only [treeWords, List.mem_map, List.mem_filter, List.mem_range, decide_eq_true_eq]
      exact ⟨v.val, ⟨v.lt, fun e ↦ hv (Code.Space.ext e)⟩, rfl⟩
  · rintro ⟨w, hw, rfl⟩
    rcases List.mem_append.mp hw with hw | hw
    · simp only [triangleWords, List.mem_flatMap, List.mem_map, List.mem_filter,
        List.mem_range] at hw
      obtain ⟨⟨a, b⟩, he, z, ⟨hz, hbz⟩, rfl⟩ := hw
      have hab := mem_edgeList.mp he
      have hab' := pt_lt_pt hab
      have hbz' := pt_lt_pt hbz
      let tr : Triangle c.Space := ⟨(pt ((lt_of_ltb hab).1.trans (lt_of_ltb hab).2),
        pt (lt_of_ltb hab).2, pt hz), hab', by convert hbz' using 1⟩
      refine ⟨triangleRelator tr, ⟨.inl tr, rfl⟩, ?_⟩
      simp only [triangleRelator, map_mul, map_inv, freeGroupCongr_of]
      exact (evalWord_triple _ _ _).symm
    · simp only [treeWords, List.mem_map, List.mem_filter, List.mem_range,
        decide_eq_true_eq] at hw
      obtain ⟨v, ⟨hv, hr⟩, rfl⟩ := hw
      have hv' : (pt hv : c.Space) ≠ TreeData.rootPoint h := fun e ↦
        hr (congrArg Code.Space.val e)
      exact ⟨_, ⟨.inr ⟨pt hv, hv'⟩, rfl⟩, (treeWord_eq t h (pt hv) hv').symm⟩

/-- **The edge-path group of a code is the certificate presentation.** -/
noncomputable def edgePathMulEquiv (t : TreeData) (h : t.check c = true) :
    EdgePathGroup (TreeData.tree h) ≃* (edgePres c t).Group :=
  (PresentedGroup.equivPresentedGroup _ edgeEquiv).trans
    (@QuotientGroup.quotientMulEquivOfEq _ _ _ _ Subgroup.normalClosure_normal
      Subgroup.normalClosure_normal (congrArg Subgroup.normalClosure
        (image_relators_eq_relSet t h)))

/-- **The fundamental group of a code**, at the root of a valid tree datum, is presented by
`edgePres`. -/
noncomputable def fundamentalGroupMulEquiv (t : TreeData) (h : t.check c = true) :
    FundamentalGroup c.Space (TreeData.rootPoint h) ≃* (edgePres c t).Group :=
  (EdgePath.fundamentalGroupMulEquiv (TreeData.tree h)).trans (edgePathMulEquiv t h)

/-- A valid tree datum shows that the space of a code is path-connected. -/
theorem pathConnectedSpace (t : TreeData) (h : t.check c = true) : PathConnectedSpace c.Space := by
  have hj : ∀ v : c.Space, Joined (TreeData.rootPoint h) v := by
    intro v
    have r : Path.Homotopic.Quotient (TreeData.rootPoint h) v := (TreeData.tree h).route v
    induction r using Quotient.inductionOn with
    | h p => exact ⟨p⟩
  exact ⟨⟨TreeData.rootPoint h⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩

/-! ### Transfer of the fundamental-group coordinates -/

section Transfer

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x₀ : X} {G : Type*}
  [Group G] (e : FundamentalGroup X x₀ ≃* G)

include e

/-- The fundamental group at any point, through the given isomorphism. -/
noncomputable def mulEquivAt (x : X) : FundamentalGroup X x ≃* G :=
  (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x x₀).trans e

theorem simplyConnectedSpace_iff_of_mulEquiv : SimplyConnectedSpace X ↔ Subsingleton G := by
  constructor
  · intro _
    exact e.symm.injective.subsingleton
  · intro _
    rw [simply_connected_iff_loops_nullhomotopic]
    refine ⟨inferInstance, fun x γ ↦ ?_⟩
    have : Subsingleton (FundamentalGroup X x) := (mulEquivAt e x).injective.subsingleton
    have h1 : FundamentalGroup.fromPath ⟦γ⟧ = (1 : FundamentalGroup X x) :=
      Subsingleton.elim _ _
    exact Quotient.exact (congrArg FundamentalGroup.toPath h1)

theorem abelianFundamentalGroupSpace_iff_of_mulEquiv :
    AbelianFundamentalGroupSpace X ↔ ∀ a b : G, a * b = b * a := by
  constructor
  · intro ⟨h⟩ a b
    apply e.symm.injective
    simp only [map_mul]
    exact h x₀ _ _
  · intro h
    refine ⟨fun x a b ↦ (mulEquivAt e x).injective ?_⟩
    simp only [map_mul]
    exact h _ _

theorem finiteFundamentalGroupSpace_iff_of_mulEquiv :
    FiniteFundamentalGroupSpace X ↔ Finite G := by
  constructor
  · intro ⟨h⟩
    have := h x₀
    exact Finite.of_equiv _ e.toEquiv
  · intro _
    exact ⟨fun x ↦ Finite.of_equiv _ (mulEquivAt e x).toEquiv.symm⟩

theorem torsionFreeFundamentalGroupSpace_iff_of_mulEquiv :
    TorsionFreeFundamentalGroupSpace X ↔ TorsionFree G := by
  constructor
  · intro ⟨h⟩
    exact TorsionFree.of_mulEquiv e.symm (h x₀)
  · intro h
    exact ⟨fun x ↦ TorsionFree.of_mulEquiv (mulEquivAt e x) h⟩

end Transfer

/-! ### Helpers for certificates -/

/-- Equal presentations present isomorphic groups. -/
def _root_.TopologyByExample.GroupCert.Pres.congrMulEquiv {P Q : Pres} (h : P = Q) :
    P.Group ≃* Q.Group :=
  h ▸ MulEquiv.refl P.Group

theorem _root_.TopologyByExample.GroupCert.Pres.eq_of_gens_rels {P Q : Pres}
    (h₁ : P.gens = Q.gens) (h₂ : P.rels = Q.rels) : P = Q := by
  cases P
  cases Q
  simp_all

/-- Split a list into chunks of sixteen (the format of derivation tables). -/
def chunk16 {α : Type*} : ℕ → List α → List (List α)
  | 0, _ => []
  | n + 1, l => if l.isEmpty then [] else l.take 16 :: chunk16 n (l.drop 16)

/-- The derivation with no lemmas: its table holds the relators only. -/
def _root_.TopologyByExample.GroupCert.Derivation.ofRels (P : Pres) : Derivation :=
  ⟨chunk16 P.rels.length P.rels, []⟩

section GroupFacts

variable {G : Type*}

theorem not_subsingleton_of_infinite (h : Infinite G) : ¬ Subsingleton G := fun _ ↦
  not_finite G

theorem not_subsingleton_of_ne {a b : G} (h : a ≠ b) : ¬ Subsingleton G := fun hs ↦
  h (hs.elim a b)

theorem not_subsingleton_of_card {n : ℕ} (h : Nat.card G = n) (hn : 1 < n) :
    ¬ Subsingleton G := fun _ ↦ by
  obtain ⟨⟨x⟩, -⟩ := Nat.card_pos_iff.mp (show 0 < Nat.card G by omega)
  have : Unique G := uniqueOfSubsingleton x
  rw [Nat.card_unique] at h
  omega

theorem not_finite_of_infinite (h : Infinite G) : ¬ Finite G := fun _ ↦ not_finite G

theorem not_comm_of_ne [Group G] {a b : G} (h : a * b ≠ b * a) : ¬ ∀ x y : G, x * y = y * x :=
  fun hc ↦ h (hc a b)

theorem not_comm_of_exists [Group G] (h : ∃ a b : G, a * b ≠ b * a) : ¬ ∀ x y : G, x * y = y * x :=
  fun hc ↦ by
    obtain ⟨a, b, hab⟩ := h
    exact hab (hc a b)

theorem comm_of_subsingleton [Group G] (h : Subsingleton G) (x y : G) : x * y = y * x := h.elim _ _

theorem finite_of_subsingleton (h : Subsingleton G) : Finite G := Finite.of_subsingleton

theorem torsionFree_of_subsingleton [Group G] (h : Subsingleton G) : TorsionFree G :=
  fun _ _ _ _ ↦ h.elim _ _

end GroupFacts

/-- Truth values of the four fundamental-group coordinates. -/
structure Pi1Values where
  /-- Simply connected. -/
  simplyConnected : Bool
  /-- Abelian fundamental groups. -/
  abelianFundamentalGroup : Bool
  /-- Finite fundamental groups. -/
  finiteFundamentalGroup : Bool
  /-- Torsion-free fundamental groups. -/
  torsionFreeFundamentalGroup : Bool

/-- The values agree with the four fundamental-group coordinates of `Y`. -/
structure Pi1Values.Agrees (v : Pi1Values) (Y : Type*) [TopologicalSpace Y] : Prop where
  simplyConnected : SimplyConnectedSpace Y ↔ v.simplyConnected = true
  abelianFundamentalGroup : AbelianFundamentalGroupSpace Y ↔ v.abelianFundamentalGroup = true
  finiteFundamentalGroup : FiniteFundamentalGroupSpace Y ↔ v.finiteFundamentalGroup = true
  torsionFreeFundamentalGroup :
    TorsionFreeFundamentalGroupSpace Y ↔ v.torsionFreeFundamentalGroup = true

/-- The four values of a path-connected space from facts about a group isomorphic to its
fundamental group. Each fact is given as a proof of the property or of its negation,
according to the value. -/
theorem Pi1Values.agrees_of_mulEquiv {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    {x₀ : X} {G : Type*} [Group G] (e : FundamentalGroup X x₀ ≃* G) (v : Pi1Values)
    (hsc : Subsingleton G ↔ v.simplyConnected = true)
    (hab : (∀ a b : G, a * b = b * a) ↔ v.abelianFundamentalGroup = true)
    (hfin : Finite G ↔ v.finiteFundamentalGroup = true)
    (htf : TorsionFree G ↔ v.torsionFreeFundamentalGroup = true) : v.Agrees X where
  simplyConnected := (simplyConnectedSpace_iff_of_mulEquiv e).trans hsc
  abelianFundamentalGroup := (abelianFundamentalGroupSpace_iff_of_mulEquiv e).trans hab
  finiteFundamentalGroup := (finiteFundamentalGroupSpace_iff_of_mulEquiv e).trans hfin
  torsionFreeFundamentalGroup := (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans htf

end Pi1Cert

end TopologyByExample.FinitePoset

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FullFPPModelsCirclePi1
section _Consolidated_004

/-!
# The fundamental group of an eleven-point finite model of the circle with the fixed-point property

Generated by `tools/finite_t0_pi1_certificates.py`; do not edit by hand.

The space is the code `fppCircleElevenCode` (11 points), the core of the model. Its fundamental
group is computed from the edge-path presentation `fppCircleElevenEdge` (`Pi1Cert.edgePres`, 29
generators and 28 relators) with the BFS spanning tree `fppCircleElevenTree`; a derivation
`fppCircleElevenDeriv` (43 lemmas) and a Tietze certificate `fppCircleElevenTietze` identify it with
`free1` (an existing certificate presentation), all checked by `decide +kernel`. The four
fundamental-group coordinates are recorded in `fppCircleEleven_pi1Values`: simply connected: false,
abelian π₁: true, finite π₁: false, torsion-free π₁: true.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

/-- The space: an eleven-point finite model of the circle with the fixed-point property. -/
def fppCircleElevenCode : Code :=
  ⟨[
    1, 2, 4, 8, 21, 41, 70, 138, 383, 703, 1247], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `fppCircleElevenCode`. -/
def fppCircleElevenTree : TreeData :=
  ⟨0,
  [
    0, 8, 4, 5, 0, 0, 8, 9, 0, 0, 0],
  [
    0, 2, 2, 2, 1, 1, 2, 2, 1, 1, 1]⟩

theorem fppCircleElevenTree_check : fppCircleElevenTree.check fppCircleElevenCode = true := by
    decide +kernel

/-- The strictly comparable pairs of `fppCircleElevenCode`. -/
def fppCircleElevenPairs : List (ℕ × ℕ) :=
  [
    (0, 4), (2, 4), (0, 5), (3, 5), (1, 6), (2, 6), (1, 7), (3, 7), (0, 8), (1, 8), (2, 8), (3, 8),
    (4, 8), (5, 8), (6, 8), (0, 9), (1, 9), (2, 9), (3, 9), (4, 9), (5, 9), (7, 9), (0, 10),
    (1, 10), (2, 10), (3, 10), (4, 10), (6, 10), (7, 10)]

theorem fppCircleElevenPairs_eq : edgeList fppCircleElevenCode = fppCircleElevenPairs := by
    decide +kernel

/-- The generator indices of `fppCircleElevenPairs`, packed. -/
def fppCircleElevenIndex : IdxTable :=
  ⟨5, ofChunks [
      25306359692001280, 51696784900096, 13835058160685043716, 214525696, 7493989779944941248,
      12697899149371113492, 64528138410917889]⟩

theorem fppCircleElevenIndex_check : fppCircleElevenIndex.checkFrom fppCircleElevenCode.n 0
    fppCircleElevenPairs = true := by
  decide +kernel

/-- The edge-path presentation of `fppCircleElevenCode`. -/
def fppCircleElevenEdge : Pres :=
  ⟨29, [
    [0, 24, 17], [0, 38, 31], [0, 52, 45], [2, 24, 21], [2, 38, 35], [2, 52, 49], [4, 26, 17],
    [4, 40, 31], [6, 26, 23], [6, 40, 37], [8, 28, 19], [8, 54, 47], [10, 28, 21], [10, 54, 49],
    [12, 42, 33], [12, 56, 47], [14, 42, 37], [14, 56, 51], [18], [2], [6], [0], [4], [28], [42],
    [16], [30], [44]]⟩

theorem fppCircleElevenEdge_eq : edgePres fppCircleElevenCode fppCircleElevenTree =
    fppCircleElevenEdge := by
  rw [edgePres_eq_edgePresT fppCircleElevenPairs_eq fppCircleElevenIndex_check
    fppCircleElevenTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

/-- A derivation over `fppCircleElevenEdge`. -/
def fppCircleElevenDeriv : Derivation :=
  ⟨[
    [
      [0, 24, 17], [0, 38, 31], [0, 52, 45], [2, 24, 21], [2, 38, 35], [2, 52, 49], [4, 26, 17],
      [4, 40, 31], [6, 26, 23], [6, 40, 37], [8, 28, 19], [8, 54, 47], [10, 28, 21], [10, 54, 49],
      [12, 42, 33], [12, 56, 47]],
    [
      [14, 42, 37], [14, 56, 51], [18], [2], [6], [0], [4], [28], [42], [16], [30], [44], [8, 28],
      [24, 21], [38, 35], [52, 49]],
    [
      [26, 23], [40, 37], [24, 17], [38, 31], [52, 45], [26, 17], [40, 31], [8], [10, 21],
      [54, 47], [12, 33], [14, 37], [24], [26], [21], [20]],
    [
      [10], [23], [22], [54, 49], [38], [40], [35], [34], [37], [36], [14], [56, 51], [52], [49],
      [48], [54]],
    [
      [47], [46], [12, 56], [32, 13], [56, 12], [13, 51], [50, 12]]],
  [
    [⟨[8, 28, 19], 18, false⟩, ⟨[], 10, false⟩], [⟨[], 19, true⟩, ⟨[], 3, false⟩],
    [⟨[], 19, true⟩, ⟨[], 4, false⟩], [⟨[], 19, true⟩, ⟨[], 5, false⟩],
    [⟨[], 20, true⟩, ⟨[], 8, false⟩], [⟨[], 20, true⟩, ⟨[], 9, false⟩],
    [⟨[], 21, true⟩, ⟨[], 0, false⟩], [⟨[], 21, true⟩, ⟨[], 1, false⟩],
    [⟨[], 21, true⟩, ⟨[], 2, false⟩], [⟨[], 22, true⟩, ⟨[], 6, false⟩],
    [⟨[], 22, true⟩, ⟨[], 7, false⟩], [⟨[8], 23, true⟩, ⟨[], 28, false⟩],
    [⟨[10], 23, true⟩, ⟨[], 12, false⟩], [⟨[], 39, true⟩, ⟨[], 11, false⟩],
    [⟨[12], 24, true⟩, ⟨[], 14, false⟩], [⟨[14], 24, true⟩, ⟨[], 16, false⟩],
    [⟨[24, 17], 25, false⟩, ⟨[], 34, false⟩], [⟨[26, 17], 25, false⟩, ⟨[], 37, false⟩],
    [⟨[], 44, true⟩, ⟨[], 29, false⟩], [⟨[], 46, true⟩], [⟨[10, 21], 47, false⟩, ⟨[], 40, false⟩],
    [⟨[], 45, true⟩, ⟨[], 32, false⟩], [⟨[], 49, true⟩], [⟨[], 48, true⟩, ⟨[], 13, false⟩],
    [⟨[38, 31], 26, false⟩, ⟨[], 35, false⟩], [⟨[40, 31], 26, false⟩, ⟨[], 38, false⟩],
    [⟨[], 52, true⟩, ⟨[], 30, false⟩], [⟨[], 54, true⟩], [⟨[], 53, true⟩, ⟨[], 33, false⟩],
    [⟨[], 56, true⟩], [⟨[14, 37], 57, false⟩, ⟨[], 43, false⟩], [⟨[], 58, true⟩, ⟨[], 17, false⟩],
    [⟨[52, 45], 27, false⟩, ⟨[], 36, false⟩], [⟨[], 60, true⟩, ⟨[], 31, false⟩], [⟨[], 61, true⟩],
    [⟨[54, 49], 62, false⟩, ⟨[], 51, false⟩], [⟨[], 63, true⟩, ⟨[], 41, false⟩], [⟨[], 64, true⟩],
    [⟨[12, 56, 47], 65, false⟩, ⟨[], 15, false⟩], [⟨[], 42, true⟩], [⟨[13], 66, false⟩],
    [⟨[], 68, true⟩, ⟨[], 59, false⟩], [⟨[], 69, true⟩]]⟩

theorem fppCircleElevenDeriv_check : fppCircleElevenDeriv.check fppCircleElevenEdge = true := by
    decide +kernel

theorem fppCircleElevenTargetDeriv_check : (Derivation.ofRels free1).check free1 = true := by
  decide +kernel

/-- A Tietze isomorphism from `fppCircleElevenEdge` to `free1`. -/
def fppCircleElevenTietze : Tietze :=
  ⟨[
    [], [], [], [], [], [], [0], [], [], [], [], [], [], [], [], [], [0], [], [], [], [], [], [],
    [], [], [1], [], [], [1]],
  [
    [12]],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], []],
  [],
  [
    [⟨[], 21, true⟩], [⟨[], 19, true⟩], [⟨[], 22, true⟩], [⟨[], 20, true⟩], [⟨[], 39, true⟩],
    [⟨[], 48, true⟩], [], [⟨[], 58, true⟩], [⟨[], 25, true⟩], [⟨[], 18, true⟩], [⟨[], 47, true⟩],
    [⟨[], 50, true⟩], [⟨[], 44, true⟩], [⟨[], 45, true⟩], [⟨[], 23, true⟩], [⟨[], 26, true⟩],
    [⟨[], 67, true⟩], [⟨[], 55, true⟩], [⟨[], 57, true⟩], [⟨[], 52, true⟩], [⟨[], 53, true⟩],
    [⟨[], 24, true⟩], [⟨[], 27, true⟩], [⟨[], 65, true⟩], [⟨[], 62, true⟩], [⟨[], 70, true⟩],
    [⟨[], 60, true⟩], [⟨[], 63, true⟩], [⟨[], 68, true⟩]],
  [
    []]⟩

theorem fppCircleElevenTietze_check :
    fppCircleElevenTietze.check fppCircleElevenEdge free1 fppCircleElevenDeriv (Derivation.ofRels
      free1) = true := by
  decide +kernel

/-- The space of `fppCircleElevenCode` is path-connected. -/
theorem fppCircleEleven_pathConnectedSpace : PathConnectedSpace fppCircleElevenCode.Space :=
  pathConnectedSpace fppCircleElevenTree fppCircleElevenTree_check

/-- The fundamental group of `fppCircleElevenCode` is presented by `free1`. -/
noncomputable def fppCircleElevenPi1 :
    FundamentalGroup fppCircleElevenCode.Space (fppCircleElevenTree.rootPoint
      fppCircleElevenTree_check) ≃* free1.Group :=
  (fundamentalGroupMulEquiv fppCircleElevenTree fppCircleElevenTree_check).trans <|
    (Pres.congrMulEquiv fppCircleElevenEdge_eq).trans <|
      Tietze.mulEquiv fppCircleElevenDeriv_check fppCircleElevenTargetDeriv_check
        fppCircleElevenTietze_check

/-- The four fundamental-group coordinates of `fppCircleElevenCode`. -/
theorem fppCircleEleven_pi1Values : (⟨false, true, false,
    true⟩ : Pi1Values).Agrees fppCircleElevenCode.Space :=
  haveI := fppCircleEleven_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv fppCircleElevenPi1 _
    (iff_of_false (not_subsingleton_of_infinite free1_infinite) Bool.false_ne_true)
    (iff_of_true (mul_comm_of_abelianCheck fppCircleElevenTargetDeriv_check (cl := []) (by
      decide +kernel)) rfl)
    (iff_of_false (not_finite_of_infinite free1_infinite) Bool.false_ne_true)
    (iff_of_true (free1_torsionFree) rfl)

end TopologyByExample.FinitePoset.Pi1Cert.Examples

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FullPi1CertCircle
section _Consolidated_005

/-!
# The fundamental group of the four-point circle (pseudocircle)

Generated by `tools/finite_t0_pi1_certificates.py`; do not edit by hand.

The space is the code `circle4Code` (4 points), the core of the model. Its fundamental group is
computed from the edge-path presentation `circle4Edge` (`Pi1Cert.edgePres`, 4 generators and 3
relators) with the BFS spanning tree `circle4Tree`; a derivation `circle4Deriv` (0 lemmas) and a
Tietze certificate `circle4Tietze` identify it with `free1` (an existing certificate presentation),
all checked by `decide +kernel`. The four fundamental-group coordinates are recorded in
`circle4_pi1Values`: simply connected: false, abelian π₁: true, finite π₁: false, torsion-free π₁:
true.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

/-- The space: the four-point circle (pseudocircle). -/
def circle4Code : Code :=
  ⟨[
    1, 2, 7, 11], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `circle4Code`. -/
def circle4Tree : TreeData :=
  ⟨0,
  [
    0, 2, 0, 0],
  [
    0, 2, 1, 1]⟩

theorem circle4Tree_check : circle4Tree.check circle4Code = true := by decide +kernel

/-- The strictly comparable pairs of `circle4Code`. -/
def circle4Pairs : List (ℕ × ℕ) :=
  [
    (0, 2), (1, 2), (0, 3), (1, 3)]

theorem circle4Pairs_eq : edgeList circle4Code = circle4Pairs := by decide +kernel

/-- The generator indices of `circle4Pairs`, packed. -/
def circle4Index : IdxTable :=
  ⟨3, 6554624⟩

theorem circle4Index_check : circle4Index.checkFrom circle4Code.n 0 circle4Pairs = true := by
  decide +kernel

/-- The edge-path presentation of `circle4Code`. -/
def circle4Edge : Pres :=
  ⟨4, [
    [2], [0], [4]]⟩

theorem circle4Edge_eq : edgePres circle4Code circle4Tree = circle4Edge := by
  rw [edgePres_eq_edgePresT circle4Pairs_eq circle4Index_check circle4Tree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

/-- A derivation over `circle4Edge`. -/
def circle4Deriv : Derivation :=
  ⟨[
    [
      [2], [0], [4]]],
  []⟩

theorem circle4Deriv_check : circle4Deriv.check circle4Edge = true := by decide +kernel

theorem circle4TargetDeriv_check : (Derivation.ofRels free1).check free1 = true := by
  decide +kernel

/-- A Tietze isomorphism from `circle4Edge` to `free1`. -/
def circle4Tietze : Tietze :=
  ⟨[
    [], [], [], [0]],
  [
    [6]],
  [
    [], [], []],
  [],
  [
    [⟨[], 1, true⟩], [⟨[], 0, true⟩], [⟨[], 2, true⟩], []],
  [
    []]⟩

theorem circle4Tietze_check :
    circle4Tietze.check circle4Edge free1 circle4Deriv (Derivation.ofRels free1) = true := by
  decide +kernel

/-- The space of `circle4Code` is path-connected. -/
theorem circle4_pathConnectedSpace : PathConnectedSpace circle4Code.Space :=
  pathConnectedSpace circle4Tree circle4Tree_check

/-- The fundamental group of `circle4Code` is presented by `free1`. -/
noncomputable def circle4Pi1 :
    FundamentalGroup circle4Code.Space (circle4Tree.rootPoint circle4Tree_check) ≃* free1.Group :=
  (fundamentalGroupMulEquiv circle4Tree circle4Tree_check).trans <|
    (Pres.congrMulEquiv circle4Edge_eq).trans <|
      Tietze.mulEquiv circle4Deriv_check circle4TargetDeriv_check circle4Tietze_check

/-- The four fundamental-group coordinates of `circle4Code`. -/
theorem circle4_pi1Values : (⟨false, true, false, true⟩ : Pi1Values).Agrees circle4Code.Space :=
  haveI := circle4_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv circle4Pi1 _
    (iff_of_false (not_subsingleton_of_infinite free1_infinite) Bool.false_ne_true)
    (iff_of_true (mul_comm_of_abelianCheck circle4TargetDeriv_check (cl := []) (by decide +kernel))
      rfl)
    (iff_of_false (not_finite_of_infinite free1_infinite) Bool.false_ne_true)
    (iff_of_true (free1_torsionFree) rfl)

end TopologyByExample.FinitePoset.Pi1Cert.Examples

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FullPi1CertIcosahedral
section _Consolidated_006

/-!
# The fundamental group of the finite model of the presentation complex of `⟨r,
    s | r² = s³ = (s⁻¹ r)⁵⟩` (binary icosahedral group)

Generated by `tools/finite_t0_pi1_certificates.py`; do not edit by hand.

The space is the code `icosahedralCode` (77 points), the core of the model. Its fundamental group is
computed from the edge-path presentation `icosahedralEdge` (`Pi1Cert.edgePres`, 314 generators and
314 relators) with the BFS spanning tree `icosahedralTree`; a derivation `icosahedralDeriv` (659
lemmas) and a Tietze certificate `icosahedralTietze` identify it with `icosahedralPres` (defined
below), all checked by `decide +kernel`. The four fundamental-group coordinates are recorded in
`icosahedral_pi1Values`: simply connected: false, abelian π₁: false, finite π₁: true, torsion-free
π₁: false.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

/-- The target presentation `icosahedralPres`. -/
def icosahedralPres : Pres := ⟨2, [[0, 0, 3, 3, 3], [0, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2]]⟩

/-- A derivation for `icosahedralPres`. -/
def icosahedralPresDeriv : Derivation :=
  ⟨[
    [
      [0, 0, 3, 3, 3], [0, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2], [0, 3, 3, 3, 0], [3, 3, 3, 0, 0],
      [2, 1, 1, 2, 2], [1, 1, 2, 2, 2], [3, 1, 1, 2, 0, 0], [1, 2, 2, 2, 1], [3, 3, 0, 0, 3],
      [0, 0, 3, 3, 3], [2, 2, 1, 1, 2], [1, 2, 0, 0, 3, 1], [2, 2, 2, 1, 1], [3, 0, 0, 3, 3],
      [1, 3, 0, 0, 2, 1], [2, 0, 0, 3, 1, 1]],
    [
      [3, 3, 1, 2, 2, 2, 0, 3], [0, 0, 2, 1, 1, 3], [3, 0, 2, 2, 2, 1, 3, 3],
      [1, 1, 3, 1, 2, 2, 2, 0, 2], [0, 2, 1, 3, 3, 3, 0, 3, 0], [2, 2, 0, 2, 1, 1, 3, 1, 2],
      [0, 3, 1, 3, 3, 3, 0, 2, 0], [2, 2, 0, 3, 1, 1, 2, 1, 2], [0, 0, 2, 0, 3, 3, 3, 1, 3],
      [3, 3, 1, 3, 1, 2, 2, 2, 0, 2, 0, 3], [3, 0, 2, 0, 2, 2, 2, 1, 3, 1, 3, 3],
      [0, 2, 1, 2, 1, 3, 3, 3, 0, 3, 0, 3, 0], [0, 3, 1, 2, 1, 3, 3, 3, 0, 3, 0, 2, 0],
      [2, 2, 0, 2, 0, 2, 1, 1, 3, 1, 3, 1, 2], [2, 2, 0, 2, 0, 3, 1, 1, 2, 1, 3, 1, 2],
      [0, 2, 1, 3, 1, 3, 3, 3, 0, 2, 0, 3, 0]],
    [
      [0, 0, 2, 0, 2, 2, 0, 3, 3, 3, 1, 3, 3, 1, 3],
      [0, 3, 1, 2, 1, 3, 1, 3, 3, 3, 0, 2, 0, 3, 0, 2, 0],
      [2, 2, 0, 2, 0, 3, 0, 2, 1, 1, 3, 1, 2, 1, 3, 1, 2],
      [0, 3, 1, 2, 1, 2, 1, 3, 3, 3, 0, 3, 0, 3, 0, 2, 0],
      [0, 2, 1, 3, 1, 2, 1, 3, 3, 3, 0, 3, 0, 2, 0, 3, 0],
      [0, 3, 1, 3, 1, 2, 1, 3, 3, 3, 0, 3, 0, 2, 0, 2, 0],
      [0, 2, 1, 3, 1, 2, 1, 3, 1, 3, 3, 3, 0, 2, 0, 3, 0, 2, 0, 3, 0],
      [0, 3, 1, 3, 1, 2, 1, 2, 1, 3, 3, 3, 0, 3, 0, 3, 0, 2, 0, 2, 0],
      [0, 2, 1, 2, 1, 2, 1, 2, 1, 2], [0, 2, 1, 2, 1, 2, 1, 2, 1, 2],
      [0, 2, 1, 2, 1, 2, 1, 2, 1, 2], [2, 1, 2, 1, 2, 0, 2, 1, 2, 1],
      [0, 2, 1, 2, 1, 3, 3, 0, 2, 1, 2], [0, 3, 1, 2, 1, 2, 1, 3, 3, 0, 2, 0, 3, 0],
      [0, 3, 1, 3, 1, 2, 1, 2, 1, 3, 3, 0, 2, 0, 3, 0, 2, 0], [3, 0, 3, 0, 3, 0, 3, 0, 3, 1]],
    [
      [2, 0, 2, 1, 2, 1, 2, 1, 2, 1], [3, 0, 3, 1, 3, 0, 3, 0, 3, 0],
      [0, 2, 0, 2, 1, 3, 3, 1, 2, 1, 2], [2, 2, 0, 3, 0, 3, 0, 3, 1, 3, 1],
      [2, 0, 3, 0, 3, 0, 3, 1, 3, 1, 2], [2, 1, 2, 1, 3, 3, 0, 2, 0, 2, 1],
      [0, 3, 0, 3, 1, 2, 2, 0, 3, 1, 3], [2, 0, 3, 0, 3, 1, 3, 0, 3, 1, 2],
      [0, 2, 1, 2, 1, 3, 3, 0, 2, 1, 2], [3, 0, 2, 1, 2, 1, 2, 0, 2, 1, 3],
      [0, 3, 0, 3, 0, 2, 2, 1, 3, 1, 3], [0, 2, 2, 0, 3, 0, 3, 1, 3, 1, 3],
      [1, 2, 1, 3, 3, 1, 2, 0, 2, 0, 2], [3, 1, 2, 1, 2, 1, 2, 0, 2, 0, 3],
      [0, 3, 1, 3, 1, 3, 0, 2, 2, 0, 3], [3, 0, 2, 0, 2, 1, 2, 1, 2, 1, 3]],
    [
      [3, 0, 2, 0, 2, 0, 2, 1, 3, 3, 1, 3], [0, 3, 1, 3, 1, 2, 2, 0, 3, 0, 3],
      [2, 0, 3, 1, 3, 1, 3, 0, 3, 0, 2], [3, 1, 2, 1, 3, 3, 0, 2, 0, 2, 0, 3],
      [0, 2, 0, 2, 0, 3, 1, 1, 3, 1, 2, 1, 2], [0, 2, 1, 3, 1, 3, 1, 3, 0, 3, 0, 2, 0],
      [2, 1, 3, 1, 3, 1, 3, 0, 2, 2, 0, 2], [3, 0, 3, 1, 2, 1, 3, 1, 3, 0, 3, 0, 2, 0, 3, 0],
      [3, 0, 3, 0, 2, 1, 3, 1, 3, 0, 3, 0, 2, 0, 3, 1],
      [2, 0, 2, 0, 3, 0, 2, 1, 2, 1, 2, 1, 3, 1, 2, 1],
      [2, 1, 2, 1, 3, 1, 2, 1, 2, 0, 2, 0, 3, 0, 2, 1],
      [2, 1, 2, 1, 3, 1, 3, 3, 3, 0, 3, 0, 2, 0, 2, 0],
      [3, 0, 3, 0, 2, 0, 3, 0, 3, 0, 3, 1, 2, 1, 3, 1], [3, 0, 3, 1, 2, 1, 3, 2, 1, 3, 1, 2, 1, 2],
      [1, 3, 1, 3, 2, 1, 2, 1], [1, 3, 1, 1, 2, 1]],
    [
      [1, 2, 1, 1, 3, 1], [3, 0, 3, 0, 3, 1, 3, 1, 3, 1], [3, 0, 3, 1, 3, 0, 3, 1, 3, 1],
      [3, 3, 1, 1, 3], [1, 1, 1, 1], [2, 2, 0, 0, 2], [3, 0, 2, 0, 2, 0, 2, 0, 2, 1, 3],
      [0, 2, 2, 2, 0], [0, 0, 2, 2, 2], [2, 0, 0, 2, 2], [0, 0, 0, 0],
      [2, 0, 2, 0, 2, 0, 2, 1, 2, 1], [0, 2, 0, 2, 0, 3, 3, 0, 2, 1, 2],
      [3, 0, 3, 0, 2, 0, 3, 1, 3, 1, 3, 1, 2, 1, 3, 1],
      [2, 0, 2, 0, 3, 0, 2, 0, 2, 0, 2, 1, 3, 1, 2, 1],
      [3, 0, 2, 0, 3, 0, 2, 0, 2, 1, 2, 1, 3, 1, 2, 1, 3]],
    [
      [3, 0, 2, 0, 3, 0, 2, 0, 3, 3, 0, 2, 1, 3, 1, 2, 1, 3],
      [3, 0, 2, 0, 3, 0, 2, 1, 3, 3, 1, 2, 1, 3, 1, 2, 1, 3],
      [2, 0, 3, 0, 2, 0, 3, 1, 3, 0, 3, 1, 2, 1, 3, 1, 2],
      [2, 0, 3, 0, 2, 0, 3, 0, 3, 1, 3, 1, 2, 1, 3, 1, 2],
      [3, 0, 2, 0, 3, 0, 2, 1, 2, 0, 2, 1, 3, 1, 2, 1, 3],
      [2, 0, 3, 0, 2, 0, 3, 0, 2, 0, 3, 0, 2, 1, 3, 1, 2, 1, 3, 1],
      [2, 0, 3, 0, 2, 0, 3, 0, 2, 1, 3, 1, 2, 1, 3, 1, 2, 1, 3, 1]]],
  [
    [⟨[1], 0, false⟩], [⟨[1], 2, false⟩], [⟨[2], 3, true⟩], [⟨[], 3, true⟩],
    [⟨[3], 3, true⟩, ⟨[], 3, false⟩], [⟨[], 2, true⟩], [⟨[], 4, true⟩], [⟨[0], 7, true⟩],
    [⟨[2], 8, true⟩], [⟨[], 2, true⟩, ⟨[0], 8, false⟩], [⟨[], 9, true⟩], [⟨[], 10, true⟩],
    [⟨[1], 10, true⟩, ⟨[], 7, false⟩], [⟨[2], 12, true⟩, ⟨[], 12, false⟩],
    [⟨[], 4, true⟩, ⟨[2, 1], 5, false⟩], [⟨[0, 0], 8, true⟩, ⟨[], 9, false⟩],
    [⟨[], 10, true⟩, ⟨[2, 2], 7, false⟩], [⟨[], 6, true⟩, ⟨[3, 1], 5, false⟩],
    [⟨[], 11, true⟩, ⟨[1, 2], 2, false⟩], [⟨[2, 2], 11, true⟩, ⟨[], 10, false⟩],
    [⟨[], 14, true⟩, ⟨[1, 3], 2, false⟩], [⟨[2, 2], 14, true⟩, ⟨[], 10, false⟩],
    [⟨[], 15, true⟩, ⟨[2, 0], 9, false⟩], [⟨[], 4, true⟩, ⟨[2, 1], 19, false⟩],
    [⟨[], 21, true⟩, ⟨[2, 2, 0, 2], 7, false⟩], [⟨[], 11, true⟩, ⟨[1, 2], 20, false⟩],
    [⟨[], 14, true⟩, ⟨[1, 3], 20, false⟩], [⟨[2, 2, 0, 2], 11, true⟩, ⟨[], 21, false⟩],
    [⟨[2, 2, 0, 2], 14, true⟩, ⟨[], 21, false⟩], [⟨[], 11, true⟩, ⟨[1, 2], 22, false⟩],
    [⟨[0, 0, 2, 0], 18, true⟩, ⟨[], 24, false⟩], [⟨[0, 3, 1], 25, true⟩, ⟨[], 22, false⟩],
    [⟨[], 26, true⟩, ⟨[3, 0, 2, 0], 21, false⟩], [⟨[], 14, true⟩, ⟨[1, 3], 27, false⟩],
    [⟨[], 11, true⟩, ⟨[1, 2], 28, false⟩], [⟨[], 14, true⟩, ⟨[1, 3], 28, false⟩],
    [⟨[0, 2, 1, 3, 1], 25, true⟩, ⟨[], 31, false⟩], [⟨[], 14, true⟩, ⟨[1, 3], 35, false⟩],
    [⟨[], 1, false⟩], [⟨[], 12, true⟩, ⟨[], 13, true⟩, ⟨[3, 0], 40, false⟩],
    [⟨[], 12, true⟩, ⟨[], 13, true⟩, ⟨[3, 0], 41, false⟩],
    [⟨[1], 42, false⟩, ⟨[], 14, false⟩, ⟨[0, 3], 14, false⟩], [⟨[], 27, false⟩, ⟨[1], 43, false⟩],
    [⟨[], 35, false⟩, ⟨[1, 3, 1], 43, false⟩, ⟨[1], 8, false⟩],
    [⟨[], 39, false⟩, ⟨[1, 3, 1, 3, 1], 43, false⟩, ⟨[1, 3, 1], 8, false⟩], [⟨[], 42, true⟩],
    [⟨[], 17, true⟩, ⟨[0], 42, false⟩],
    [⟨[3, 0, 3, 0], 6, true⟩, ⟨[], 47, false⟩, ⟨[0, 2, 1], 4, false⟩, ⟨[], 20, false⟩],
    [⟨[0, 2], 11, true⟩, ⟨[0, 2, 1, 2], 7, true⟩, ⟨[], 42, false⟩],
    [⟨[], 18, true⟩, ⟨[3, 0], 18, true⟩, ⟨[], 42, true⟩, ⟨[0, 2, 1, 2, 1], 12, false⟩, ⟨[0, 2],
      11, false⟩],
    [⟨[2, 0], 42, true⟩, ⟨[], 15, false⟩, ⟨[0, 0], 10, false⟩, ⟨[], 9, false⟩, ⟨[], 21, false⟩],
    [⟨[2, 1, 2, 1], 4, true⟩, ⟨[], 43, false⟩, ⟨[0, 3, 0], 6, false⟩],
    [⟨[], 43, true⟩, ⟨[2, 1, 2], 7, false⟩, ⟨[2], 11, false⟩], [⟨[2], 43, true⟩, ⟨[], 10, false⟩],
    [⟨[], 47, true⟩, ⟨[3, 0, 3], 2, false⟩], [⟨[3], 47, true⟩, ⟨[], 8, false⟩, ⟨[2], 14, false⟩],
    [⟨[], 48, true⟩, ⟨[2, 0, 2], 7, false⟩],
    [⟨[0], 18, true⟩, ⟨[0, 3, 0], 13, true⟩, ⟨[], 48, true⟩, ⟨[2, 0, 2, 1], 15, false⟩],
    [⟨[1, 2, 1], 4, true⟩, ⟨[], 49, true⟩, ⟨[3, 0, 3, 1], 6, false⟩, ⟨[3, 0], 6, false⟩],
    [⟨[3], 49, true⟩, ⟨[], 8, false⟩],
    [⟨[], 14, true⟩, ⟨[1], 49, false⟩, ⟨[], 5, false⟩, ⟨[], 16, false⟩], [⟨[3], 51, true⟩],
    [⟨[], 29, true⟩, ⟨[2, 2], 51, true⟩, ⟨[], 12, false⟩, ⟨[], 24, false⟩], [⟨[], 53, true⟩],
    [⟨[2], 53, true⟩, ⟨[], 10, false⟩, ⟨[3], 20, false⟩],
    [⟨[3, 1, 2, 1], 4, true⟩, ⟨[], 61, false⟩], [⟨[0, 2, 0, 2], 14, true⟩, ⟨[], 50, false⟩],
    [⟨[], 11, true⟩, ⟨[1, 2], 7, true⟩, ⟨[], 20, true⟩, ⟨[0, 2, 1], 4, true⟩, ⟨[], 47, true⟩, ⟨[],
      23, true⟩, ⟨[2, 2, 0, 3], 46, true⟩, ⟨[], 51, false⟩, ⟨[0, 2, 0], 4, false⟩, ⟨[0, 2], 2,
        false⟩, ⟨[0], 4, false⟩, ⟨[], 2, false⟩, ⟨[], 7, false⟩, ⟨[], 28, false⟩],
    [⟨[2, 1], 60, true⟩, ⟨[], 4, false⟩],
    [⟨[3, 0, 3], 45, true⟩, ⟨[], 47, false⟩, ⟨[0, 2, 1], 4, false⟩, ⟨[], 20, false⟩, ⟨[1, 2], 7,
      false⟩, ⟨[], 11, false⟩, ⟨[], 36, false⟩],
    [⟨[], 23, true⟩, ⟨[2, 2, 0, 3], 45, true⟩, ⟨[], 51, false⟩, ⟨[0, 2, 0], 4, false⟩, ⟨[0, 2], 2,
      false⟩, ⟨[0, 2], 7, false⟩, ⟨[0, 2], 28, false⟩],
    [⟨[2, 0, 2, 0], 10, true⟩, ⟨[], 59, true⟩, ⟨[0, 2, 2, 0], 57, false⟩, ⟨[0], 30, false⟩],
    [⟨[2], 31, true⟩, ⟨[], 54, true⟩, ⟨[0, 3, 0, 3], 60, false⟩, ⟨[0, 3], 2, false⟩],
    [⟨[2, 1], 25, true⟩, ⟨[], 62, true⟩, ⟨[0, 3, 1, 3, 1], 16, false⟩, ⟨[], 37, false⟩],
    [⟨[], 68, true⟩, ⟨[0, 2, 0, 2, 0, 3], 14, false⟩, ⟨[0, 2, 0], 55, false⟩],
    [⟨[], 56, true⟩, ⟨[0, 2, 1], 61, true⟩, ⟨[], 11, true⟩, ⟨[1, 2], 14, true⟩, ⟨[1, 2, 1, 3], 11,
      true⟩, ⟨[1, 2, 1, 3, 1, 2], 11, true⟩, ⟨[], 71, true⟩, ⟨[], 56, true⟩, ⟨[0, 2, 1], 67,
        true⟩, ⟨[0, 2], 22, true⟩, ⟨[0], 57, true⟩, ⟨[0, 3, 0, 2, 1], 61, true⟩, ⟨[0, 3], 11,
          true⟩, ⟨[0, 3, 1, 2], 14, true⟩, ⟨[0, 3, 1, 2, 1, 3], 11, true⟩, ⟨[0, 3, 1, 2, 1, 3, 1,
            2], 11, true⟩, ⟨[], 14, true⟩, ⟨[1, 3], 11, true⟩, ⟨[1, 3, 1, 2], 14, true⟩, ⟨[1, 3,
              1, 2, 1, 3], 11, true⟩, ⟨[], 33, true⟩, ⟨[], 74, true⟩, ⟨[], 65, true⟩, ⟨[], 14,
                true⟩, ⟨[1, 3], 14, true⟩, ⟨[1, 3, 1, 3], 11, true⟩, ⟨[1, 3, 1, 3, 1, 2], 11,
                  true⟩, ⟨[], 75, true⟩, ⟨[2, 1, 2, 1, 3, 1, 3], 76, false⟩, ⟨[2, 1, 2, 1, 3], 14,
                    false⟩, ⟨[2, 1, 2], 14, false⟩, ⟨[2], 11, false⟩, ⟨[2], 69, false⟩, ⟨[2, 1, 3,
                      1, 2], 7, false⟩, ⟨[2, 1, 3], 11, false⟩, ⟨[2], 14, false⟩, ⟨[2, 0, 3, 1,
                        2], 14, false⟩, ⟨[2, 0, 3], 11, false⟩, ⟨[2, 0, 3, 0, 2, 1, 3], 14,
                          false⟩, ⟨[2, 0, 3, 0, 2], 14, false⟩, ⟨[2, 0, 3, 0], 66, false⟩, ⟨[],
                            55, false⟩, ⟨[3, 0, 2], 7, false⟩, ⟨[3, 0, 2, 0, 3], 7, false⟩, ⟨[3,
                              0], 55, false⟩, ⟨[3, 0, 3, 0, 2], 7, false⟩],
    [⟨[1], 4, true⟩, ⟨[], 49, true⟩, ⟨[3, 0, 3, 1], 77, false⟩, ⟨[], 49, false⟩, ⟨[], 7, false⟩],
    [⟨[], 78, false⟩],
    [⟨[], 20, true⟩, ⟨[0, 2, 1], 4, true⟩, ⟨[], 47, true⟩, ⟨[], 23, true⟩, ⟨[2, 2, 0, 3], 78,
      false⟩, ⟨[], 51, false⟩],
    [⟨[], 47, false⟩, ⟨[0, 2], 80, false⟩], [⟨[], 49, false⟩, ⟨[], 80, false⟩],
    [⟨[], 5, true⟩, ⟨[1, 3, 1], 47, true⟩, ⟨[], 78, false⟩, ⟨[0], 47, false⟩, ⟨[], 17, false⟩],
    [⟨[], 2, true⟩, ⟨[0, 3], 83, false⟩],
    [⟨[], 13, true⟩, ⟨[3, 0], 15, true⟩, ⟨[], 52, true⟩, ⟨[2, 0, 3, 0, 3], 78, true⟩, ⟨[], 55,
      false⟩, ⟨[3, 0], 4, false⟩, ⟨[3], 2, false⟩],
    [⟨[], 64, false⟩, ⟨[2, 0], 85, false⟩], [⟨[0], 13, true⟩, ⟨[], 79, true⟩],
    [⟨[], 15, true⟩, ⟨[], 83, true⟩], [⟨[], 15, false⟩, ⟨[], 88, false⟩], [⟨[0], 84, true⟩],
    [⟨[2], 80, true⟩, ⟨[], 43, false⟩], [⟨[0, 2], 80, true⟩, ⟨[], 56, false⟩],
    [⟨[], 68, true⟩, ⟨[0, 2, 0], 66, false⟩, ⟨[0, 2, 0, 3], 80, false⟩],
    [⟨[2, 0, 2, 0, 3], 80, true⟩, ⟨[2], 80, true⟩, ⟨[2], 31, true⟩, ⟨[2, 0, 2, 1], 70, true⟩, ⟨[],
      48, false⟩, ⟨[0, 3], 2, false⟩, ⟨[0, 3], 80, false⟩],
    [⟨[3, 0, 2, 0, 3], 80, true⟩, ⟨[3, 0, 2, 0, 3], 20, true⟩, ⟨[], 30, true⟩, ⟨[], 26, true⟩,
      ⟨[], 52, true⟩, ⟨[2, 0, 3, 0, 3], 44, false⟩, ⟨[2, 0, 3], 2, false⟩, ⟨[2, 0, 3], 11, false⟩,
        ⟨[2, 0, 3, 0, 2], 79, false⟩],
    [⟨[], 34, true⟩, ⟨[], 26, true⟩, ⟨[], 52, true⟩, ⟨[2, 0, 3, 0, 3], 50, false⟩, ⟨[2, 0, 3], 2,
      false⟩, ⟨[2, 0, 3], 11, false⟩, ⟨[2, 0, 3, 0, 2], 14, false⟩],
    [⟨[], 30, true⟩, ⟨[], 26, true⟩, ⟨[], 52, true⟩, ⟨[2, 0, 3, 0, 3], 56, false⟩, ⟨[2, 0, 3], 2,
      false⟩, ⟨[2, 0, 3], 11, false⟩, ⟨[2, 0, 3, 0, 2], 79, false⟩],
    [⟨[2, 0, 3, 0], 57, true⟩, ⟨[], 52, false⟩, ⟨[], 26, false⟩, ⟨[], 30, false⟩],
    [⟨[2, 0], 30, true⟩, ⟨[], 24, true⟩, ⟨[0, 0, 2, 0], 21, true⟩, ⟨[0, 0, 2, 0, 2, 2, 0], 61,
      true⟩, ⟨[], 32, false⟩, ⟨[2, 0, 2, 2, 0], 10, false⟩, ⟨[2], 59, false⟩, ⟨[2, 2, 0, 2, 0],
        10, false⟩, ⟨[], 34, false⟩],
    [⟨[3, 0, 2, 0], 55, true⟩, ⟨[], 64, false⟩, ⟨[2, 0, 2, 2], 2, false⟩, ⟨[2, 0], 10, false⟩],
    [⟨[2, 0, 3, 0, 2, 0, 3], 80, true⟩, ⟨[], 96, true⟩, ⟨[3, 0, 2, 0, 3], 80, true⟩, ⟨[3], 80,
      true⟩, ⟨[3], 31, true⟩, ⟨[3, 0], 61, true⟩, ⟨[3, 0, 3, 1, 2, 1], 67, true⟩, ⟨[], 71, false⟩,
        ⟨[1, 2, 1, 3, 1, 2], 7, false⟩, ⟨[1, 2, 1, 3], 11, false⟩, ⟨[1, 2], 14, false⟩, ⟨[], 11,
          false⟩, ⟨[], 38, false⟩, ⟨[], 80, false⟩, ⟨[0, 2, 0, 3], 80, false⟩],
    [⟨[], 97, true⟩, ⟨[3, 0, 2], 79, true⟩, ⟨[3, 0, 2], 22, true⟩, ⟨[3, 0], 57, true⟩, ⟨[3, 0, 3,
      0, 2, 1], 67, true⟩, ⟨[], 72, false⟩, ⟨[0, 2, 1, 3, 1, 2], 7, false⟩, ⟨[0, 2, 1, 3], 11,
        false⟩, ⟨[0, 2], 14, false⟩, ⟨[0, 2], 33, false⟩, ⟨[0, 2], 79, false⟩, ⟨[0, 2, 0, 3, 0,
          2], 79, false⟩]]⟩

theorem icosahedralPresDeriv_check : icosahedralPresDeriv.check icosahedralPres = true := by
    decide +kernel

set_option linter.longDeclaration false in
/-- The normal forms of `icosahedralPres`, closed under right multiplication. -/
def icosahedralPresTable : CosetTable :=
  ⟨[
    [], [0], [1], [2], [3], [0, 0], [0, 2], [0, 3], [1, 2], [1, 3], [2, 0], [2, 1], [2, 2], [3, 0],
    [3, 1], [3, 3], [0, 2, 0], [0, 2, 1], [0, 3, 0], [0, 3, 1], [2, 0, 2], [2, 0, 3], [2, 1, 2],
    [2, 1, 3], [3, 0, 2], [3, 0, 3], [3, 1, 2], [3, 1, 3], [0, 2, 0, 2], [0, 2, 0, 3],
    [0, 2, 1, 2], [0, 2, 1, 3], [0, 3, 0, 2], [0, 3, 0, 3], [0, 3, 1, 2], [0, 3, 1, 3],
    [2, 0, 2, 0], [2, 0, 2, 1], [2, 0, 3, 0], [2, 0, 3, 1], [3, 0, 2, 0], [3, 0, 2, 1],
    [3, 0, 3, 0], [3, 0, 3, 1], [0, 2, 0, 2, 0], [0, 2, 0, 2, 1], [0, 2, 0, 3, 0], [0, 2, 0, 3, 1],
    [0, 3, 0, 2, 0], [0, 3, 0, 2, 1], [0, 3, 0, 3, 0], [0, 3, 0, 3, 1], [2, 0, 2, 0, 3],
    [2, 0, 2, 1, 3], [2, 0, 3, 0, 2], [2, 0, 3, 0, 3], [2, 0, 3, 1, 2], [2, 0, 3, 1, 3],
    [3, 0, 2, 0, 2], [3, 0, 2, 0, 3], [3, 0, 2, 1, 2], [3, 0, 2, 1, 3], [3, 0, 3, 0, 2],
    [3, 0, 3, 1, 2], [0, 2, 0, 3, 0, 2], [0, 2, 0, 3, 0, 3], [0, 2, 0, 3, 1, 2],
    [0, 2, 0, 3, 1, 3], [0, 3, 0, 2, 0, 2], [0, 3, 0, 2, 0, 3], [0, 3, 0, 2, 1, 2],
    [0, 3, 0, 2, 1, 3], [2, 0, 2, 0, 3, 0], [2, 0, 2, 0, 3, 1], [2, 0, 3, 0, 2, 0],
    [2, 0, 3, 0, 2, 1], [3, 0, 2, 0, 3, 0], [3, 0, 2, 0, 3, 1], [3, 0, 3, 0, 2, 0],
    [3, 0, 3, 0, 2, 1], [0, 2, 0, 3, 0, 2, 0], [0, 2, 0, 3, 0, 2, 1], [0, 3, 0, 2, 0, 3, 0],
    [0, 3, 0, 2, 0, 3, 1], [2, 0, 2, 0, 3, 0, 2], [2, 0, 2, 0, 3, 0, 3], [2, 0, 2, 0, 3, 1, 2],
    [2, 0, 2, 0, 3, 1, 3], [2, 0, 3, 0, 2, 0, 2], [2, 0, 3, 0, 2, 0, 3], [2, 0, 3, 0, 2, 1, 2],
    [2, 0, 3, 0, 2, 1, 3], [3, 0, 2, 0, 3, 0, 2], [3, 0, 2, 0, 3, 0, 3], [3, 0, 2, 0, 3, 1, 2],
    [3, 0, 2, 0, 3, 1, 3], [3, 0, 3, 0, 2, 0, 2], [3, 0, 3, 0, 2, 0, 3], [3, 0, 3, 0, 2, 1, 2],
    [3, 0, 3, 0, 2, 1, 3], [0, 2, 0, 3, 0, 2, 0, 2], [0, 2, 0, 3, 0, 2, 0, 3],
    [0, 2, 0, 3, 0, 2, 1, 2], [0, 2, 0, 3, 0, 2, 1, 3], [0, 3, 0, 2, 0, 3, 0, 2],
    [0, 3, 0, 2, 0, 3, 0, 3], [0, 3, 0, 2, 0, 3, 1, 2], [0, 3, 0, 2, 0, 3, 1, 3],
    [2, 0, 3, 0, 2, 0, 3, 0], [2, 0, 3, 0, 2, 0, 3, 1], [3, 0, 2, 0, 3, 0, 2, 0],
    [3, 0, 2, 0, 3, 0, 2, 1], [0, 2, 0, 3, 0, 2, 0, 3, 0], [0, 2, 0, 3, 0, 2, 0, 3, 1],
    [0, 3, 0, 2, 0, 3, 0, 2, 0], [0, 3, 0, 2, 0, 3, 0, 2, 1], [2, 0, 3, 0, 2, 0, 3, 0, 2],
    [2, 0, 3, 0, 2, 0, 3, 1, 2], [0, 2, 0, 3, 0, 2, 0, 3, 0, 2], [0, 2, 0, 3, 0, 2, 0, 3, 1, 2]],
  [
    [
      (1, []), (3, [])], [
      (5, []), (6, [])], [
      (0, []), (8, [])],
    [
      (10, []), (12, [])], [
      (13, []), (0, [])],
    [
      (2, [⟨[], 90, false⟩]), (15, [⟨[], 88, false⟩])],
    [
      (16, []), (9, [⟨[], 87, false⟩])], [
      (18, []), (1, [])],
    [
      (17, [⟨[], 11, false⟩]), (7, [⟨[], 7, false⟩])],
    [
      (19, [⟨[], 14, false⟩]), (2, [])], [
      (15, [⟨[], 89, false⟩]), (20, [])],
    [
      (3, []), (22, [])], [
      (14, [⟨[], 85, false⟩]), (5, [⟨[], 12, false⟩])],
    [
      (12, [⟨[], 13, false⟩]), (24, [])], [
      (4, []), (26, [])],
    [
      (11, [⟨[], 8, false⟩]), (4, [])],
    [
      (8, [⟨[0], 89, false⟩, ⟨[], 2, false⟩]), (28, [])], [
      (6, []), (30, [])],
    [
      (9, [⟨[0], 13, false⟩, ⟨[], 87, false⟩]), (32, [])], [
      (7, []), (34, [])],
    [
      (36, []), (23, [⟨[2], 87, false⟩])], [
      (38, []), (10, [])],
    [
      (37, [⟨[2], 11, false⟩]), (21, [⟨[2], 7, false⟩])],
    [
      (39, [⟨[2], 14, false⟩]), (11, [])], [
      (40, []), (27, [⟨[3], 87, false⟩])],
    [
      (42, []), (13, [])], [
      (41, [⟨[3], 11, false⟩]), (25, [⟨[3], 7, false⟩])],
    [
      (43, [⟨[3], 14, false⟩]), (14, [])], [
      (44, []), (31, [⟨[0, 2], 87, false⟩])],
    [
      (46, []), (16, [])], [
      (45, [⟨[0, 2], 11, false⟩]), (29, [⟨[0, 2], 7, false⟩])],
    [
      (47, [⟨[0, 2], 14, false⟩]), (17, [])], [
      (48, []), (35, [⟨[0, 3], 87, false⟩])],
    [
      (50, []), (18, [])], [
      (49, [⟨[0, 3], 11, false⟩]), (33, [⟨[0, 3], 7, false⟩])],
    [
      (51, [⟨[0, 3], 14, false⟩]), (19, [])],
    [
      (22, [⟨[2, 0], 89, false⟩, ⟨[2], 2, false⟩]), (51, [⟨[], 91, false⟩])],
    [
      (20, []), (50, [⟨[], 48, false⟩])],
    [
      (23, [⟨[2, 0], 13, false⟩, ⟨[2], 87, false⟩]), (54, [])], [
      (21, []), (56, [])],
    [
      (26, [⟨[3, 0], 89, false⟩, ⟨[3], 2, false⟩]), (58, [])], [
      (24, []), (60, [])],
    [
      (27, [⟨[3, 0], 13, false⟩, ⟨[3], 87, false⟩]), (62, [])], [
      (25, []), (63, [])],
    [
      (30, [⟨[0, 2, 0], 89, false⟩, ⟨[0, 2], 2, false⟩]),
      (42, [⟨[0], 91, false⟩, ⟨[], 9, false⟩, ⟨[], 85, false⟩, ⟨[3], 79, false⟩])],
    [
      (28, []), (43, [⟨[0], 48, false⟩, ⟨[], 9, false⟩, ⟨[], 85, false⟩, ⟨[3], 14, false⟩])],
    [
      (31, [⟨[0, 2, 0], 13, false⟩, ⟨[0, 2], 87, false⟩]), (64, [])],
    [
      (29, []), (66, [])],
    [
      (34, [⟨[0, 3, 0], 89, false⟩, ⟨[0, 3], 2, false⟩]), (68, [])],
    [
      (32, []), (70, [])],
    [
      (35, [⟨[0, 3, 0], 13, false⟩, ⟨[0, 3], 87, false⟩]), (52, [⟨[], 58, false⟩])],
    [
      (33, []), (53, [⟨[], 54, false⟩])], [
      (72, []), (36, [])],
    [
      (73, [⟨[2, 0, 2], 14, false⟩]), (37, [])],
    [
      (74, []), (57, [⟨[2, 0, 3], 87, false⟩])], [
      (58, [⟨[], 52, false⟩]), (38, [])],
    [
      (75, [⟨[2, 0, 3], 11, false⟩]), (55, [⟨[2, 0, 3], 7, false⟩])],
    [
      (60, [⟨[2, 0, 3], 14, false⟩, ⟨[], 55, false⟩]), (39, [])],
    [
      (57, [⟨[], 86, false⟩]), (61, [⟨[3, 0, 2], 87, false⟩])], [
      (76, []), (40, [])],
    [
      (55, [⟨[3, 0, 2], 11, false⟩, ⟨[], 63, false⟩]), (59, [⟨[3, 0, 2], 7, false⟩])],
    [
      (77, [⟨[3, 0, 2], 14, false⟩]), (41, [])],
    [
      (78, []), (45, [⟨[3, 0, 3], 87, false⟩, ⟨[], 82, false⟩])],
    [
      (79, [⟨[3, 0, 3], 11, false⟩]), (44, [⟨[3, 0, 3], 7, false⟩, ⟨[], 81, false⟩])],
    [
      (80, []), (67, [⟨[0, 2, 0, 3], 87, false⟩])],
    [
      (68, [⟨[0], 52, false⟩]), (46, [])],
    [
      (81, [⟨[0, 2, 0, 3], 11, false⟩]), (65, [⟨[0, 2, 0, 3], 7, false⟩])],
    [
      (70, [⟨[0, 2, 0, 3], 14, false⟩, ⟨[0], 55, false⟩]), (47, [])],
    [
      (67, [⟨[0], 86, false⟩]), (71, [⟨[0, 3, 0, 2], 87, false⟩])],
    [
      (82, []), (48, [])],
    [
      (65, [⟨[0, 3, 0, 2], 11, false⟩, ⟨[0], 63, false⟩]), (69, [⟨[0, 3, 0, 2], 7, false⟩])],
    [
      (83, [⟨[0, 3, 0, 2], 14, false⟩]), (49, [])],
    [
      (53, [⟨[2, 0, 2, 0], 13, false⟩, ⟨[], 91, false⟩, ⟨[], 54, false⟩]), (84, [])],
    [
      (52, []), (86, [])],
    [
      (56, [⟨[2, 0, 3, 0], 89, false⟩, ⟨[2, 0, 3], 2, false⟩]), (88, [])],
    [
      (54, []), (90, [])],
    [
      (61, [⟨[3, 0, 2, 0], 13, false⟩, ⟨[3, 0, 2], 87, false⟩]), (92, [])],
    [
      (59, []), (94, [])],
    [
      (63, [⟨[3, 0, 3, 0], 89, false⟩, ⟨[], 81, false⟩, ⟨[], 92, false⟩]), (96, [])],
    [
      (62, []), (98, [])],
    [
      (66, [⟨[0, 2, 0, 3, 0], 89, false⟩, ⟨[0, 2, 0, 3], 2, false⟩]), (100, [])],
    [
      (64, []), (102, [])],
    [
      (71, [⟨[0, 3, 0, 2, 0], 13, false⟩, ⟨[0, 3, 0, 2], 87, false⟩]), (104, [])],
    [
      (69, []), (106, [])],
    [
      (107, [⟨[], 94, false⟩]), (87, [⟨[2, 0, 2, 0, 3], 87, false⟩])],
    [
      (88, [⟨[2, 0], 52, false⟩]), (72, [])],
    [
      (105, [⟨[2, 0, 2, 0, 3], 11, false⟩, ⟨[], 73, false⟩]), (85, [⟨[2, 0, 2, 0, 3], 7, false⟩])],
    [
      (90, [⟨[2, 0, 2, 0, 3], 14, false⟩, ⟨[2, 0], 55, false⟩]), (73, [])],
    [
      (87, [⟨[2, 0], 86, false⟩]), (91, [⟨[2, 0, 3, 0, 2], 87, false⟩])],
    [
      (108, []), (74, [])],
    [
      (85, [⟨[2, 0, 3, 0, 2], 11, false⟩, ⟨[2, 0], 63, false⟩]),
      (89, [⟨[2, 0, 3, 0, 2], 7, false⟩])],
    [
      (109, [⟨[2, 0, 3, 0, 2], 14, false⟩]), (75, [])],
    [
      (110, []), (95, [⟨[3, 0, 2, 0, 3], 87, false⟩])],
    [
      (96, [⟨[3, 0], 52, false⟩]), (76, [])],
    [
      (111, [⟨[3, 0, 2, 0, 3], 11, false⟩]), (93, [⟨[3, 0, 2, 0, 3], 7, false⟩])],
    [
      (98, [⟨[3, 0, 2, 0, 3], 14, false⟩, ⟨[3, 0], 55, false⟩]), (77, [])],
    [
      (95, [⟨[3, 0], 86, false⟩]), (99, [⟨[3, 0, 3, 0, 2], 87, false⟩])],
    [
      (102, [⟨[], 76, false⟩]), (78, [])],
    [
      (93, [⟨[3, 0, 3, 0, 2], 11, false⟩, ⟨[3, 0], 63, false⟩]),
      (97, [⟨[3, 0, 3, 0, 2], 7, false⟩])],
    [
      (100, [⟨[3, 0, 3, 0, 2], 14, false⟩, ⟨[], 93, false⟩]), (79, [])],
    [
      (97, [⟨[0, 2, 0], 86, false⟩, ⟨[], 92, false⟩, ⟨[3, 0, 3], 80, false⟩]),
      (103, [⟨[0, 2, 0, 3, 0, 2], 87, false⟩])],
    [
      (112, []), (80, [])],
    [
      (99, [⟨[0, 2, 0, 3, 0, 2], 11, false⟩, ⟨[0, 2, 0], 63, false⟩, ⟨[], 92, false⟩, ⟨[3, 0, 3],
        11, false⟩]),
      (101, [⟨[0, 2, 0, 3, 0, 2], 7, false⟩])],
    [
      (113, [⟨[0, 2, 0, 3, 0, 2], 14, false⟩]), (81, [])],
    [
      (114, []), (107, [⟨[0, 3, 0, 2, 0, 3], 87, false⟩])],
    [
      (84, [⟨[0, 3, 0], 52, false⟩, ⟨[], 58, false⟩]), (82, [])],
    [
      (115, [⟨[0, 3, 0, 2, 0, 3], 11, false⟩]), (105, [⟨[0, 3, 0, 2, 0, 3], 7, false⟩])],
    [
      (86, [⟨[0, 3, 0, 2, 0, 3], 14, false⟩, ⟨[0, 3, 0], 55, false⟩, ⟨[], 58, false⟩]), (83, [])],
    [
      (91, [⟨[2, 0, 3, 0, 2, 0], 13, false⟩, ⟨[2, 0, 3, 0, 2], 87, false⟩]), (116, [])],
    [
      (89, []), (117, [])],
    [
      (94, [⟨[3, 0, 2, 0, 3, 0], 89, false⟩, ⟨[3, 0, 2, 0, 3], 2, false⟩]),
      (108, [⟨[], 95, false⟩])],
    [
      (92, []), (109, [⟨[], 100, false⟩])],
    [
      (103, [⟨[0, 2, 0, 3, 0, 2, 0], 13, false⟩, ⟨[0, 2, 0, 3, 0, 2], 87, false⟩]), (118, [])],
    [
      (101, []), (119, [])],
    [
      (106, [⟨[0, 3, 0, 2, 0, 3, 0], 89, false⟩, ⟨[0, 3, 0, 2, 0, 3], 2, false⟩]),
      (112, [⟨[0], 95, false⟩])],
    [
      (104, []), (113, [⟨[0], 100, false⟩])],
    [
      (119, [⟨[], 101, false⟩]), (111, [⟨[2, 0, 3, 0, 2, 0, 3], 87, false⟩, ⟨[], 98, false⟩])],
    [
      (118, [⟨[2, 0, 3, 0, 2, 0, 3], 11, false⟩, ⟨[], 102, false⟩]),
      (110, [⟨[2, 0, 3, 0, 2, 0, 3], 7, false⟩, ⟨[], 99, false⟩])],
    [
      (116, [⟨[0], 101, false⟩, ⟨[], 88, false⟩, ⟨[], 8, false⟩, ⟨[2], 14, false⟩, ⟨[2, 0, 3], 11,
        false⟩, ⟨[2, 0, 3, 0, 2], 79, false⟩]),
      (115, [⟨[0, 2, 0, 3, 0, 2, 0, 3], 87, false⟩, ⟨[0], 98, false⟩])],
    [
      (117, [⟨[0, 2, 0, 3, 0, 2, 0, 3], 11, false⟩, ⟨[0], 102, false⟩, ⟨[], 88, false⟩, ⟨[], 8,
        false⟩, ⟨[2], 14, false⟩, ⟨[2, 0, 3], 11, false⟩, ⟨[2, 0, 3, 0, 2], 14, false⟩]),
      (114, [⟨[0, 2, 0, 3, 0, 2, 0, 3], 7, false⟩, ⟨[0], 99, false⟩])]]⟩

/-- The regular representation of `icosahedralPres`. -/
def icosahedralPresRegular : PermRep :=
  ⟨120, 7,
  [
    ofChunks [
      10458554675635421825, 4830134859955463113, 7662074659016425698, 7380371953635652293,
      16276896136301272225, 3047956358648445564, 11473601170503519093, 3866066038799229520,
      16159615842715618842, 13075735005815552177, 2060242209722009325, 14824404022951382918,
      15255799816364996986, 235],
    ofChunks [
      505006206058889987, 1088754455913088257, 14287277388085687368, 3632233514725048817,
      6532453247388539283, 16513088693142324481, 6392098487140595532, 6080727580538853187,
      3703301959865554475, 8531325757488987482, 8788888350321174009, 12631042698110015110,
      14949415547760466867, 229]],
  [
    ofChunks [
      1163692358653526018, 14124999478235750601, 5338359079636717857, 5065451930440006357,
      17420880264903414961, 3333952799919586932, 11330603224208853625, 13016826361574335313,
      7007740632055090586, 10806059315041310961, 4384239246764611325, 15968247688993015694,
      15546264672891420018, 233],
    ofChunks [
      148623602093278084, 5736752962671404355, 255875220029613160, 4901272170669601027,
      17579144868992834987, 11068480681696134917, 6244753906624833392, 15386766049391927598,
      8351300466627016299, 1363828352522423674, 870304473429767371, 9145989462147811125,
      14082420537610660311, 227]]⟩

theorem icosahedralPresRegular_check : icosahedralPresRegular.check icosahedralPres = true := by
    decide +kernel

/-- A transitivity tree for `icosahedralPresRegular`. -/
def icosahedralPresTree : List (ℕ × ℕ) :=
  [
    (0, 0), (0, 1), (0, 2), (0, 3), (1, 0), (1, 2), (1, 3), (2, 2), (2, 3), (3, 0), (3, 1), (3, 2),
    (4, 0), (4, 1), (4, 3), (6, 0), (6, 1), (7, 0), (7, 1), (10, 2), (10, 3), (11, 2), (11, 3),
    (13, 2), (13, 3), (14, 2), (14, 3), (16, 2), (16, 3), (17, 2), (17, 3), (18, 2), (18, 3),
    (19, 2), (19, 3), (20, 0), (20, 1), (21, 0), (21, 1), (24, 0), (24, 1), (25, 0), (25, 1),
    (28, 0), (28, 1), (29, 0), (29, 1), (32, 0), (32, 1), (33, 0), (33, 1), (36, 3), (37, 3),
    (38, 2), (38, 3), (39, 2), (39, 3), (40, 2), (40, 3), (41, 2), (41, 3), (42, 2), (43, 2),
    (46, 2), (46, 3), (47, 2), (47, 3), (48, 2), (48, 3), (49, 2), (49, 3), (52, 0), (52, 1),
    (54, 0), (54, 1), (59, 0), (59, 1), (62, 0), (62, 1), (64, 0), (64, 1), (69, 0), (69, 1),
    (72, 2), (72, 3), (73, 2), (73, 3), (74, 2), (74, 3), (75, 2), (75, 3), (76, 2), (76, 3),
    (77, 2), (77, 3), (78, 2), (78, 3), (79, 2), (79, 3), (80, 2), (80, 3), (81, 2), (81, 3),
    (82, 2), (82, 3), (83, 2), (83, 3), (89, 0), (89, 1), (92, 0), (92, 1), (101, 0), (101, 1),
    (104, 0), (104, 1), (108, 2), (109, 2), (112, 2), (113, 2)]

theorem icosahedralPres_card : Finite icosahedralPres.Group ∧ Nat.card icosahedralPres.Group = 120
    :=
  card_eq_of_cosetTable_permRep icosahedralPresDeriv_check (T := icosahedralPresTable) (by
    decide +kernel)
    icosahedralPresRegular_check (tree := icosahedralPresTree) (by decide +kernel) (by
      decide +kernel)

theorem icosahedralPres_not_commute :
    icosahedralPres.elem [0] * icosahedralPres.elem [2] ≠ icosahedralPres.elem [2] *
      icosahedralPres.elem [0] :=
  PermRep.not_commute icosahedralPresRegular_check (i := 0) (by decide) (by decide +kernel)

theorem icosahedralPres_not_torsionFree : ¬ TorsionFree icosahedralPres.Group :=
  PermRep.not_torsionFree icosahedralPresRegular_check icosahedralPresDeriv_check (w := [0]) (e :=
    4)
    (by decide) (fs := [⟨[], 90, false⟩])
    (by decide +kernel) (i := 0) (by decide) (by decide +kernel)

/-- The abelianisation of `icosahedralPres`. -/
abbrev icosahedralPresAb : Pres := icosahedralPres.withComm

/-- A derivation for `icosahedralPresAb`. -/
def icosahedralPresAbDeriv : Derivation :=
  ⟨[
    [
      [0, 0, 3, 3, 3], [0, 0, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2], [0, 0, 1, 1], [0, 2, 1, 3],
      [2, 0, 3, 1], [2, 2, 3, 3], [2, 1, 3, 0], [0, 3, 3, 3, 0], [3, 3, 3, 0, 0], [1, 2, 2, 2, 1],
      [0, 3], [3, 0], [2, 1], [1, 1, 0], [1], [3]],
    [
      [0], [2]]],
  [
    [⟨[1], 3, false⟩], [⟨[1], 0, false⟩], [⟨[1], 7, false⟩], [⟨[], 7, true⟩],
    [⟨[], 9, true⟩, ⟨[], 6, true⟩, ⟨[], 9, true⟩, ⟨[], 6, true⟩, ⟨[2], 6, true⟩, ⟨[0], 6, true⟩,
      ⟨[], 1, false⟩],
    [⟨[1], 10, false⟩], [⟨[], 10, true⟩],
    [⟨[1], 11, true⟩, ⟨[], 11, true⟩, ⟨[], 10, true⟩, ⟨[0], 8, false⟩], [⟨[0], 13, false⟩],
    [⟨[], 11, false⟩, ⟨[], 14, false⟩], [⟨[0], 15, true⟩, ⟨[], 12, true⟩],
    [⟨[], 12, false⟩, ⟨[], 16, false⟩]]⟩

theorem icosahedralPres_perfect : commutator icosahedralPres.Group = ⊤ :=
  commutator_eq_top_of_trivialCheck_withComm (D := icosahedralPresAbDeriv)
    (by decide +kernel) (cl := [
    [⟨[], 16, false⟩], [⟨[], 17, false⟩]])
    (by decide +kernel)

/-- The space: the finite model of the presentation complex of `⟨r,
    s | r² = s³ = (s⁻¹ r)⁵⟩` (binary icosahedral group). -/
def icosahedralCode : Code :=
  ⟨[
    1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1027, 2054, 4108, 8216, 16432, 32864, 65728, 131456,
    262912, 524801, 1048576, 2097152, 4194304, 8388608, 16777216, 33554432, 67108864, 134217728,
    268435456, 536870912, 1073741824, 2147483648, 4294967296, 8589934592, 17179869184, 34359738368,
    68719476736, 137438953472, 274877906944, 549755813888, 1099511627776, 2199023255552,
    4398046511104, 8796093022208, 17592189190144, 35184378380288, 70368756760576, 140737513521152,
    281475027042304, 562950054084608, 1125900108169216, 2251800216338432, 4503600432676864,
    9007200865353728, 18014401730707456, 36028803461414912, 72057606922829824, 144115213845659648,
    288230427691319296, 576460855382638592, 1152921710765277184, 2305843421530554368,
    4611686843061108736, 9223373686122217472, 18446747372244434944, 36893494744488869888,
    73786989488977739776, 147573961385770483712, 295147911043414491477, 590295812704338706442,
    2105388448920011543903, 3266303649351394666847, 4722366492252135490208,
    14540953402022674727925, 24064392400749798441973, 37778931862957162758143,
    75853011631093675196416], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `icosahedralCode`. -/
def icosahedralTree : TreeData :=
  ⟨0,
  [
    0, 10, 68, 70, 68, 73, 68, 73, 68, 19, 0, 71, 70, 71, 74, 73, 74, 73, 74, 0, 68, 70, 68, 70,
    68, 70, 68, 73, 68, 70, 68, 73, 68, 70, 68, 73, 68, 70, 68, 73, 68, 70, 68, 73, 70, 71, 70, 71,
    71, 70, 73, 74, 71, 70, 73, 74, 71, 70, 73, 74, 71, 70, 73, 74, 71, 70, 73, 74, 0, 70, 0, 0,
    73, 0, 0, 0, 20],
  [
    0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 2, 1, 2, 1, 1, 2, 1, 1, 1, 3]⟩

theorem icosahedralTree_check : icosahedralTree.check icosahedralCode = true := by decide +kernel

/-- The strictly comparable pairs of `icosahedralCode`. -/
def icosahedralPairs : List (ℕ × ℕ) :=
  [
    (0, 10), (1, 10), (1, 11), (2, 11), (2, 12), (3, 12), (3, 13), (4, 13), (4, 14), (5, 14),
    (5, 15), (6, 15), (6, 16), (7, 16), (7, 17), (8, 17), (8, 18), (9, 18), (0, 19), (9, 19),
    (20, 44), (21, 44), (21, 45), (22, 45), (22, 46), (23, 46), (23, 47), (24, 47), (24, 48),
    (25, 48), (25, 49), (26, 49), (26, 50), (27, 50), (27, 51), (28, 51), (28, 52), (29, 52),
    (29, 53), (30, 53), (30, 54), (31, 54), (31, 55), (32, 55), (32, 56), (33, 56), (33, 57),
    (34, 57), (34, 58), (35, 58), (35, 59), (36, 59), (36, 60), (37, 60), (37, 61), (38, 61),
    (38, 62), (39, 62), (39, 63), (40, 63), (40, 64), (41, 64), (41, 65), (42, 65), (42, 66),
    (43, 66), (20, 67), (43, 67), (0, 68), (2, 68), (4, 68), (6, 68), (8, 68), (20, 68), (22, 68),
    (24, 68), (26, 68), (28, 68), (30, 68), (32, 68), (34, 68), (36, 68), (38, 68), (40, 68),
    (42, 68), (1, 69), (3, 69), (21, 69), (23, 69), (25, 69), (29, 69), (33, 69), (37, 69),
    (41, 69), (0, 70), (1, 70), (2, 70), (3, 70), (4, 70), (6, 70), (8, 70), (10, 70), (12, 70),
    (20, 70), (21, 70), (22, 70), (23, 70), (24, 70), (25, 70), (26, 70), (28, 70), (29, 70),
    (30, 70), (32, 70), (33, 70), (34, 70), (36, 70), (37, 70), (38, 70), (40, 70), (41, 70),
    (42, 70), (44, 70), (46, 70), (49, 70), (53, 70), (57, 70), (61, 70), (65, 70), (68, 70),
    (69, 70), (0, 71), (1, 71), (2, 71), (3, 71), (4, 71), (6, 71), (8, 71), (11, 71), (13, 71),
    (20, 71), (21, 71), (22, 71), (23, 71), (24, 71), (25, 71), (26, 71), (28, 71), (29, 71),
    (30, 71), (32, 71), (33, 71), (34, 71), (36, 71), (37, 71), (38, 71), (40, 71), (41, 71),
    (42, 71), (45, 71), (47, 71), (48, 71), (52, 71), (56, 71), (60, 71), (64, 71), (68, 71),
    (69, 71), (5, 72), (7, 72), (9, 72), (27, 72), (31, 72), (35, 72), (39, 72), (43, 72), (0, 73),
    (2, 73), (4, 73), (5, 73), (6, 73), (7, 73), (8, 73), (9, 73), (15, 73), (17, 73), (19, 73),
    (20, 73), (22, 73), (24, 73), (26, 73), (27, 73), (28, 73), (30, 73), (31, 73), (32, 73),
    (34, 73), (35, 73), (36, 73), (38, 73), (39, 73), (40, 73), (42, 73), (43, 73), (50, 73),
    (54, 73), (58, 73), (62, 73), (66, 73), (68, 73), (72, 73), (0, 74), (2, 74), (4, 74), (5, 74),
    (6, 74), (7, 74), (8, 74), (9, 74), (14, 74), (16, 74), (18, 74), (20, 74), (22, 74), (24, 74),
    (26, 74), (27, 74), (28, 74), (30, 74), (31, 74), (32, 74), (34, 74), (35, 74), (36, 74),
    (38, 74), (39, 74), (40, 74), (42, 74), (43, 74), (51, 74), (55, 74), (59, 74), (63, 74),
    (67, 74), (68, 74), (72, 74), (0, 75), (1, 75), (2, 75), (3, 75), (4, 75), (5, 75), (6, 75),
    (7, 75), (8, 75), (9, 75), (10, 75), (11, 75), (12, 75), (13, 75), (14, 75), (15, 75),
    (16, 75), (17, 75), (18, 75), (19, 75), (20, 76), (21, 76), (22, 76), (23, 76), (24, 76),
    (25, 76), (26, 76), (27, 76), (28, 76), (29, 76), (30, 76), (31, 76), (32, 76), (33, 76),
    (34, 76), (35, 76), (36, 76), (37, 76), (38, 76), (39, 76), (40, 76), (41, 76), (42, 76),
    (43, 76), (44, 76), (45, 76), (46, 76), (47, 76), (48, 76), (49, 76), (50, 76), (51, 76),
    (52, 76), (53, 76), (54, 76), (55, 76), (56, 76), (57, 76), (58, 76), (59, 76), (60, 76),
    (61, 76), (62, 76), (63, 76), (64, 76), (65, 76), (66, 76), (67, 76)]

theorem icosahedralPairs_eq : edgeList icosahedralCode = icosahedralPairs := by decide +kernel

/-- The generator indices of `icosahedralPairs`, packed. -/
def icosahedralIndex : IdxTable :=
  ⟨9, ofChunks [
      0, 0, 158329674399744, 0, 0, 0, 0, 0, 0, 10916730169670500352, 8466678677569, 0, 33587200, 0,
      0, 0, 0, 0, 0, 0, 595312239938895872, 4143972352, 0, 16801792, 0, 0, 0, 0, 0, 0, 0,
      9800125671569178624, 2035013, 0, 6301696, 0, 0, 0, 0, 0, 0, 0, 144085180416, 996, 0, 2100736,
      0, 0, 0, 0, 0, 0, 5044031582654955520, 9022212261455431680, 0, 0, 656512, 0, 0, 0, 0, 0, 0,
      0, 4423003715665920, 0, 0, 196960, 0, 0, 0, 0, 0, 0, 445857582880391168, 2168276516881, 0, 0,
      57448, 0, 0, 0, 0, 0, 0, 5188146770730811392, 1062931285, 0, 0, 16414, 0, 0, 0, 0, 0, 0,
      7782295580017197056, 521061, 0, 9223372036854775808, 4872, 0, 0, 0, 0, 0, 0,
      7867178594940747776, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2305843009213719808, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 1130297953362560, 0, 0, 0, 0, 0, 0, 0, 0, 0, 114841790497947648, 554050781184, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 39125021762781184, 271581184, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 133339,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 4614922980659560448, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      590939121417977856, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 289172334051328, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 141965656064, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 69468346, 0, 0, 0, 0, 0, 5629499534213120, 0,
      0, 0, 10907723114766944545, 17432631, 0, 0, 0, 0, 0, 1550998589931520, 0, 0, 0, 2369000896,
      8544, 0, 0, 0, 0, 0, 423002739048448, 0, 0, 83316593106354176, 3459010108641625744, 4, 0, 0,
      0, 0, 0, 114563957653504, 0, 0, 15300979733991260160, 37858384367583804, 0, 0, 0, 0, 0, 0,
      30844307636224, 0, 0, 5195676246490480640, 18554317535744, 0, 0, 0, 0, 0, 0, 8261906464768,
      0, 0, 2554583800872960, 9093251072, 0, 0, 0, 0, 0, 0, 2203184005120, 0, 0,
      1580764725166215936, 4456462, 0, 0, 0, 0, 0, 0, 585222848512, 0, 0, 127437063413825536, 2184,
      0, 0, 0, 0, 0, 0, 154912423936, 0, 21673573206720512, 1297099193047095736, 1, 0, 0, 0, 0, 0,
      0, 40879783936, 0, 4005529656080990208, 9675702324428948, 0, 0, 0, 0, 0, 0, 0, 10757865472,
      0, 1344043019027873792, 4741658861696, 0, 0, 0, 0, 0, 0, 0, 2823946240, 0,
      2693152577167556608, 2323651756, 0, 0, 0, 0, 0, 0, 0, 739606528, 0, 11062529857278706928,
      1138691, 0, 0, 0, 0, 0, 0, 0, 193306624, 0, 158568812, 558, 0, 0, 0, 0, 0, 0, 0, 50427904,
      5629499534213120, 5044047483160834163, 0, 0, 0, 0, 0, 0, 0, 0, 13132288, 0, 2471709936801408,
      0, 0, 0, 0, 0, 0, 0, 0, 3414400, 345035546248085504, 1211184601280, 0, 0, 0, 0, 0, 0, 0, 0,
      886432, 169576432140288, 593494016, 0, 0, 0, 0, 0, 0, 0, 0, 229816, 16889483848396570952,
      290816, 0, 0, 0, 0, 0, 0, 0, 0, 59506, 9231654131544883200, 142, 0, 0, 0, 0, 0, 0, 0,
      9223372036854775808, 13836518206723865629, 1288033554621550109, 0, 0, 0, 0, 0, 0, 0, 0,
      11529215046068469760, 15258604555856777095, 631119674343433, 0, 0, 0, 0, 0, 0, 0, 0,
      17870283321406128128, 89079133899850753, 309238617680, 0, 0, 0, 0, 0, 0, 0, 0,
      9367487224930631680, 14652320650161553676, 151519708, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31981568,
      74240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6917529027651502080, 36, 0, 0, 0, 0, 0, 0, 0, 0,
      12682136550675316736, 328762772798046215, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9223372036854775808,
      161078453469186, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22658735625207808, 78920024064, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 16642998272, 38666240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1794402976530432, 18944, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 5188672337288888320, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 83879543059776784, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 17592186044416000, 41094247088128, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      9223372036854775808, 20132659302, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9863198, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 1367343104, 4832, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6773413839565226992, 2, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 21392098338013184, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10479751790592, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 1442559255642112, 5133828096, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1065353216, 2514944, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 113799453474816, 1232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11132931539086606336,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 9223372036854775808, 5453577673769042, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      1125899906842624, 2671469658112, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9223372036854775808, 1308622854,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 16573246628723425280, 641025, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      17198698407789568, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42817, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11817445422220181504, 981]⟩

theorem icosahedralIndex_check : icosahedralIndex.checkFrom icosahedralCode.n 0 icosahedralPairs =
    true := by
  decide +kernel

/-- The edge-path presentation of `icosahedralCode`. -/
def icosahedralEdge : Pres :=
  ⟨314, [
    [0, 202, 189], [0, 512, 493], [2, 202, 191], [2, 512, 495], [4, 276, 265], [4, 514, 495],
    [6, 276, 267], [6, 514, 497], [8, 204, 193], [8, 516, 497], [10, 204, 195], [10, 516, 499],
    [12, 278, 269], [12, 518, 499], [14, 278, 271], [14, 518, 501], [16, 438, 427], [16, 520, 501],
    [18, 438, 429], [18, 520, 503], [20, 368, 359], [20, 522, 503], [22, 368, 361], [22, 522, 505],
    [24, 440, 431], [24, 524, 505], [26, 440, 433], [26, 524, 507], [28, 370, 363], [28, 526, 507],
    [30, 370, 365], [30, 526, 509], [32, 442, 435], [32, 528, 509], [34, 442, 437], [34, 528, 511],
    [36, 372, 353], [36, 530, 493], [38, 372, 367], [38, 530, 511], [40, 244, 207], [40, 580, 533],
    [42, 244, 209], [42, 580, 535], [44, 318, 283], [44, 582, 535], [46, 318, 285], [46, 582, 537],
    [48, 246, 211], [48, 584, 537], [50, 246, 213], [50, 584, 539], [52, 320, 287], [52, 586, 539],
    [54, 320, 289], [54, 586, 541], [56, 322, 289], [56, 588, 541], [58, 322, 291], [58, 588, 543],
    [60, 248, 217], [60, 590, 543], [62, 248, 219], [62, 590, 545], [64, 408, 381], [64, 592, 545],
    [66, 408, 383], [66, 592, 547], [68, 478, 453], [68, 594, 547], [70, 478, 455], [70, 594, 549],
    [72, 324, 295], [72, 596, 549], [74, 324, 297], [74, 596, 551], [76, 250, 223], [76, 598, 551],
    [78, 250, 225], [78, 598, 553], [80, 410, 387], [80, 600, 553], [82, 410, 389], [82, 600, 555],
    [84, 480, 459], [84, 602, 555], [86, 480, 461], [86, 602, 557], [88, 326, 301], [88, 604, 557],
    [90, 326, 303], [90, 604, 559], [92, 252, 229], [92, 606, 559], [94, 252, 231], [94, 606, 561],
    [96, 412, 393], [96, 608, 561], [98, 412, 395], [98, 608, 563], [100, 482, 465],
    [100, 610, 563], [102, 482, 467], [102, 610, 565], [104, 328, 307], [104, 612, 565],
    [106, 328, 309], [106, 612, 567], [108, 254, 235], [108, 614, 567], [110, 254, 237],
    [110, 614, 569], [112, 414, 399], [112, 616, 569], [114, 414, 401], [114, 616, 571],
    [116, 484, 471], [116, 618, 571], [118, 484, 473], [118, 618, 573], [120, 330, 313],
    [120, 620, 573], [122, 330, 315], [122, 620, 575], [124, 256, 241], [124, 622, 575],
    [126, 256, 243], [126, 622, 577], [128, 416, 405], [128, 624, 577], [130, 416, 407],
    [130, 624, 579], [132, 486, 445], [132, 626, 533], [134, 486, 477], [134, 626, 579],
    [136, 258, 189], [136, 332, 263], [136, 418, 353], [136, 488, 423], [138, 258, 193],
    [138, 332, 267], [138, 418, 355], [138, 488, 425], [140, 258, 197], [140, 332, 271],
    [140, 418, 357], [140, 488, 427], [142, 258, 199], [142, 332, 273], [142, 418, 361],
    [142, 488, 431], [144, 258, 201], [144, 332, 275], [144, 418, 365], [144, 488, 435],
    [146, 258, 207], [146, 332, 281], [146, 418, 375], [146, 488, 445], [148, 258, 211],
    [148, 332, 285], [148, 418, 377], [148, 488, 447], [150, 258, 215], [150, 332, 289],
    [150, 418, 379], [150, 488, 449], [152, 258, 219], [152, 332, 293], [152, 418, 381],
    [152, 488, 451], [154, 258, 221], [154, 332, 295], [154, 418, 385], [154, 488, 455],
    [156, 258, 225], [156, 332, 299], [156, 418, 387], [156, 488, 457], [158, 258, 227],
    [158, 332, 301], [158, 418, 391], [158, 488, 461], [160, 258, 231], [160, 332, 305],
    [160, 418, 393], [160, 488, 463], [162, 258, 233], [162, 332, 307], [162, 418, 397],
    [162, 488, 467], [164, 258, 237], [164, 332, 311], [164, 418, 399], [164, 488, 469],
    [166, 258, 239], [166, 332, 313], [166, 418, 403], [166, 488, 473], [168, 258, 243],
    [168, 332, 317], [168, 418, 405], [168, 488, 475], [170, 260, 191], [170, 334, 265],
    [172, 260, 195], [172, 334, 269], [174, 260, 209], [174, 334, 283], [176, 260, 213],
    [176, 334, 287], [178, 260, 217], [178, 334, 291], [180, 260, 223], [180, 334, 297],
    [182, 260, 229], [182, 334, 303], [184, 260, 235], [184, 334, 309], [186, 260, 241],
    [186, 334, 315], [336, 420, 359], [336, 490, 429], [338, 420, 363], [338, 490, 433],
    [340, 420, 367], [340, 490, 437], [342, 420, 383], [342, 490, 453], [344, 420, 389],
    [344, 490, 459], [346, 420, 395], [346, 490, 465], [348, 420, 401], [348, 490, 471],
    [350, 420, 407], [350, 490, 477], [2], [138], [194], [140], [358], [142], [362], [144], [38],
    [0], [276], [204], [278], [438], [368], [440], [370], [442], [36], [146], [208], [148], [212],
    [150], [216], [152], [382], [154], [222], [156], [388], [158], [228], [160], [394], [162],
    [234], [164], [400], [166], [240], [168], [406], [244], [318], [246], [320], [322], [248],
    [408], [478], [324], [250], [410], [480], [326], [252], [412], [482], [328], [254], [414],
    [484], [330], [256], [416], [486], [136], [260], [188], [262], [420], [352], [422], [492],
    [532]]⟩

theorem icosahedralEdge_eq : edgePres icosahedralCode icosahedralTree = icosahedralEdge := by
  rw [edgePres_eq_edgePresT icosahedralPairs_eq icosahedralIndex_check icosahedralTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

set_option maxRecDepth 20000 in
set_option linter.longDeclaration false in
/-- A derivation over `icosahedralEdge`. -/
def icosahedralDeriv : Derivation :=
  ⟨[
    [
      [0, 202, 189], [0, 512, 493], [2, 202, 191], [2, 512, 495], [4, 276, 265], [4, 514, 495],
      [6, 276, 267], [6, 514, 497], [8, 204, 193], [8, 516, 497], [10, 204, 195], [10, 516, 499],
      [12, 278, 269], [12, 518, 499], [14, 278, 271], [14, 518, 501]],
    [
      [16, 438, 427], [16, 520, 501], [18, 438, 429], [18, 520, 503], [20, 368, 359],
      [20, 522, 503], [22, 368, 361], [22, 522, 505], [24, 440, 431], [24, 524, 505],
      [26, 440, 433], [26, 524, 507], [28, 370, 363], [28, 526, 507], [30, 370, 365],
      [30, 526, 509]],
    [
      [32, 442, 435], [32, 528, 509], [34, 442, 437], [34, 528, 511], [36, 372, 353],
      [36, 530, 493], [38, 372, 367], [38, 530, 511], [40, 244, 207], [40, 580, 533],
      [42, 244, 209], [42, 580, 535], [44, 318, 283], [44, 582, 535], [46, 318, 285],
      [46, 582, 537]],
    [
      [48, 246, 211], [48, 584, 537], [50, 246, 213], [50, 584, 539], [52, 320, 287],
      [52, 586, 539], [54, 320, 289], [54, 586, 541], [56, 322, 289], [56, 588, 541],
      [58, 322, 291], [58, 588, 543], [60, 248, 217], [60, 590, 543], [62, 248, 219],
      [62, 590, 545]],
    [
      [64, 408, 381], [64, 592, 545], [66, 408, 383], [66, 592, 547], [68, 478, 453],
      [68, 594, 547], [70, 478, 455], [70, 594, 549], [72, 324, 295], [72, 596, 549],
      [74, 324, 297], [74, 596, 551], [76, 250, 223], [76, 598, 551], [78, 250, 225],
      [78, 598, 553]],
    [
      [80, 410, 387], [80, 600, 553], [82, 410, 389], [82, 600, 555], [84, 480, 459],
      [84, 602, 555], [86, 480, 461], [86, 602, 557], [88, 326, 301], [88, 604, 557],
      [90, 326, 303], [90, 604, 559], [92, 252, 229], [92, 606, 559], [94, 252, 231],
      [94, 606, 561]],
    [
      [96, 412, 393], [96, 608, 561], [98, 412, 395], [98, 608, 563], [100, 482, 465],
      [100, 610, 563], [102, 482, 467], [102, 610, 565], [104, 328, 307], [104, 612, 565],
      [106, 328, 309], [106, 612, 567], [108, 254, 235], [108, 614, 567], [110, 254, 237],
      [110, 614, 569]],
    [
      [112, 414, 399], [112, 616, 569], [114, 414, 401], [114, 616, 571], [116, 484, 471],
      [116, 618, 571], [118, 484, 473], [118, 618, 573], [120, 330, 313], [120, 620, 573],
      [122, 330, 315], [122, 620, 575], [124, 256, 241], [124, 622, 575], [126, 256, 243],
      [126, 622, 577]],
    [
      [128, 416, 405], [128, 624, 577], [130, 416, 407], [130, 624, 579], [132, 486, 445],
      [132, 626, 533], [134, 486, 477], [134, 626, 579], [136, 258, 189], [136, 332, 263],
      [136, 418, 353], [136, 488, 423], [138, 258, 193], [138, 332, 267], [138, 418, 355],
      [138, 488, 425]],
    [
      [140, 258, 197], [140, 332, 271], [140, 418, 357], [140, 488, 427], [142, 258, 199],
      [142, 332, 273], [142, 418, 361], [142, 488, 431], [144, 258, 201], [144, 332, 275],
      [144, 418, 365], [144, 488, 435], [146, 258, 207], [146, 332, 281], [146, 418, 375],
      [146, 488, 445]],
    [
      [148, 258, 211], [148, 332, 285], [148, 418, 377], [148, 488, 447], [150, 258, 215],
      [150, 332, 289], [150, 418, 379], [150, 488, 449], [152, 258, 219], [152, 332, 293],
      [152, 418, 381], [152, 488, 451], [154, 258, 221], [154, 332, 295], [154, 418, 385],
      [154, 488, 455]],
    [
      [156, 258, 225], [156, 332, 299], [156, 418, 387], [156, 488, 457], [158, 258, 227],
      [158, 332, 301], [158, 418, 391], [158, 488, 461], [160, 258, 231], [160, 332, 305],
      [160, 418, 393], [160, 488, 463], [162, 258, 233], [162, 332, 307], [162, 418, 397],
      [162, 488, 467]],
    [
      [164, 258, 237], [164, 332, 311], [164, 418, 399], [164, 488, 469], [166, 258, 239],
      [166, 332, 313], [166, 418, 403], [166, 488, 473], [168, 258, 243], [168, 332, 317],
      [168, 418, 405], [168, 488, 475], [170, 260, 191], [170, 334, 265], [172, 260, 195],
      [172, 334, 269]],
    [
      [174, 260, 209], [174, 334, 283], [176, 260, 213], [176, 334, 287], [178, 260, 217],
      [178, 334, 291], [180, 260, 223], [180, 334, 297], [182, 260, 229], [182, 334, 303],
      [184, 260, 235], [184, 334, 309], [186, 260, 241], [186, 334, 315], [336, 420, 359],
      [336, 490, 429]],
    [
      [338, 420, 363], [338, 490, 433], [340, 420, 367], [340, 490, 437], [342, 420, 383],
      [342, 490, 453], [344, 420, 389], [344, 490, 459], [346, 420, 395], [346, 490, 465],
      [348, 420, 401], [348, 490, 471], [350, 420, 407], [350, 490, 477], [2], [138]],
    [
      [194], [140], [358], [142], [362], [144], [38], [0], [276], [204], [278], [438], [368],
      [440], [370], [442]],
    [
      [36], [146], [208], [148], [212], [150], [216], [152], [382], [154], [222], [156], [388],
      [158], [228], [160]],
    [
      [394], [162], [234], [164], [400], [166], [240], [168], [406], [244], [318], [246], [320],
      [322], [248], [408]],
    [
      [478], [324], [250], [410], [480], [326], [252], [412], [482], [328], [254], [414], [484],
      [330], [256], [416]],
    [
      [486], [136], [260], [188], [262], [420], [352], [422], [492], [532], [202, 191], [512, 495],
      [258, 193], [332, 267], [418, 355], [488, 425]],
    [
      [10, 204], [172, 260], [258, 197], [332, 271], [418, 357], [488, 427], [20, 368], [336, 420],
      [258, 199], [332, 273], [418, 361], [488, 431], [28, 370], [338, 420], [258, 201], [332,
        275]],
    [
      [418, 365], [488, 435], [372, 367], [530, 511], [202, 189], [512, 493], [4, 265], [6, 267],
      [8, 193], [10], [516, 499], [12, 269], [14, 271], [16, 427], [18, 429], [20]],
    [
      [22, 361], [522, 503], [24, 431], [26, 433], [28], [30, 365], [526, 507], [32, 435],
      [34, 437], [372, 353], [530, 493], [258, 207], [332, 281], [418, 375], [488, 445], [42, 244]],
    [
      [174, 260], [258, 211], [332, 285], [418, 377], [488, 447], [50, 246], [176, 260],
      [258, 215], [332, 289], [418, 379], [488, 449], [60, 248], [178, 260], [258, 219],
      [332, 293], [418, 381]],
    [
      [488, 451], [66, 408], [342, 420], [258, 221], [332, 295], [418, 385], [488, 455], [76, 250],
      [180, 260], [258, 225], [332, 299], [418, 387], [488, 457], [82, 410], [344, 420], [258,
        227]],
    [
      [332, 301], [418, 391], [488, 461], [92, 252], [182, 260], [258, 231], [332, 305],
      [418, 393], [488, 463], [98, 412], [346, 420], [258, 233], [332, 307], [418, 397],
      [488, 467], [108, 254]],
    [
      [184, 260], [258, 237], [332, 311], [418, 399], [488, 469], [114, 414], [348, 420],
      [258, 239], [332, 313], [418, 403], [488, 473], [124, 256], [186, 260], [258, 243],
      [332, 317], [418, 405]],
    [
      [488, 475], [130, 416], [350, 420], [40, 207], [42], [580, 535], [44, 283], [46, 285],
      [48, 211], [50], [584, 539], [52, 287], [54, 289], [56, 289], [58, 291], [60]],
    [
      [62, 219], [590, 543], [64, 381], [66], [592, 547], [68, 453], [70, 455], [72, 295],
      [74, 297], [76], [78, 225], [598, 551], [80, 387], [82], [600, 555], [84, 459]],
    [
      [86, 461], [88, 301], [90, 303], [92], [94, 231], [606, 559], [96, 393], [98], [608, 563],
      [100, 465], [102, 467], [104, 307], [106, 309], [108], [110, 237], [614, 567]],
    [
      [112, 399], [114], [616, 571], [116, 471], [118, 473], [120, 313], [122, 315], [124],
      [126, 243], [622, 575], [128, 405], [130], [624, 579], [132, 445], [134, 477], [258, 189]],
    [
      [332, 263], [418, 353], [488, 423], [170, 191], [172], [174], [176], [178], [180], [182],
      [184], [186], [334, 269], [334, 283], [334, 287], [334, 291]],
    [
      [334, 297], [334, 303], [334, 309], [334, 315], [202], [258], [191], [190], [170], [193],
      [197], [199], [201], [207], [211], [215]],
    [
      [219], [221], [225], [227], [231], [233], [237], [239], [243], [192], [8], [516, 497], [196],
      [198], [200], [206]],
    [
      [40], [580, 533], [210], [48], [584, 537], [214], [218], [62], [590, 545], [220], [224],
      [78], [598, 553], [226], [230], [94]],
    [
      [606, 561], [232], [236], [110], [614, 569], [238], [242], [126], [622, 577], [334, 265],
      [332], [267], [271], [273], [275], [281]],
    [
      [285], [289], [293], [295], [299], [301], [305], [307], [311], [313], [317], [266], [6],
      [514, 497], [270], [14]],
    [
      [518, 501], [272], [274], [280], [284], [46], [582, 537], [288], [54], [56], [586, 541],
      [588, 541], [292], [294], [72], [596, 549]],
    [
      [298], [300], [88], [604, 557], [304], [306], [104], [612, 565], [310], [312], [120],
      [620, 573], [316], [336], [338], [340, 367]],
    [
      [342], [344], [346], [348], [350], [490, 429], [490, 433], [490, 453], [490, 459],
      [490, 465], [490, 471], [490, 477], [372], [418], [367], [366]],
    [
      [340], [355], [357], [361], [365], [375], [377], [379], [381], [385], [387], [391], [393],
      [397], [399], [403]],
    [
      [405], [354], [356], [360], [22], [522, 505], [364], [30], [526, 509], [374], [376], [378],
      [380], [64], [592, 545], [384]],
    [
      [386], [80], [600, 553], [390], [392], [96], [608, 561], [396], [398], [112], [616, 569],
      [402], [404], [128], [624, 577], [490, 437]],
    [
      [488], [425], [427], [431], [435], [445], [447], [449], [451], [455], [457], [461], [463],
      [467], [469], [473]],
    [
      [475], [424], [426], [16], [520, 501], [430], [24], [524, 505], [434], [32], [528, 509],
      [444], [132], [626, 533], [446], [448]],
    [
      [450], [454], [70], [594, 549], [456], [460], [86], [602, 557], [462], [466], [102],
      [610, 565], [468], [472], [118], [618, 573]],
    [
      [474], [512], [530], [495], [494], [4, 514], [511], [510], [34, 528], [580], [626], [535],
      [534], [44, 582], [134, 579], [264, 5]],
    [
      [334, 5], [514, 4], [5, 497], [496, 4], [516, 4], [5, 499], [498, 4], [12, 518, 4],
      [268, 13], [334, 13], [12, 500, 4], [428, 19], [490, 19], [502, 505], [504, 503], [524, 503]],
    [
      [26, 502, 507], [432, 27], [490, 27], [506, 509], [508, 507], [528, 507], [34, 506],
      [436, 35], [490, 35], [506, 34], [26, 502, 34], [282, 45], [334, 45], [582, 44], [45, 537],
      [536, 44]],
    [
      [584, 44], [45, 539], [538, 44], [52, 586, 44], [286, 53], [334, 53], [52, 540, 44],
      [58, 540, 543], [290, 59], [334, 59], [542, 545], [544, 543], [592, 543], [542, 547],
      [546, 543], [68, 594, 543]],
    [
      [452, 69], [490, 69], [68, 548, 543], [74, 548, 551], [296, 75], [334, 75], [550, 553],
      [552, 551], [600, 551], [550, 555], [554, 551], [84, 602, 551], [458, 85], [490, 85],
      [84, 556, 551], [90, 556, 559]],
    [
      [302, 91], [334, 91], [558, 561], [560, 559], [608, 559], [558, 563], [562, 559],
      [100, 610, 559], [464, 101], [490, 101], [100, 564, 559], [106, 564, 567], [308, 107],
      [334, 107], [566, 569], [568, 567]],
    [
      [616, 567], [566, 571], [570, 567], [116, 618, 567], [470, 117], [490, 117], [116, 572, 567],
      [314, 123], [334, 123], [574, 577], [576, 575], [624, 575], [574, 579], [578, 575],
      [134, 575], [476, 135]],
    [
      [490, 135], [574, 135], [4, 13], [4, 45], [4, 53], [4, 59], [4, 75], [4, 91], [4, 107],
      [4, 123], [12, 5], [4, 500, 4], [44, 5], [52, 540, 4], [52, 5], [4, 540, 4]],
    [
      [58, 5], [4, 540, 543], [74, 5], [4, 548, 551], [90, 5], [4, 556, 559], [106, 5],
      [4, 564, 567], [122, 5], [18, 27], [18, 35], [18, 69], [18, 85], [18, 101], [18, 117],
      [18, 135]],
    [
      [26, 19], [18, 502, 34], [34, 19], [18, 502, 18], [68, 19], [18, 548, 543], [84, 19],
      [18, 556, 551], [100, 19], [18, 564, 559], [116, 19], [18, 572, 567], [134, 19], [500, 4, 4],
      [502, 18, 18], [540, 4, 4]],
    [
      [5, 543], [542, 4], [18, 548, 4], [548, 4, 18], [4, 19, 5, 551], [556, 551, 18],
      [4, 19, 550, 559], [564, 559, 18], [4, 19, 558, 567], [572, 567, 18], [550, 4, 18, 5],
      [4, 19, 4, 19, 5, 559], [566, 559, 18, 5], [558, 4, 18, 5, 18, 5],
      [566, 4, 18, 5, 18, 5, 18, 5], [572, 4, 18, 5, 18, 5, 18, 5, 18]],
    [
      [564, 4, 18, 5, 18, 5, 18], [556, 4, 18, 5, 18], [574, 19], [476, 19], [578, 19], [624, 19],
      [576, 19], [622, 19], [314, 5], [620, 4, 18, 5, 18, 5, 18, 5, 18],
      [618, 4, 18, 5, 18, 5, 18, 5, 18], [470, 19], [570, 4, 18, 5, 18, 5, 18, 5],
      [616, 4, 18, 5, 18, 5, 18, 5], [568, 4, 18, 5, 18, 5, 18, 5], [614, 4, 18, 5, 18, 5, 18, 5]],
    [
      [308, 5], [612, 4, 18, 5, 18, 5, 18], [610, 4, 18, 5, 18, 5, 18], [464, 19],
      [562, 4, 18, 5, 18, 5], [608, 4, 18, 5, 18, 5], [560, 4, 18, 5, 18, 5],
      [606, 4, 18, 5, 18, 5], [302, 5], [604, 4, 18, 5, 18], [602, 4, 18, 5, 18], [458, 19],
      [554, 4, 18, 5], [600, 4, 18, 5], [552, 4, 18, 5], [598, 4, 18, 5]],
    [
      [296, 5], [596, 4, 18], [594, 4, 18], [452, 19], [546, 4], [592, 4], [544, 4], [590, 4],
      [290, 5], [588, 4, 4], [586, 4, 4], [286, 5], [538, 4], [584, 4], [536, 4], [582, 4]],
    [
      [282, 5], [506, 18], [436, 19], [528, 18], [508, 18], [526, 18], [432, 19], [524, 18, 18],
      [504, 18, 18], [522, 18, 18], [520, 4, 4], [518, 4, 4], [268, 5]]],
  [
    [⟨[], 238, true⟩, ⟨[], 2, false⟩], [⟨[], 238, true⟩, ⟨[], 3, false⟩],
    [⟨[], 239, true⟩, ⟨[], 140, false⟩], [⟨[], 239, true⟩, ⟨[], 141, false⟩],
    [⟨[], 239, true⟩, ⟨[], 142, false⟩], [⟨[], 239, true⟩, ⟨[], 143, false⟩],
    [⟨[10, 204, 195], 240, false⟩, ⟨[], 10, false⟩],
    [⟨[172, 260, 195], 240, false⟩, ⟨[], 206, false⟩], [⟨[], 241, true⟩, ⟨[], 144, false⟩],
    [⟨[], 241, true⟩, ⟨[], 145, false⟩], [⟨[], 241, true⟩, ⟨[], 146, false⟩],
    [⟨[], 241, true⟩, ⟨[], 147, false⟩], [⟨[20, 368, 359], 242, false⟩, ⟨[], 20, false⟩],
    [⟨[336, 420, 359], 242, false⟩, ⟨[], 222, false⟩], [⟨[], 243, true⟩, ⟨[], 148, false⟩],
    [⟨[], 243, true⟩, ⟨[], 149, false⟩], [⟨[], 243, true⟩, ⟨[], 150, false⟩],
    [⟨[], 243, true⟩, ⟨[], 151, false⟩], [⟨[28, 370, 363], 244, false⟩, ⟨[], 28, false⟩],
    [⟨[338, 420, 363], 244, false⟩, ⟨[], 224, false⟩], [⟨[], 245, true⟩, ⟨[], 152, false⟩],
    [⟨[], 245, true⟩, ⟨[], 153, false⟩], [⟨[], 245, true⟩, ⟨[], 154, false⟩],
    [⟨[], 245, true⟩, ⟨[], 155, false⟩], [⟨[], 246, true⟩, ⟨[], 38, false⟩],
    [⟨[], 246, true⟩, ⟨[], 39, false⟩], [⟨[], 247, true⟩, ⟨[], 0, false⟩],
    [⟨[], 247, true⟩, ⟨[], 1, false⟩], [⟨[4], 248, true⟩, ⟨[], 4, false⟩],
    [⟨[6], 248, true⟩, ⟨[], 6, false⟩], [⟨[8], 249, true⟩, ⟨[], 8, false⟩],
    [⟨[10], 249, true⟩, ⟨[], 320, false⟩], [⟨[], 345, true⟩, ⟨[], 11, false⟩],
    [⟨[12], 250, true⟩, ⟨[], 12, false⟩], [⟨[14], 250, true⟩, ⟨[], 14, false⟩],
    [⟨[16], 251, true⟩, ⟨[], 16, false⟩], [⟨[18], 251, true⟩, ⟨[], 18, false⟩],
    [⟨[20], 252, true⟩, ⟨[], 326, false⟩], [⟨[22], 252, true⟩, ⟨[], 22, false⟩],
    [⟨[], 351, true⟩, ⟨[], 21, false⟩], [⟨[24], 253, true⟩, ⟨[], 24, false⟩],
    [⟨[26], 253, true⟩, ⟨[], 26, false⟩], [⟨[28], 254, true⟩, ⟨[], 332, false⟩],
    [⟨[30], 254, true⟩, ⟨[], 30, false⟩], [⟨[], 356, true⟩, ⟨[], 29, false⟩],
    [⟨[32], 255, true⟩, ⟨[], 32, false⟩], [⟨[34], 255, true⟩, ⟨[], 34, false⟩],
    [⟨[], 256, true⟩, ⟨[], 36, false⟩], [⟨[], 256, true⟩, ⟨[], 37, false⟩],
    [⟨[], 257, true⟩, ⟨[], 156, false⟩], [⟨[], 257, true⟩, ⟨[], 157, false⟩],
    [⟨[], 257, true⟩, ⟨[], 158, false⟩], [⟨[], 257, true⟩, ⟨[], 159, false⟩],
    [⟨[42, 244, 209], 258, false⟩, ⟨[], 42, false⟩],
    [⟨[174, 260, 209], 258, false⟩, ⟨[], 208, false⟩], [⟨[], 259, true⟩, ⟨[], 160, false⟩],
    [⟨[], 259, true⟩, ⟨[], 161, false⟩], [⟨[], 259, true⟩, ⟨[], 162, false⟩],
    [⟨[], 259, true⟩, ⟨[], 163, false⟩], [⟨[50, 246, 213], 260, false⟩, ⟨[], 50, false⟩],
    [⟨[176, 260, 213], 260, false⟩, ⟨[], 210, false⟩], [⟨[], 261, true⟩, ⟨[], 164, false⟩],
    [⟨[], 261, true⟩, ⟨[], 165, false⟩], [⟨[], 261, true⟩, ⟨[], 166, false⟩],
    [⟨[], 261, true⟩, ⟨[], 167, false⟩], [⟨[60, 248, 217], 262, false⟩, ⟨[], 60, false⟩],
    [⟨[178, 260, 217], 262, false⟩, ⟨[], 212, false⟩], [⟨[], 263, true⟩, ⟨[], 168, false⟩],
    [⟨[], 263, true⟩, ⟨[], 169, false⟩], [⟨[], 263, true⟩, ⟨[], 170, false⟩],
    [⟨[], 263, true⟩, ⟨[], 171, false⟩], [⟨[66, 408, 383], 264, false⟩, ⟨[], 66, false⟩],
    [⟨[342, 420, 383], 264, false⟩, ⟨[], 228, false⟩], [⟨[], 265, true⟩, ⟨[], 172, false⟩],
    [⟨[], 265, true⟩, ⟨[], 173, false⟩], [⟨[], 265, true⟩, ⟨[], 174, false⟩],
    [⟨[], 265, true⟩, ⟨[], 175, false⟩], [⟨[76, 250, 223], 266, false⟩, ⟨[], 76, false⟩],
    [⟨[180, 260, 223], 266, false⟩, ⟨[], 214, false⟩], [⟨[], 267, true⟩, ⟨[], 176, false⟩],
    [⟨[], 267, true⟩, ⟨[], 177, false⟩], [⟨[], 267, true⟩, ⟨[], 178, false⟩],
    [⟨[], 267, true⟩, ⟨[], 179, false⟩], [⟨[82, 410, 389], 268, false⟩, ⟨[], 82, false⟩],
    [⟨[344, 420, 389], 268, false⟩, ⟨[], 230, false⟩], [⟨[], 269, true⟩, ⟨[], 180, false⟩],
    [⟨[], 269, true⟩, ⟨[], 181, false⟩], [⟨[], 269, true⟩, ⟨[], 182, false⟩],
    [⟨[], 269, true⟩, ⟨[], 183, false⟩], [⟨[92, 252, 229], 270, false⟩, ⟨[], 92, false⟩],
    [⟨[182, 260, 229], 270, false⟩, ⟨[], 216, false⟩], [⟨[], 271, true⟩, ⟨[], 184, false⟩],
    [⟨[], 271, true⟩, ⟨[], 185, false⟩], [⟨[], 271, true⟩, ⟨[], 186, false⟩],
    [⟨[], 271, true⟩, ⟨[], 187, false⟩], [⟨[98, 412, 395], 272, false⟩, ⟨[], 98, false⟩],
    [⟨[346, 420, 395], 272, false⟩, ⟨[], 232, false⟩], [⟨[], 273, true⟩, ⟨[], 188, false⟩],
    [⟨[], 273, true⟩, ⟨[], 189, false⟩], [⟨[], 273, true⟩, ⟨[], 190, false⟩],
    [⟨[], 273, true⟩, ⟨[], 191, false⟩], [⟨[108, 254, 235], 274, false⟩, ⟨[], 108, false⟩],
    [⟨[184, 260, 235], 274, false⟩, ⟨[], 218, false⟩], [⟨[], 275, true⟩, ⟨[], 192, false⟩],
    [⟨[], 275, true⟩, ⟨[], 193, false⟩], [⟨[], 275, true⟩, ⟨[], 194, false⟩],
    [⟨[], 275, true⟩, ⟨[], 195, false⟩], [⟨[114, 414, 401], 276, false⟩, ⟨[], 114, false⟩],
    [⟨[348, 420, 401], 276, false⟩, ⟨[], 234, false⟩], [⟨[], 277, true⟩, ⟨[], 196, false⟩],
    [⟨[], 277, true⟩, ⟨[], 197, false⟩], [⟨[], 277, true⟩, ⟨[], 198, false⟩],
    [⟨[], 277, true⟩, ⟨[], 199, false⟩], [⟨[124, 256, 241], 278, false⟩, ⟨[], 124, false⟩],
    [⟨[186, 260, 241], 278, false⟩, ⟨[], 220, false⟩], [⟨[], 279, true⟩, ⟨[], 200, false⟩],
    [⟨[], 279, true⟩, ⟨[], 201, false⟩], [⟨[], 279, true⟩, ⟨[], 202, false⟩],
    [⟨[], 279, true⟩, ⟨[], 203, false⟩], [⟨[130, 416, 407], 280, false⟩, ⟨[], 130, false⟩],
    [⟨[350, 420, 407], 280, false⟩, ⟨[], 236, false⟩], [⟨[40], 281, true⟩, ⟨[], 40, false⟩],
    [⟨[42], 281, true⟩, ⟨[], 367, false⟩], [⟨[], 436, true⟩, ⟨[], 43, false⟩],
    [⟨[44], 282, true⟩, ⟨[], 44, false⟩], [⟨[46], 282, true⟩, ⟨[], 46, false⟩],
    [⟨[48], 283, true⟩, ⟨[], 48, false⟩], [⟨[50], 283, true⟩, ⟨[], 373, false⟩],
    [⟨[], 441, true⟩, ⟨[], 51, false⟩], [⟨[52], 284, true⟩, ⟨[], 52, false⟩],
    [⟨[54], 284, true⟩, ⟨[], 54, false⟩], [⟨[56], 285, true⟩, ⟨[], 56, false⟩],
    [⟨[58], 285, true⟩, ⟨[], 58, false⟩], [⟨[60], 286, true⟩, ⟨[], 379, false⟩],
    [⟨[62], 286, true⟩, ⟨[], 62, false⟩], [⟨[], 447, true⟩, ⟨[], 61, false⟩],
    [⟨[64], 287, true⟩, ⟨[], 64, false⟩], [⟨[66], 287, true⟩, ⟨[], 385, false⟩],
    [⟨[], 451, true⟩, ⟨[], 67, false⟩], [⟨[68], 288, true⟩, ⟨[], 68, false⟩],
    [⟨[70], 288, true⟩, ⟨[], 70, false⟩], [⟨[72], 289, true⟩, ⟨[], 72, false⟩],
    [⟨[74], 289, true⟩, ⟨[], 74, false⟩], [⟨[76], 290, true⟩, ⟨[], 391, false⟩],
    [⟨[78], 290, true⟩, ⟨[], 78, false⟩], [⟨[], 457, true⟩, ⟨[], 77, false⟩],
    [⟨[80], 291, true⟩, ⟨[], 80, false⟩], [⟨[82], 291, true⟩, ⟨[], 397, false⟩],
    [⟨[], 461, true⟩, ⟨[], 83, false⟩], [⟨[84], 292, true⟩, ⟨[], 84, false⟩],
    [⟨[86], 292, true⟩, ⟨[], 86, false⟩], [⟨[88], 293, true⟩, ⟨[], 88, false⟩],
    [⟨[90], 293, true⟩, ⟨[], 90, false⟩], [⟨[92], 294, true⟩, ⟨[], 403, false⟩],
    [⟨[94], 294, true⟩, ⟨[], 94, false⟩], [⟨[], 467, true⟩, ⟨[], 93, false⟩],
    [⟨[96], 295, true⟩, ⟨[], 96, false⟩], [⟨[98], 295, true⟩, ⟨[], 409, false⟩],
    [⟨[], 471, true⟩, ⟨[], 99, false⟩], [⟨[100], 296, true⟩, ⟨[], 100, false⟩],
    [⟨[102], 296, true⟩, ⟨[], 102, false⟩], [⟨[104], 297, true⟩, ⟨[], 104, false⟩],
    [⟨[106], 297, true⟩, ⟨[], 106, false⟩], [⟨[108], 298, true⟩, ⟨[], 415, false⟩],
    [⟨[110], 298, true⟩, ⟨[], 110, false⟩], [⟨[], 477, true⟩, ⟨[], 109, false⟩],
    [⟨[112], 299, true⟩, ⟨[], 112, false⟩], [⟨[114], 299, true⟩, ⟨[], 421, false⟩],
    [⟨[], 481, true⟩, ⟨[], 115, false⟩], [⟨[116], 300, true⟩, ⟨[], 116, false⟩],
    [⟨[118], 300, true⟩, ⟨[], 118, false⟩], [⟨[120], 301, true⟩, ⟨[], 120, false⟩],
    [⟨[122], 301, true⟩, ⟨[], 122, false⟩], [⟨[124], 302, true⟩, ⟨[], 427, false⟩],
    [⟨[126], 302, true⟩, ⟨[], 126, false⟩], [⟨[], 487, true⟩, ⟨[], 125, false⟩],
    [⟨[128], 303, true⟩, ⟨[], 128, false⟩], [⟨[130], 303, true⟩, ⟨[], 433, false⟩],
    [⟨[], 491, true⟩, ⟨[], 131, false⟩], [⟨[132], 304, true⟩, ⟨[], 132, false⟩],
    [⟨[134], 304, true⟩, ⟨[], 134, false⟩], [⟨[], 305, true⟩, ⟨[], 136, false⟩],
    [⟨[], 305, true⟩, ⟨[], 137, false⟩], [⟨[], 305, true⟩, ⟨[], 138, false⟩],
    [⟨[], 305, true⟩, ⟨[], 139, false⟩], [⟨[170], 306, true⟩, ⟨[], 204, false⟩],
    [⟨[172], 306, true⟩, ⟨[], 321, false⟩], [⟨[174], 306, true⟩, ⟨[], 368, false⟩],
    [⟨[176], 306, true⟩, ⟨[], 374, false⟩], [⟨[178], 306, true⟩, ⟨[], 380, false⟩],
    [⟨[180], 306, true⟩, ⟨[], 392, false⟩], [⟨[182], 306, true⟩, ⟨[], 404, false⟩],
    [⟨[184], 306, true⟩, ⟨[], 416, false⟩], [⟨[186], 306, true⟩, ⟨[], 428, false⟩],
    [⟨[], 500, true⟩, ⟨[], 207, false⟩], [⟨[], 501, true⟩, ⟨[], 209, false⟩],
    [⟨[], 502, true⟩, ⟨[], 211, false⟩], [⟨[], 503, true⟩, ⟨[], 213, false⟩],
    [⟨[], 504, true⟩, ⟨[], 215, false⟩], [⟨[], 505, true⟩, ⟨[], 217, false⟩],
    [⟨[], 506, true⟩, ⟨[], 219, false⟩], [⟨[], 507, true⟩, ⟨[], 221, false⟩],
    [⟨[202, 189], 307, false⟩, ⟨[], 340, false⟩], [⟨[258, 189], 307, false⟩, ⟨[], 495, false⟩],
    [⟨[], 516, true⟩, ⟨[], 314, false⟩], [⟨[], 518, true⟩],
    [⟨[170, 191], 519, false⟩, ⟨[], 499, false⟩], [⟨[], 517, true⟩, ⟨[], 316, false⟩],
    [⟨[], 517, true⟩, ⟨[], 322, false⟩], [⟨[], 517, true⟩, ⟨[], 328, false⟩],
    [⟨[], 517, true⟩, ⟨[], 334, false⟩], [⟨[], 517, true⟩, ⟨[], 363, false⟩],
    [⟨[], 517, true⟩, ⟨[], 369, false⟩], [⟨[], 517, true⟩, ⟨[], 375, false⟩],
    [⟨[], 517, true⟩, ⟨[], 381, false⟩], [⟨[], 517, true⟩, ⟨[], 387, false⟩],
    [⟨[], 517, true⟩, ⟨[], 393, false⟩], [⟨[], 517, true⟩, ⟨[], 399, false⟩],
    [⟨[], 517, true⟩, ⟨[], 405, false⟩], [⟨[], 517, true⟩, ⟨[], 411, false⟩],
    [⟨[], 517, true⟩, ⟨[], 417, false⟩], [⟨[], 517, true⟩, ⟨[], 423, false⟩],
    [⟨[], 517, true⟩, ⟨[], 429, false⟩], [⟨[], 521, true⟩],
    [⟨[8, 193], 537, false⟩, ⟨[], 344, false⟩], [⟨[], 538, true⟩, ⟨[], 9, false⟩],
    [⟨[], 522, true⟩], [⟨[], 523, true⟩], [⟨[], 524, true⟩], [⟨[], 525, true⟩],
    [⟨[40, 207], 543, false⟩, ⟨[], 435, false⟩], [⟨[], 544, true⟩, ⟨[], 41, false⟩],
    [⟨[], 526, true⟩], [⟨[48, 211], 546, false⟩, ⟨[], 440, false⟩],
    [⟨[], 547, true⟩, ⟨[], 49, false⟩], [⟨[], 527, true⟩], [⟨[], 528, true⟩],
    [⟨[62, 219], 550, false⟩, ⟨[], 448, false⟩], [⟨[], 551, true⟩, ⟨[], 63, false⟩],
    [⟨[], 529, true⟩], [⟨[], 530, true⟩], [⟨[78, 225], 554, false⟩, ⟨[], 458, false⟩],
    [⟨[], 555, true⟩, ⟨[], 79, false⟩], [⟨[], 531, true⟩], [⟨[], 532, true⟩],
    [⟨[94, 231], 558, false⟩, ⟨[], 468, false⟩], [⟨[], 559, true⟩, ⟨[], 95, false⟩],
    [⟨[], 533, true⟩], [⟨[], 534, true⟩], [⟨[110, 237], 562, false⟩, ⟨[], 478, false⟩],
    [⟨[], 563, true⟩, ⟨[], 111, false⟩], [⟨[], 535, true⟩], [⟨[], 536, true⟩],
    [⟨[126, 243], 566, false⟩, ⟨[], 488, false⟩], [⟨[], 567, true⟩, ⟨[], 127, false⟩],
    [⟨[], 520, true⟩, ⟨[], 205, false⟩], [⟨[332, 263], 308, false⟩, ⟨[], 496, false⟩],
    [⟨[], 570, true⟩, ⟨[], 317, false⟩], [⟨[], 570, true⟩, ⟨[], 323, false⟩],
    [⟨[], 570, true⟩, ⟨[], 329, false⟩], [⟨[], 570, true⟩, ⟨[], 335, false⟩],
    [⟨[], 570, true⟩, ⟨[], 364, false⟩], [⟨[], 570, true⟩, ⟨[], 370, false⟩],
    [⟨[], 570, true⟩, ⟨[], 376, false⟩], [⟨[], 570, true⟩, ⟨[], 382, false⟩],
    [⟨[], 570, true⟩, ⟨[], 388, false⟩], [⟨[], 570, true⟩, ⟨[], 394, false⟩],
    [⟨[], 570, true⟩, ⟨[], 400, false⟩], [⟨[], 570, true⟩, ⟨[], 406, false⟩],
    [⟨[], 570, true⟩, ⟨[], 412, false⟩], [⟨[], 570, true⟩, ⟨[], 418, false⟩],
    [⟨[], 570, true⟩, ⟨[], 424, false⟩], [⟨[], 570, true⟩, ⟨[], 430, false⟩], [⟨[], 571, true⟩],
    [⟨[6, 267], 587, false⟩, ⟨[], 343, false⟩], [⟨[], 588, true⟩, ⟨[], 7, false⟩],
    [⟨[], 572, true⟩], [⟨[14, 271], 590, false⟩, ⟨[], 348, false⟩],
    [⟨[], 591, true⟩, ⟨[], 15, false⟩], [⟨[], 573, true⟩], [⟨[], 574, true⟩], [⟨[], 575, true⟩],
    [⟨[], 576, true⟩], [⟨[46, 285], 596, false⟩, ⟨[], 439, false⟩],
    [⟨[], 597, true⟩, ⟨[], 47, false⟩], [⟨[], 577, true⟩],
    [⟨[54, 289], 599, false⟩, ⟨[], 444, false⟩], [⟨[56, 289], 599, false⟩, ⟨[], 445, false⟩],
    [⟨[], 600, true⟩, ⟨[], 55, false⟩], [⟨[], 601, true⟩, ⟨[], 57, false⟩], [⟨[], 578, true⟩],
    [⟨[], 579, true⟩], [⟨[72, 295], 605, false⟩, ⟨[], 455, false⟩],
    [⟨[], 606, true⟩, ⟨[], 73, false⟩], [⟨[], 580, true⟩], [⟨[], 581, true⟩],
    [⟨[88, 301], 609, false⟩, ⟨[], 465, false⟩], [⟨[], 610, true⟩, ⟨[], 89, false⟩],
    [⟨[], 582, true⟩], [⟨[], 583, true⟩], [⟨[104, 307], 613, false⟩, ⟨[], 475, false⟩],
    [⟨[], 614, true⟩, ⟨[], 105, false⟩], [⟨[], 584, true⟩], [⟨[], 585, true⟩],
    [⟨[120, 313], 617, false⟩, ⟨[], 485, false⟩], [⟨[], 618, true⟩, ⟨[], 121, false⟩],
    [⟨[], 586, true⟩], [⟨[336], 309, true⟩, ⟨[], 327, false⟩],
    [⟨[338], 309, true⟩, ⟨[], 333, false⟩], [⟨[340], 309, true⟩, ⟨[], 226, false⟩],
    [⟨[342], 309, true⟩, ⟨[], 386, false⟩], [⟨[344], 309, true⟩, ⟨[], 398, false⟩],
    [⟨[346], 309, true⟩, ⟨[], 410, false⟩], [⟨[348], 309, true⟩, ⟨[], 422, false⟩],
    [⟨[350], 309, true⟩, ⟨[], 434, false⟩], [⟨[], 621, true⟩, ⟨[], 223, false⟩],
    [⟨[], 622, true⟩, ⟨[], 225, false⟩], [⟨[], 624, true⟩, ⟨[], 229, false⟩],
    [⟨[], 625, true⟩, ⟨[], 231, false⟩], [⟨[], 626, true⟩, ⟨[], 233, false⟩],
    [⟨[], 627, true⟩, ⟨[], 235, false⟩], [⟨[], 628, true⟩, ⟨[], 237, false⟩],
    [⟨[372, 353], 310, false⟩, ⟨[], 361, false⟩], [⟨[418, 353], 310, false⟩, ⟨[], 497, false⟩],
    [⟨[], 636, true⟩, ⟨[], 338, false⟩], [⟨[], 638, true⟩],
    [⟨[340, 367], 639, false⟩, ⟨[], 623, false⟩], [⟨[], 637, true⟩, ⟨[], 318, false⟩],
    [⟨[], 637, true⟩, ⟨[], 324, false⟩], [⟨[], 637, true⟩, ⟨[], 330, false⟩],
    [⟨[], 637, true⟩, ⟨[], 336, false⟩], [⟨[], 637, true⟩, ⟨[], 365, false⟩],
    [⟨[], 637, true⟩, ⟨[], 371, false⟩], [⟨[], 637, true⟩, ⟨[], 377, false⟩],
    [⟨[], 637, true⟩, ⟨[], 383, false⟩], [⟨[], 637, true⟩, ⟨[], 389, false⟩],
    [⟨[], 637, true⟩, ⟨[], 395, false⟩], [⟨[], 637, true⟩, ⟨[], 401, false⟩],
    [⟨[], 637, true⟩, ⟨[], 407, false⟩], [⟨[], 637, true⟩, ⟨[], 413, false⟩],
    [⟨[], 637, true⟩, ⟨[], 419, false⟩], [⟨[], 637, true⟩, ⟨[], 425, false⟩],
    [⟨[], 637, true⟩, ⟨[], 431, false⟩], [⟨[], 641, true⟩], [⟨[], 642, true⟩], [⟨[], 643, true⟩],
    [⟨[22, 361], 659, false⟩, ⟨[], 352, false⟩], [⟨[], 660, true⟩, ⟨[], 23, false⟩],
    [⟨[], 644, true⟩], [⟨[30, 365], 662, false⟩, ⟨[], 357, false⟩],
    [⟨[], 663, true⟩, ⟨[], 31, false⟩], [⟨[], 645, true⟩], [⟨[], 646, true⟩], [⟨[], 647, true⟩],
    [⟨[], 648, true⟩], [⟨[64, 381], 668, false⟩, ⟨[], 450, false⟩],
    [⟨[], 669, true⟩, ⟨[], 65, false⟩], [⟨[], 649, true⟩], [⟨[], 650, true⟩],
    [⟨[80, 387], 672, false⟩, ⟨[], 460, false⟩], [⟨[], 673, true⟩, ⟨[], 81, false⟩],
    [⟨[], 651, true⟩], [⟨[], 652, true⟩], [⟨[96, 393], 676, false⟩, ⟨[], 470, false⟩],
    [⟨[], 677, true⟩, ⟨[], 97, false⟩], [⟨[], 653, true⟩], [⟨[], 654, true⟩],
    [⟨[112, 399], 680, false⟩, ⟨[], 480, false⟩], [⟨[], 681, true⟩, ⟨[], 113, false⟩],
    [⟨[], 655, true⟩], [⟨[], 656, true⟩], [⟨[128, 405], 684, false⟩, ⟨[], 490, false⟩],
    [⟨[], 685, true⟩, ⟨[], 129, false⟩], [⟨[], 640, true⟩, ⟨[], 227, false⟩],
    [⟨[488, 423], 311, false⟩, ⟨[], 498, false⟩], [⟨[], 688, true⟩, ⟨[], 319, false⟩],
    [⟨[], 688, true⟩, ⟨[], 325, false⟩], [⟨[], 688, true⟩, ⟨[], 331, false⟩],
    [⟨[], 688, true⟩, ⟨[], 337, false⟩], [⟨[], 688, true⟩, ⟨[], 366, false⟩],
    [⟨[], 688, true⟩, ⟨[], 372, false⟩], [⟨[], 688, true⟩, ⟨[], 378, false⟩],
    [⟨[], 688, true⟩, ⟨[], 384, false⟩], [⟨[], 688, true⟩, ⟨[], 390, false⟩],
    [⟨[], 688, true⟩, ⟨[], 396, false⟩], [⟨[], 688, true⟩, ⟨[], 402, false⟩],
    [⟨[], 688, true⟩, ⟨[], 408, false⟩], [⟨[], 688, true⟩, ⟨[], 414, false⟩],
    [⟨[], 688, true⟩, ⟨[], 420, false⟩], [⟨[], 688, true⟩, ⟨[], 426, false⟩],
    [⟨[], 688, true⟩, ⟨[], 432, false⟩], [⟨[], 689, true⟩], [⟨[], 690, true⟩],
    [⟨[16, 427], 706, false⟩, ⟨[], 349, false⟩], [⟨[], 707, true⟩, ⟨[], 17, false⟩],
    [⟨[], 691, true⟩], [⟨[24, 431], 709, false⟩, ⟨[], 354, false⟩],
    [⟨[], 710, true⟩, ⟨[], 25, false⟩], [⟨[], 692, true⟩],
    [⟨[32, 435], 712, false⟩, ⟨[], 359, false⟩], [⟨[], 713, true⟩, ⟨[], 33, false⟩],
    [⟨[], 693, true⟩], [⟨[132, 445], 715, false⟩, ⟨[], 493, false⟩],
    [⟨[], 716, true⟩, ⟨[], 133, false⟩], [⟨[], 694, true⟩], [⟨[], 695, true⟩], [⟨[], 696, true⟩],
    [⟨[], 697, true⟩], [⟨[70, 455], 721, false⟩, ⟨[], 454, false⟩],
    [⟨[], 722, true⟩, ⟨[], 71, false⟩], [⟨[], 698, true⟩], [⟨[], 699, true⟩],
    [⟨[86, 461], 725, false⟩, ⟨[], 464, false⟩], [⟨[], 726, true⟩, ⟨[], 87, false⟩],
    [⟨[], 700, true⟩], [⟨[], 701, true⟩], [⟨[102, 467], 729, false⟩, ⟨[], 474, false⟩],
    [⟨[], 730, true⟩, ⟨[], 103, false⟩], [⟨[], 702, true⟩], [⟨[], 703, true⟩],
    [⟨[118, 473], 733, false⟩, ⟨[], 484, false⟩], [⟨[], 734, true⟩, ⟨[], 119, false⟩],
    [⟨[], 704, true⟩], [⟨[512, 493], 312, false⟩, ⟨[], 341, false⟩],
    [⟨[530, 493], 312, false⟩, ⟨[], 362, false⟩], [⟨[], 737, true⟩, ⟨[], 315, false⟩],
    [⟨[], 739, true⟩], [⟨[4, 514, 495], 740, false⟩, ⟨[], 5, false⟩],
    [⟨[], 738, true⟩, ⟨[], 339, false⟩], [⟨[], 742, true⟩],
    [⟨[34, 528, 511], 743, false⟩, ⟨[], 35, false⟩], [⟨[580, 533], 313, false⟩, ⟨[], 545, false⟩],
    [⟨[626, 533], 313, false⟩, ⟨[], 717, false⟩], [⟨[], 745, true⟩, ⟨[], 437, false⟩],
    [⟨[], 747, true⟩], [⟨[44, 582, 535], 748, false⟩, ⟨[], 45, false⟩],
    [⟨[134], 746, true⟩, ⟨[], 135, false⟩], [⟨[], 342, true⟩],
    [⟨[334, 265], 751, false⟩, ⟨[], 569, false⟩], [⟨[5], 741, false⟩],
    [⟨[], 753, true⟩, ⟨[], 589, false⟩], [⟨[], 754, true⟩],
    [⟨[516, 497], 755, false⟩, ⟨[], 539, false⟩], [⟨[], 756, true⟩, ⟨[], 346, false⟩],
    [⟨[], 757, true⟩], [⟨[12, 518, 499], 758, false⟩, ⟨[], 13, false⟩], [⟨[], 347, true⟩],
    [⟨[334, 269], 760, false⟩, ⟨[], 508, false⟩], [⟨[12], 592, true⟩, ⟨[], 759, false⟩],
    [⟨[], 350, true⟩], [⟨[490, 429], 763, false⟩, ⟨[], 629, false⟩],
    [⟨[], 353, true⟩, ⟨[], 661, false⟩], [⟨[], 765, true⟩],
    [⟨[524, 505], 766, false⟩, ⟨[], 711, false⟩], [⟨[26], 767, true⟩, ⟨[], 27, false⟩],
    [⟨[], 355, true⟩], [⟨[490, 433], 769, false⟩, ⟨[], 630, false⟩],
    [⟨[], 358, true⟩, ⟨[], 664, false⟩], [⟨[], 771, true⟩],
    [⟨[528, 509], 772, false⟩, ⟨[], 714, false⟩], [⟨[34], 773, true⟩, ⟨[], 744, false⟩],
    [⟨[], 360, true⟩], [⟨[490, 437], 775, false⟩, ⟨[], 687, false⟩], [⟨[35], 774, false⟩],
    [⟨[26, 502, 507], 777, false⟩, ⟨[], 768, false⟩], [⟨[], 438, true⟩],
    [⟨[334, 283], 779, false⟩, ⟨[], 509, false⟩], [⟨[45], 749, false⟩],
    [⟨[], 781, true⟩, ⟨[], 598, false⟩], [⟨[], 782, true⟩],
    [⟨[584, 537], 783, false⟩, ⟨[], 548, false⟩], [⟨[], 784, true⟩, ⟨[], 442, false⟩],
    [⟨[], 785, true⟩], [⟨[52, 586, 539], 786, false⟩, ⟨[], 53, false⟩], [⟨[], 443, true⟩],
    [⟨[334, 287], 788, false⟩, ⟨[], 510, false⟩], [⟨[52], 602, true⟩, ⟨[], 787, false⟩],
    [⟨[58], 603, true⟩, ⟨[], 59, false⟩], [⟨[], 446, true⟩],
    [⟨[334, 291], 792, false⟩, ⟨[], 511, false⟩], [⟨[], 449, true⟩, ⟨[], 552, false⟩],
    [⟨[], 794, true⟩], [⟨[592, 545], 795, false⟩, ⟨[], 670, false⟩],
    [⟨[], 796, true⟩, ⟨[], 452, false⟩], [⟨[], 797, true⟩],
    [⟨[68, 594, 547], 798, false⟩, ⟨[], 69, false⟩], [⟨[], 453, true⟩],
    [⟨[490, 453], 800, false⟩, ⟨[], 631, false⟩], [⟨[68], 723, true⟩, ⟨[], 799, false⟩],
    [⟨[74], 607, true⟩, ⟨[], 75, false⟩], [⟨[], 456, true⟩],
    [⟨[334, 297], 804, false⟩, ⟨[], 512, false⟩], [⟨[], 459, true⟩, ⟨[], 556, false⟩],
    [⟨[], 806, true⟩], [⟨[600, 553], 807, false⟩, ⟨[], 674, false⟩],
    [⟨[], 808, true⟩, ⟨[], 462, false⟩], [⟨[], 809, true⟩],
    [⟨[84, 602, 555], 810, false⟩, ⟨[], 85, false⟩], [⟨[], 463, true⟩],
    [⟨[490, 459], 812, false⟩, ⟨[], 632, false⟩], [⟨[84], 727, true⟩, ⟨[], 811, false⟩],
    [⟨[90], 611, true⟩, ⟨[], 91, false⟩], [⟨[], 466, true⟩],
    [⟨[334, 303], 816, false⟩, ⟨[], 513, false⟩], [⟨[], 469, true⟩, ⟨[], 560, false⟩],
    [⟨[], 818, true⟩], [⟨[608, 561], 819, false⟩, ⟨[], 678, false⟩],
    [⟨[], 820, true⟩, ⟨[], 472, false⟩], [⟨[], 821, true⟩],
    [⟨[100, 610, 563], 822, false⟩, ⟨[], 101, false⟩], [⟨[], 473, true⟩],
    [⟨[490, 465], 824, false⟩, ⟨[], 633, false⟩], [⟨[100], 731, true⟩, ⟨[], 823, false⟩],
    [⟨[106], 615, true⟩, ⟨[], 107, false⟩], [⟨[], 476, true⟩],
    [⟨[334, 309], 828, false⟩, ⟨[], 514, false⟩], [⟨[], 479, true⟩, ⟨[], 564, false⟩],
    [⟨[], 830, true⟩], [⟨[616, 569], 831, false⟩, ⟨[], 682, false⟩],
    [⟨[], 832, true⟩, ⟨[], 482, false⟩], [⟨[], 833, true⟩],
    [⟨[116, 618, 571], 834, false⟩, ⟨[], 117, false⟩], [⟨[], 483, true⟩],
    [⟨[490, 471], 836, false⟩, ⟨[], 634, false⟩], [⟨[116], 735, true⟩, ⟨[], 835, false⟩],
    [⟨[], 486, true⟩], [⟨[334, 315], 839, false⟩, ⟨[], 515, false⟩],
    [⟨[], 489, true⟩, ⟨[], 568, false⟩], [⟨[], 841, true⟩],
    [⟨[624, 577], 842, false⟩, ⟨[], 686, false⟩], [⟨[], 843, true⟩, ⟨[], 492, false⟩],
    [⟨[], 844, true⟩], [⟨[134, 579], 845, false⟩, ⟨[], 750, false⟩], [⟨[], 494, true⟩],
    [⟨[490, 477], 847, false⟩, ⟨[], 635, false⟩], [⟨[], 846, true⟩],
    [⟨[], 752, true⟩, ⟨[], 761, false⟩], [⟨[], 752, true⟩, ⟨[], 780, false⟩],
    [⟨[], 752, true⟩, ⟨[], 789, false⟩], [⟨[], 752, true⟩, ⟨[], 793, false⟩],
    [⟨[], 752, true⟩, ⟨[], 805, false⟩], [⟨[], 752, true⟩, ⟨[], 817, false⟩],
    [⟨[], 752, true⟩, ⟨[], 829, false⟩], [⟨[], 752, true⟩, ⟨[], 840, false⟩], [⟨[], 850, true⟩],
    [⟨[], 858, true⟩, ⟨[], 762, false⟩], [⟨[], 851, true⟩],
    [⟨[52, 540], 860, true⟩, ⟨[], 790, false⟩], [⟨[], 852, true⟩],
    [⟨[], 862, true⟩, ⟨[], 861, false⟩], [⟨[], 853, true⟩], [⟨[], 864, true⟩, ⟨[], 791, false⟩],
    [⟨[], 854, true⟩], [⟨[], 866, true⟩, ⟨[], 803, false⟩], [⟨[], 855, true⟩],
    [⟨[], 868, true⟩, ⟨[], 815, false⟩], [⟨[], 856, true⟩], [⟨[], 870, true⟩, ⟨[], 827, false⟩],
    [⟨[], 857, true⟩], [⟨[], 764, true⟩, ⟨[], 770, false⟩], [⟨[], 764, true⟩, ⟨[], 776, false⟩],
    [⟨[], 764, true⟩, ⟨[], 801, false⟩], [⟨[], 764, true⟩, ⟨[], 813, false⟩],
    [⟨[], 764, true⟩, ⟨[], 825, false⟩], [⟨[], 764, true⟩, ⟨[], 837, false⟩],
    [⟨[], 764, true⟩, ⟨[], 848, false⟩], [⟨[], 873, true⟩], [⟨[], 880, true⟩, ⟨[], 778, false⟩],
    [⟨[], 874, true⟩], [⟨[18, 502], 882, true⟩, ⟨[], 881, false⟩], [⟨[], 875, true⟩],
    [⟨[], 884, true⟩, ⟨[], 802, false⟩], [⟨[], 876, true⟩], [⟨[], 886, true⟩, ⟨[], 814, false⟩],
    [⟨[], 877, true⟩], [⟨[], 888, true⟩, ⟨[], 826, false⟩], [⟨[], 878, true⟩],
    [⟨[], 890, true⟩, ⟨[], 838, false⟩], [⟨[], 879, true⟩], [⟨[5], 859, false⟩],
    [⟨[19], 883, false⟩], [⟨[5], 863, false⟩], [⟨[4], 895, true⟩, ⟨[], 865, false⟩],
    [⟨[], 896, true⟩], [⟨[18, 548, 543], 897, false⟩, ⟨[], 885, false⟩], [⟨[19], 898, false⟩],
    [⟨[4], 899, true⟩, ⟨[], 867, false⟩], [⟨[19], 887, false⟩],
    [⟨[4], 901, true⟩, ⟨[], 869, false⟩], [⟨[19], 889, false⟩],
    [⟨[4], 903, true⟩, ⟨[], 871, false⟩], [⟨[19], 891, false⟩], [⟨[], 900, true⟩],
    [⟨[4, 19], 906, true⟩, ⟨[], 902, false⟩], [⟨[], 904, true⟩], [⟨[], 907, true⟩],
    [⟨[], 908, false⟩, ⟨[4, 19], 909, false⟩], [⟨[], 905, false⟩, ⟨[19], 910, false⟩],
    [⟨[], 903, false⟩, ⟨[19], 909, false⟩], [⟨[], 901, false⟩, ⟨[19], 906, false⟩],
    [⟨[], 849, false⟩, ⟨[], 892, false⟩], [⟨[], 847, false⟩, ⟨[], 892, false⟩],
    [⟨[], 845, false⟩, ⟨[], 914, false⟩], [⟨[], 843, false⟩, ⟨[], 914, false⟩],
    [⟨[], 842, false⟩, ⟨[], 914, false⟩], [⟨[], 489, false⟩, ⟨[], 914, false⟩],
    [⟨[], 839, false⟩, ⟨[], 872, false⟩], [⟨[], 619, false⟩, ⟨[], 911, false⟩],
    [⟨[], 735, false⟩, ⟨[], 911, false⟩], [⟨[], 836, false⟩, ⟨[], 890, false⟩],
    [⟨[], 834, false⟩, ⟨[], 910, false⟩], [⟨[], 832, false⟩, ⟨[], 910, false⟩],
    [⟨[], 831, false⟩, ⟨[], 910, false⟩], [⟨[], 479, false⟩, ⟨[], 910, false⟩],
    [⟨[], 828, false⟩, ⟨[], 870, false⟩], [⟨[], 615, false⟩, ⟨[], 912, false⟩],
    [⟨[], 731, false⟩, ⟨[], 912, false⟩], [⟨[], 824, false⟩, ⟨[], 888, false⟩],
    [⟨[], 822, false⟩, ⟨[], 909, false⟩], [⟨[], 820, false⟩, ⟨[], 909, false⟩],
    [⟨[], 819, false⟩, ⟨[], 909, false⟩], [⟨[], 469, false⟩, ⟨[], 909, false⟩],
    [⟨[], 816, false⟩, ⟨[], 868, false⟩], [⟨[], 611, false⟩, ⟨[], 913, false⟩],
    [⟨[], 727, false⟩, ⟨[], 913, false⟩], [⟨[], 812, false⟩, ⟨[], 886, false⟩],
    [⟨[], 810, false⟩, ⟨[], 906, false⟩], [⟨[], 808, false⟩, ⟨[], 906, false⟩],
    [⟨[], 807, false⟩, ⟨[], 906, false⟩], [⟨[], 459, false⟩, ⟨[], 906, false⟩],
    [⟨[], 804, false⟩, ⟨[], 866, false⟩], [⟨[], 607, false⟩, ⟨[], 899, false⟩],
    [⟨[], 723, false⟩, ⟨[], 899, false⟩], [⟨[], 800, false⟩, ⟨[], 884, false⟩],
    [⟨[], 798, false⟩, ⟨[], 897, false⟩], [⟨[], 796, false⟩, ⟨[], 897, false⟩],
    [⟨[], 795, false⟩, ⟨[], 897, false⟩], [⟨[], 449, false⟩, ⟨[], 897, false⟩],
    [⟨[], 792, false⟩, ⟨[], 864, false⟩], [⟨[], 603, false⟩, ⟨[], 895, false⟩],
    [⟨[], 602, false⟩, ⟨[], 895, false⟩], [⟨[], 788, false⟩, ⟨[], 862, false⟩],
    [⟨[], 786, false⟩, ⟨[45], 860, true⟩], [⟨[], 784, false⟩, ⟨[45], 860, true⟩],
    [⟨[], 783, false⟩, ⟨[45], 860, true⟩], [⟨[], 781, false⟩, ⟨[45], 860, true⟩],
    [⟨[], 779, false⟩, ⟨[], 860, false⟩], [⟨[], 777, false⟩, ⟨[35], 882, true⟩],
    [⟨[], 775, false⟩, ⟨[], 882, false⟩], [⟨[], 773, false⟩, ⟨[], 961, false⟩],
    [⟨[], 772, false⟩, ⟨[], 961, false⟩], [⟨[], 358, false⟩, ⟨[], 961, false⟩],
    [⟨[], 769, false⟩, ⟨[], 880, false⟩], [⟨[], 767, false⟩, ⟨[], 894, false⟩],
    [⟨[], 766, false⟩, ⟨[], 894, false⟩], [⟨[], 353, false⟩, ⟨[], 894, false⟩],
    [⟨[], 708, false⟩, ⟨[], 893, false⟩], [⟨[], 592, false⟩, ⟨[], 893, false⟩],
    [⟨[], 760, false⟩, ⟨[], 858, false⟩]]⟩

theorem icosahedralDeriv_check : icosahedralDeriv.check icosahedralEdge = true := by decide +kernel

theorem icosahedralTargetDeriv_check : (Derivation.ofRels icosahedralPres).check icosahedralPres =
    true := by
  decide +kernel

/-- A Tietze isomorphism from `icosahedralEdge` to `icosahedralPres`. -/
def icosahedralTietze : Tietze :=
  ⟨[
    [], [], [0], [], [], [], [0], [], [], [2], [], [], [], [2], [], [], [], [2], [], [], [], [],
    [0], [], [], [], [0], [], [], [0], [], [], [], [], [2], [], [], [0], [], [], [], [], [2], [],
    [], [0], [], [], [], [], [2], [], [], [0], [], [], [], [], [2], [], [], [0], [], [], [], [],
    [], [2], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [0], [], [0], [],
    [], [], [], [], [], [0], [], [0], [], [0], [], [], [0], [], [], [0], [], [], [0], [], [], [0],
    [], [], [], [], [], [], [], [], [], [0], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [2], [], [2], [], [2], [], [], [], [], [], [], [], [2], [],
    [], [2], [], [], [2], [], [], [2], [], [], [2], [], [], [], [], [], [], [2], [], [], [1], [1],
    [1, 1], [3, 3], [3, 3], [3], [3], [], [], [1], [1], [1, 1], [1, 1], [3, 3], [3, 3], [3], [3],
    [], [], [], [1], [1], [1, 1], [1], [1], [1], [3, 1], [0, 3, 1], [0, 3, 1], [0, 3, 1],
    [3, 0, 3, 1], [0, 3, 0, 3, 1], [0, 3, 0, 3, 1], [0, 3, 0, 3, 1], [3, 0, 3, 0, 3, 1],
    [0, 3, 0, 3, 0, 3, 1], [0, 3, 0, 3, 0, 3, 1], [0, 3, 0, 3, 0, 3, 1], [3, 0, 3, 0, 3, 0, 3, 1],
    [2], [2], [2], [], [1], [1], [1, 1], [1, 1], [1], [1], [3, 1], [3, 1], [0, 3, 1], [0, 3, 1],
    [3, 0, 3, 1], [3, 0, 3, 1], [0, 3, 0, 3, 1], [0, 3, 0, 3, 1], [3, 0, 3, 0, 3, 1],
    [3, 0, 3, 0, 3, 1], [0, 3, 0, 3, 0, 3, 1], [0, 3, 0, 3, 0, 3, 1], [3, 0, 3, 0, 3, 0, 3, 1],
    [3, 0, 3, 0, 3, 0, 3, 1], [2], [2], []],
  [
    [4], [18]],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [⟨[3, 3], 0, true⟩], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [⟨[2], 1, true⟩], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [
    [⟨[18, 18], 19, true⟩, ⟨[18, 18, 18], 970, false⟩, ⟨[18, 18, 18, 5, 5, 503], 894, true⟩],
    [⟨[19], 123, true⟩, ⟨[19], 872, false⟩, ⟨[19, 4], 921, false⟩, ⟨[19, 4, 19, 4, 19, 4, 19, 4,
      19, 5, 575], 914, true⟩]],
  [
    [⟨[], 247, true⟩], [⟨[], 238, true⟩], [], [⟨[], 588, true⟩], [⟨[], 538, true⟩],
    [⟨[], 345, true⟩], [⟨[], 858, true⟩], [⟨[], 591, true⟩], [⟨[], 707, true⟩], [],
    [⟨[], 351, true⟩], [⟨[], 660, true⟩], [⟨[], 710, true⟩], [⟨[], 880, true⟩], [⟨[], 356, true⟩],
    [⟨[], 663, true⟩], [⟨[], 713, true⟩], [⟨[], 882, true⟩], [⟨[], 256, true⟩], [⟨[], 246, true⟩],
    [⟨[], 544, true⟩], [⟨[], 436, true⟩], [⟨[], 860, true⟩], [⟨[], 597, true⟩], [⟨[], 547, true⟩],
    [⟨[], 441, true⟩], [⟨[], 862, true⟩], [⟨[], 600, true⟩], [⟨[], 601, true⟩], [⟨[], 864, true⟩],
    [⟨[], 447, true⟩], [⟨[], 551, true⟩], [⟨[], 669, true⟩], [⟨[], 451, true⟩], [⟨[], 884, true⟩],
    [⟨[], 722, true⟩], [⟨[], 606, true⟩], [⟨[], 866, true⟩], [⟨[], 457, true⟩], [⟨[], 555, true⟩],
    [⟨[], 673, true⟩], [⟨[], 461, true⟩], [⟨[], 886, true⟩], [⟨[], 726, true⟩], [⟨[], 610, true⟩],
    [⟨[], 868, true⟩], [⟨[], 467, true⟩], [⟨[], 559, true⟩], [⟨[], 677, true⟩], [⟨[], 471, true⟩],
    [⟨[], 888, true⟩], [⟨[], 730, true⟩], [⟨[], 614, true⟩], [⟨[], 870, true⟩], [⟨[], 477, true⟩],
    [⟨[], 563, true⟩], [⟨[], 681, true⟩], [⟨[], 481, true⟩], [⟨[], 890, true⟩], [⟨[], 734, true⟩],
    [⟨[], 618, true⟩], [⟨[], 872, true⟩], [⟨[], 487, true⟩], [⟨[], 567, true⟩], [⟨[], 685, true⟩],
    [⟨[], 491, true⟩], [⟨[], 716, true⟩], [⟨[], 892, true⟩], [⟨[], 305, true⟩], [⟨[], 239, true⟩],
    [⟨[], 241, true⟩], [⟨[], 243, true⟩], [⟨[], 245, true⟩], [⟨[], 257, true⟩], [⟨[], 259, true⟩],
    [⟨[], 261, true⟩], [⟨[], 263, true⟩], [⟨[], 265, true⟩], [⟨[], 267, true⟩], [⟨[], 269, true⟩],
    [⟨[], 271, true⟩], [⟨[], 273, true⟩], [⟨[], 275, true⟩], [⟨[], 277, true⟩], [⟨[], 279, true⟩],
    [⟨[], 520, true⟩], [⟨[], 500, true⟩], [⟨[], 501, true⟩], [⟨[], 502, true⟩], [⟨[], 503, true⟩],
    [⟨[], 504, true⟩], [⟨[], 505, true⟩], [⟨[], 506, true⟩], [⟨[], 507, true⟩], [⟨[], 307, true⟩],
    [⟨[], 519, true⟩], [⟨[], 537, true⟩], [⟨[], 240, true⟩], [⟨[], 540, true⟩], [⟨[], 541, true⟩],
    [⟨[], 542, true⟩], [⟨[], 516, true⟩], [⟨[], 249, true⟩], [⟨[], 543, true⟩], [⟨[], 258, true⟩],
    [⟨[], 546, true⟩], [⟨[], 260, true⟩], [⟨[], 549, true⟩], [⟨[], 262, true⟩], [⟨[], 550, true⟩],
    [⟨[], 553, true⟩], [⟨[], 266, true⟩], [⟨[], 554, true⟩], [⟨[], 557, true⟩], [⟨[], 270, true⟩],
    [⟨[], 558, true⟩], [⟨[], 561, true⟩], [⟨[], 274, true⟩], [⟨[], 562, true⟩], [⟨[], 565, true⟩],
    [⟨[], 278, true⟩], [⟨[], 566, true⟩], [⟨[], 281, true⟩], [⟨[], 283, true⟩], [⟨[], 286, true⟩],
    [⟨[], 290, true⟩], [⟨[], 294, true⟩], [⟨[], 298, true⟩], [⟨[], 302, true⟩], [⟨[], 517, true⟩],
    [⟨[], 306, true⟩], [⟨[], 308, true⟩], [⟨[], 751, true⟩], [⟨[], 587, true⟩], [⟨[], 972, true⟩],
    [⟨[], 590, true⟩], [⟨[], 593, true⟩], [⟨[], 594, true⟩], [⟨[], 248, true⟩], [⟨[], 250, true⟩],
    [⟨[], 595, true⟩], [⟨[], 960, true⟩], [⟨[], 596, true⟩], [⟨[], 955, true⟩], [⟨[], 599, true⟩],
    [⟨[], 952, true⟩], [⟨[], 604, true⟩], [⟨[], 605, true⟩], [⟨[], 944, true⟩], [⟨[], 608, true⟩],
    [⟨[], 609, true⟩], [⟨[], 936, true⟩], [⟨[], 612, true⟩], [⟨[], 613, true⟩], [⟨[], 928, true⟩],
    [⟨[], 616, true⟩], [⟨[], 617, true⟩], [⟨[], 920, true⟩], [⟨[], 620, true⟩], [⟨[], 282, true⟩],
    [⟨[], 284, true⟩], [⟨[], 285, true⟩], [⟨[], 289, true⟩], [⟨[], 293, true⟩], [⟨[], 297, true⟩],
    [⟨[], 301, true⟩], [⟨[], 570, true⟩], [⟨[], 752, true⟩], [⟨[], 621, true⟩], [⟨[], 622, true⟩],
    [⟨[], 640, true⟩], [⟨[], 624, true⟩], [⟨[], 625, true⟩], [⟨[], 626, true⟩], [⟨[], 627, true⟩],
    [⟨[], 628, true⟩], [⟨[], 310, true⟩], [⟨[], 657, true⟩], [⟨[], 658, true⟩], [⟨[], 242, true⟩],
    [⟨[], 659, true⟩], [⟨[], 244, true⟩], [⟨[], 662, true⟩], [⟨[], 639, true⟩], [⟨[], 252, true⟩],
    [⟨[], 254, true⟩], [⟨[], 636, true⟩], [⟨[], 665, true⟩], [⟨[], 666, true⟩], [⟨[], 667, true⟩],
    [⟨[], 668, true⟩], [⟨[], 264, true⟩], [⟨[], 671, true⟩], [⟨[], 672, true⟩], [⟨[], 268, true⟩],
    [⟨[], 675, true⟩], [⟨[], 676, true⟩], [⟨[], 272, true⟩], [⟨[], 679, true⟩], [⟨[], 680, true⟩],
    [⟨[], 276, true⟩], [⟨[], 683, true⟩], [⟨[], 684, true⟩], [⟨[], 280, true⟩], [⟨[], 287, true⟩],
    [⟨[], 291, true⟩], [⟨[], 295, true⟩], [⟨[], 299, true⟩], [⟨[], 303, true⟩], [⟨[], 637, true⟩],
    [⟨[], 309, true⟩], [⟨[], 311, true⟩], [⟨[], 705, true⟩], [⟨[], 706, true⟩], [⟨[], 763, true⟩],
    [⟨[], 709, true⟩], [⟨[], 966, true⟩], [⟨[], 712, true⟩], [⟨[], 962, true⟩], [⟨[], 251, true⟩],
    [⟨[], 253, true⟩], [⟨[], 255, true⟩], [⟨[], 715, true⟩], [⟨[], 718, true⟩], [⟨[], 719, true⟩],
    [⟨[], 720, true⟩], [⟨[], 947, true⟩], [⟨[], 721, true⟩], [⟨[], 724, true⟩], [⟨[], 939, true⟩],
    [⟨[], 725, true⟩], [⟨[], 728, true⟩], [⟨[], 931, true⟩], [⟨[], 729, true⟩], [⟨[], 732, true⟩],
    [⟨[], 923, true⟩], [⟨[], 733, true⟩], [⟨[], 736, true⟩], [⟨[], 915, true⟩], [⟨[], 288, true⟩],
    [⟨[], 292, true⟩], [⟨[], 296, true⟩], [⟨[], 300, true⟩], [⟨[], 304, true⟩], [⟨[], 688, true⟩],
    [⟨[], 764, true⟩], [⟨[], 312, true⟩], [⟨[], 740, true⟩], [⟨[], 755, true⟩], [⟨[], 758, true⟩],
    [⟨[], 893, true⟩], [⟨[], 894, true⟩], [⟨[], 968, true⟩], [⟨[], 961, true⟩], [⟨[], 964, true⟩],
    [⟨[], 743, true⟩], [⟨[], 737, true⟩], [⟨[], 753, true⟩], [⟨[], 756, true⟩], [⟨[], 971, true⟩],
    [⟨[], 970, true⟩], [⟨[], 969, true⟩], [⟨[], 967, true⟩], [⟨[], 965, true⟩], [⟨[], 963, true⟩],
    [⟨[], 738, true⟩], [⟨[], 313, true⟩], [⟨[], 748, true⟩], [⟨[], 958, true⟩], [⟨[], 956, true⟩],
    [⟨[], 895, true⟩], [⟨[], 897, true⟩], [⟨[], 950, true⟩], [⟨[], 948, true⟩], [⟨[], 899, true⟩],
    [⟨[], 906, true⟩], [⟨[], 942, true⟩], [⟨[], 940, true⟩], [⟨[], 913, true⟩], [⟨[], 909, true⟩],
    [⟨[], 934, true⟩], [⟨[], 932, true⟩], [⟨[], 912, true⟩], [⟨[], 910, true⟩], [⟨[], 926, true⟩],
    [⟨[], 924, true⟩], [⟨[], 911, true⟩], [⟨[], 914, true⟩], [⟨[], 918, true⟩], [⟨[], 916, true⟩],
    [⟨[], 745, true⟩], [⟨[], 959, true⟩], [⟨[], 957, true⟩], [⟨[], 954, true⟩], [⟨[], 953, true⟩],
    [⟨[], 951, true⟩], [⟨[], 949, true⟩], [⟨[], 946, true⟩], [⟨[], 945, true⟩], [⟨[], 943, true⟩],
    [⟨[], 941, true⟩], [⟨[], 938, true⟩], [⟨[], 937, true⟩], [⟨[], 935, true⟩], [⟨[], 933, true⟩],
    [⟨[], 930, true⟩], [⟨[], 929, true⟩], [⟨[], 927, true⟩], [⟨[], 925, true⟩], [⟨[], 922, true⟩],
    [⟨[], 921, true⟩], [⟨[], 919, true⟩], [⟨[], 917, true⟩], [⟨[], 746, true⟩]],
  [
    [], []]⟩

theorem icosahedralTietze_check :
    icosahedralTietze.check icosahedralEdge icosahedralPres icosahedralDeriv (Derivation.ofRels
      icosahedralPres) = true := by
  decide +kernel

/-- The space of `icosahedralCode` is path-connected. -/
theorem icosahedral_pathConnectedSpace : PathConnectedSpace icosahedralCode.Space :=
  pathConnectedSpace icosahedralTree icosahedralTree_check

/-- The fundamental group of `icosahedralCode` is presented by `icosahedralPres`. -/
noncomputable def icosahedralPi1 :
    FundamentalGroup icosahedralCode.Space (icosahedralTree.rootPoint icosahedralTree_check) ≃*
      icosahedralPres.Group :=
  (fundamentalGroupMulEquiv icosahedralTree icosahedralTree_check).trans <|
    (Pres.congrMulEquiv icosahedralEdge_eq).trans <|
      Tietze.mulEquiv icosahedralDeriv_check icosahedralTargetDeriv_check icosahedralTietze_check

/-- The four fundamental-group coordinates of `icosahedralCode`. -/
theorem icosahedral_pi1Values : (⟨false, false, true,
    false⟩ : Pi1Values).Agrees icosahedralCode.Space :=
  haveI := icosahedral_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv icosahedralPi1 _
    (iff_of_false (not_subsingleton_of_card icosahedralPres_card.2 (by decide)) Bool.false_ne_true)
    (iff_of_false (not_comm_of_ne icosahedralPres_not_commute) Bool.false_ne_true)
    (iff_of_true (icosahedralPres_card.1) rfl)
    (iff_of_false (icosahedralPres_not_torsionFree) Bool.false_ne_true)

end TopologyByExample.FinitePoset.Pi1Cert.Examples

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0FullPi1CertSphere
section _Consolidated_007

/-!
# The fundamental group of the non-Hausdorff suspension of the four-point circle (a sphere)

Generated by `tools/finite_t0_pi1_certificates.py`; do not edit by hand.

The space is the code `sphereCode` (6 points), the core of the model. Its fundamental group is
computed from the edge-path presentation `sphereEdge` (`Pi1Cert.edgePres`, 12 generators and 13
relators) with the BFS spanning tree `sphereTree`; a derivation `sphereDeriv` (16 lemmas) and a
Tietze certificate `sphereTietze` identify it with `trivialPres` (defined below), all checked by
`decide +kernel`. The four fundamental-group coordinates are recorded in `sphere_pi1Values`: simply
connected: true, abelian π₁: true, finite π₁: true, torsion-free π₁: true.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

/-- The trivial group, with no generators. -/
def trivialPres : Pres := ⟨0, []⟩

/-- The space: the non-Hausdorff suspension of the four-point circle (a sphere). -/
def sphereCode : Code :=
  ⟨[
    1, 2, 7, 11, 31, 47], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `sphereCode`. -/
def sphereTree : TreeData :=
  ⟨0,
  [
    0, 2, 0, 0, 0, 0],
  [
    0, 2, 1, 1, 1, 1]⟩

theorem sphereTree_check : sphereTree.check sphereCode = true := by decide +kernel

/-- The strictly comparable pairs of `sphereCode`. -/
def spherePairs : List (ℕ × ℕ) :=
  [
    (0, 2), (1, 2), (0, 3), (1, 3), (0, 4), (1, 4), (2, 4), (3, 4), (0, 5), (1, 5), (2, 5), (3, 5)]

theorem spherePairs_eq : edgeList sphereCode = spherePairs := by decide +kernel

/-- The generator indices of `spherePairs`, packed. -/
def sphereIndex : IdxTable :=
  ⟨4, ofChunks [
      164037694595072, 3070230694]⟩

theorem sphereIndex_check : sphereIndex.checkFrom sphereCode.n 0 spherePairs = true := by
  decide +kernel

/-- The edge-path presentation of `sphereCode`. -/
def sphereEdge : Pres :=
  ⟨12, [
    [0, 12, 9], [0, 20, 17], [2, 12, 11], [2, 20, 19], [4, 14, 9], [4, 22, 17], [6, 14, 11],
    [6, 22, 19], [2], [0], [4], [8], [16]]⟩

theorem sphereEdge_eq : edgePres sphereCode sphereTree = sphereEdge := by
  rw [edgePres_eq_edgePresT spherePairs_eq sphereIndex_check sphereTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

/-- A derivation over `sphereEdge`. -/
def sphereDeriv : Derivation :=
  ⟨[
    [
      [0, 12, 9], [0, 20, 17], [2, 12, 11], [2, 20, 19], [4, 14, 9], [4, 22, 17], [6, 14, 11],
      [6, 22, 19], [2], [0], [4], [8], [16], [12, 11], [20, 19], [12, 9]],
    [
      [20, 17], [14, 9], [22, 17], [12], [14], [11], [10], [6, 14], [6], [20], [22], [19], [18]]],
  [
    [⟨[], 8, true⟩, ⟨[], 2, false⟩], [⟨[], 8, true⟩, ⟨[], 3, false⟩],
    [⟨[], 9, true⟩, ⟨[], 0, false⟩], [⟨[], 9, true⟩, ⟨[], 1, false⟩],
    [⟨[], 10, true⟩, ⟨[], 4, false⟩], [⟨[], 10, true⟩, ⟨[], 5, false⟩],
    [⟨[12, 9], 11, false⟩, ⟨[], 15, false⟩], [⟨[14, 9], 11, false⟩, ⟨[], 17, false⟩],
    [⟨[], 19, true⟩, ⟨[], 13, false⟩], [⟨[], 21, true⟩],
    [⟨[6, 14, 11], 22, false⟩, ⟨[], 6, false⟩], [⟨[6], 20, true⟩, ⟨[], 23, false⟩],
    [⟨[20, 17], 12, false⟩, ⟨[], 16, false⟩], [⟨[22, 17], 12, false⟩, ⟨[], 18, false⟩],
    [⟨[], 25, true⟩, ⟨[], 14, false⟩], [⟨[], 27, true⟩]]⟩

theorem sphereDeriv_check : sphereDeriv.check sphereEdge = true := by decide +kernel

theorem sphereTargetDeriv_check : (Derivation.ofRels trivialPres).check trivialPres = true := by
  decide +kernel

/-- A Tietze isomorphism from `sphereEdge` to `trivialPres`. -/
def sphereTietze : Tietze :=
  ⟨[
    [], [], [], [], [], [], [], [], [], [], [], []],
  [],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], []],
  [],
  [
    [⟨[], 9, true⟩], [⟨[], 8, true⟩], [⟨[], 10, true⟩], [⟨[], 24, true⟩], [⟨[], 11, true⟩],
    [⟨[], 22, true⟩], [⟨[], 19, true⟩], [⟨[], 20, true⟩], [⟨[], 12, true⟩], [⟨[], 28, true⟩],
    [⟨[], 25, true⟩], [⟨[], 26, true⟩]],
  []⟩

theorem sphereTietze_check :
    sphereTietze.check sphereEdge trivialPres sphereDeriv (Derivation.ofRels trivialPres) = true :=
      by
  decide +kernel

/-- The space of `sphereCode` is path-connected. -/
theorem sphere_pathConnectedSpace : PathConnectedSpace sphereCode.Space :=
  pathConnectedSpace sphereTree sphereTree_check

/-- The fundamental group of `sphereCode` is presented by `trivialPres`. -/
noncomputable def spherePi1 :
    FundamentalGroup sphereCode.Space (sphereTree.rootPoint sphereTree_check) ≃* trivialPres.Group
      :=
  (fundamentalGroupMulEquiv sphereTree sphereTree_check).trans <|
    (Pres.congrMulEquiv sphereEdge_eq).trans <|
      Tietze.mulEquiv sphereDeriv_check sphereTargetDeriv_check sphereTietze_check

/-- The four fundamental-group coordinates of `sphereCode`. -/
theorem sphere_pi1Values : (⟨true, true, true, true⟩ : Pi1Values).Agrees sphereCode.Space :=
  haveI := sphere_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv spherePi1 _
    (iff_of_true (subsingleton_of_trivialCheck sphereTargetDeriv_check (cl := []) (by
      decide +kernel)) rfl)
    (iff_of_true (comm_of_subsingleton (subsingleton_of_trivialCheck sphereTargetDeriv_check (cl :=
      []) (by decide +kernel))) rfl)
    (iff_of_true (finite_of_subsingleton (subsingleton_of_trivialCheck sphereTargetDeriv_check (cl
      := []) (by decide +kernel))) rfl)
    (iff_of_true (torsionFree_of_subsingleton (subsingleton_of_trivialCheck sphereTargetDeriv_check
      (cl := []) (by decide +kernel))) rfl)

end TopologyByExample.FinitePoset.Pi1Cert.Examples

end

end _Consolidated_007

-- Source: TopologyByExample.Wip.FiniteT0ReductionGroupCover
section _Consolidated_008

/-!
# Integral weights on finite actions of presented groups

A finite permutation action of a presented group admits a lift to an action on the
product of the finite set with `ℤ` if each generator is given a translation weight at
each point and all the relators have weight zero at every point. A word fixing a point
in the finite action and having nonzero translation weight there has infinite order.

This certifies witnesses arising from positive first Betti number of a finite cover of a
presentation complex. The certificate uses an integral cocycle and a closed path on which
it is nonzero. Verifying them uses only the relators and the permutation action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

/-- An integral weight on each oriented generator edge in a finite permutation action.
The weight on a reversed edge is the negative of the weight on the corresponding edge. -/
structure CoverWeight where
  /-- The permutation action. -/
  rep : PermRep
  /-- The weight of the edge for generator `s` starting at `i` is entry `[s][i]`. -/
  weights : List (List ℤ)

namespace CoverWeight

variable (C : CoverWeight)

/-- The weight of a single step, with the reverse edge read from its other endpoint. -/
def step (l i : ℕ) : ℤ :=
  if l / 2 < C.rep.fwd.length then
    let row := C.weights.getD (l / 2) []
    if l % 2 = 0 then row.getD i 0 else -row.getD (C.rep.act l i) 0
  else 0

/-- The sum of the weights on a lifted word, read right to left as in `PermRep.trace`. -/
def wordWeight (C : CoverWeight) : List ℕ → ℕ → ℤ
  | [], _ => 0
  | l :: w, i => wordWeight C w i + C.step l (C.rep.trace w i)

/-- Each lifted relator has weight zero. -/
def check (P : Pres) : Bool :=
  P.rels.all fun r => (List.range C.rep.deg).all fun i => decide (C.wordWeight r i = 0)

variable {C} {P : Pres}

theorem step_inv (h : C.rep.check P = true) (l : ℕ) {i : ℕ} (hi : i < C.rep.deg) :
    C.step (inv l) (C.rep.act l i) = -C.step l i := by
  unfold step
  rw [inv_div_two, PermRep.act_inv_act h l hi]
  rcases Nat.mod_two_eq_zero_or_one l with he | ho
  · have hi' : inv l % 2 ≠ 0 := by unfold inv; omega
    split <;> simp_all
  · have hi' : inv l % 2 = 0 := by unfold inv; omega
    split <;> simp_all

/-- A letter acts on a point and adds its edge weight to the integer coordinate. -/
def equivOf (h : C.rep.check P = true) (l : ℕ) : Equiv.Perm (Fin C.rep.deg × ℤ) where
  toFun p := (C.rep.permOf h l p.1, p.2 + C.step l p.1.val)
  invFun p := (C.rep.permOf h (inv l) p.1, p.2 + C.step (inv l) p.1.val)
  left_inv p := by
    refine Prod.ext (Fin.ext (PermRep.act_inv_act h l p.1.isLt)) ?_
    change p.2 + C.step l p.1.val + C.step (inv l) (C.rep.act l p.1.val) = p.2
    rw [step_inv h l p.1.isLt]; simp only [add_neg_cancel_right]
  right_inv p := by
    refine Prod.ext (Fin.ext ?_) ?_
    · simpa only [PermRep.permOf_apply, inv_inv] using PermRep.act_inv_act h (inv l) p.1.isLt
    · change p.2 + C.step (inv l) p.1.val + C.step l (C.rep.act (inv l) p.1.val) = p.2
      rw [show C.step l (C.rep.act (inv l) p.1.val) = -C.step (inv l) p.1.val by
        simpa only [inv_inv] using step_inv h (inv l) p.1.isLt]
      simp only [add_neg_cancel_right]

theorem equivOf_inv (h : C.rep.check P = true) (l : ℕ) :
    (equivOf h l)⁻¹ = equivOf h (inv l) := Equiv.ext fun _ => rfl

theorem lift_letter (h : C.rep.check P = true) (l : ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => equivOf h (2 * s.val)) (letter P.gens l) =
      equivOf h l := by
  obtain ⟨h1, -, -⟩ := PermRep.check_parts h
  unfold letter
  by_cases hl : l / 2 < P.gens
  · rcases Nat.mod_two_eq_zero_or_one l with he | ho
    · simp only [hl, he, dite_true, ite_true, FreeGroup.lift_apply_of]
      congr 1; omega
    · simp only [hl, ho, dite_true, one_ne_zero, ite_false, map_inv, FreeGroup.lift_apply_of,
        equivOf_inv]
      congr 1; unfold inv; omega
  · simp only [hl, dite_false, map_one]
    ext p : 1
    simp only [Equiv.Perm.coe_one, id_eq, equivOf, PermRep.permOf, PermRep.act,
        List.getD_eq_getElem?_getD, show ¬l / 2 < C.rep.fwd.length by omega, not_false_eq_true,
        getElem?_neg, Option.getD_none, cond_eq_ite, Nat.beq_eq, Nat.blt_eq, ↓reduceIte, Fin.eta,
        Equiv.coe_fn_mk, step, add_zero, Prod.mk.eta]

theorem lift_word (h : C.rep.check P = true) (w : List ℕ) (p : Fin C.rep.deg × ℤ) :
    let v := FreeGroup.lift (fun s : Fin P.gens => equivOf h (2 * s.val)) (evalWord P.gens w) p
    v.1.val = C.rep.trace w p.1.val ∧ v.2 = p.2 + C.wordWeight w p.1.val := by
  induction w with
  | nil => simp only [evalWord_nil, map_one, Equiv.Perm.coe_one, id_eq, PermRep.trace,
      List.foldr_nil, wordWeight, add_zero, and_self]
  | cons l w ih =>
    simp only [evalWord_cons, map_mul, Equiv.Perm.mul_apply, lift_letter h]
    change (C.rep.act l _ = C.rep.act l (C.rep.trace w p.1.val)) ∧
      (_ + C.step l _ = p.2 + (C.wordWeight w p.1.val + C.step l (C.rep.trace w p.1.val)))
    exact ⟨by rw [ih.1], by rw [ih.2, ih.1, add_assoc]⟩

/-- The permutation action on fibres with integral weights added to the second coordinate. -/
def hom (h : C.rep.check P = true) (hw : C.check P = true) :
    P.Group →* Equiv.Perm (Fin C.rep.deg × ℤ) :=
  PresentedGroup.toGroup (f := fun s : Fin P.gens => equivOf h (2 * s.val)) (by
    rintro _ ⟨r, hr, rfl⟩
    ext p : 1
    obtain ⟨h₁, h₂⟩ := lift_word h r p
    simp only [check, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hw
    exact Prod.ext (Fin.ext (h₁.trans ((PermRep.check_parts h).2.2.2 r hr _ p.1.isLt)))
      (by rw [h₂, hw r hr _ p.1.isLt, add_zero]; rfl))

theorem hom_elem (h : C.rep.check P = true) (hw : C.check P = true) (w : List ℕ)
    (p : Fin C.rep.deg × ℤ) :
    ((hom h hw (P.elem w)) p).1.val = C.rep.trace w p.1.val ∧
      ((hom h hw (P.elem w)) p).2 = p.2 + C.wordWeight w p.1.val :=
  lift_word h w p

/-- A closed lifted word of nonzero weight has infinite order in the presented group. -/
theorem not_isOfFinOrder (h : C.rep.check P = true) (hw : C.check P = true) {w : List ℕ}
    {i : ℕ} (hi : i < C.rep.deg) (hclose : C.rep.trace w i = i)
    (hn : C.wordWeight w i ≠ 0) : ¬ IsOfFinOrder (P.elem w) := by
  let j : Fin C.rep.deg := ⟨i, hi⟩
  let f := hom h hw
  let v := C.wordWeight w i
  have happly (z : ℤ) : f (P.elem w) (j, z) = (j, z + v) := by
    exact Prod.ext (Fin.ext ((hom_elem h hw w (j, z)).1.trans hclose))
      (hom_elem h hw w (j, z)).2
  have hp (n : ℕ) : (f (P.elem w) ^ n) (j, 0) = (j, (n : ℤ) * v) := by
    induction n with
    | zero => simp only [pow_zero, Equiv.Perm.coe_one, id_eq, CharP.cast_eq_zero, zero_mul]
    | succ n ih =>
      rw [pow_succ', Equiv.Perm.mul_apply, ih, happly, Nat.cast_succ, add_mul, one_mul]
  intro hf
  obtain ⟨n, hn0, hpow⟩ := isOfFinOrder_iff_pow_eq_one.mp (f.isOfFinOrder hf)
  have he := congrArg Prod.snd (hp n)
  rw [hpow] at he
  simp only [Equiv.Perm.coe_one, id_eq] at he
  have : (n : ℤ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn0)
  exact hn ((mul_eq_zero.mp he.symm).resolve_left this)

/-- A closed lifted word of nonzero weight certifies that the presented group is infinite. -/
theorem infinite (h : C.rep.check P = true) (hw : C.check P = true) {w : List ℕ}
    {i : ℕ} (hi : i < C.rep.deg) (hclose : C.rep.trace w i = i)
    (hn : C.wordWeight w i ≠ 0) : Infinite P.Group :=
  not_finite_iff_infinite.1
    fun _ => not_isOfFinOrder h hw hi hclose hn (isOfFinOrder_of_finite _)

/-- Check the permutation action, the lifted relators and a closed lifted word of
nonzero weight. -/
def checkInfinite (C : CoverWeight) (P : Pres) (i : ℕ) (w : List ℕ) : Bool :=
  C.rep.check P && C.check P && decide (i < C.rep.deg) &&
    decide (C.rep.trace w i = i) && decide (C.wordWeight w i ≠ 0)

/-- The finite certificate implies infinitude of the presented group. -/
theorem infinite_of_checkInfinite {i : ℕ} {w : List ℕ}
    (h : C.checkInfinite P i w = true) : Infinite P.Group := by
  simp only [checkInfinite, Bool.and_eq_true, decide_eq_true_eq] at h
  exact infinite h.1.1.1.1 h.1.1.1.2 h.1.1.2 h.1.2 h.2

end CoverWeight

namespace Examples

/-! ### Presentations from the finite-space reduction search

Each presentation comes from a finite-space sample. The identifier is the initial
segment of its recorded poset digest.
-/

/-- The presentation of sample `29eba37b`. -/
def sample29eba37b : Pres := ⟨2, [[2, 2, 2, 2, 0, 0], [3, 3, 3, 0, 0, 3, 0, 2, 2, 1]]⟩

/-- The group of sample `29eba37b` is infinite. -/
theorem sample29eba37b_infinite : Infinite sample29eba37b.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [1, 1], [1, 1]⟩, [[0, 0], [-1, 1]]⟩) (i := 0) (w := [1, 2])
    (by decide +kernel)

/-- The presentation of sample `5be7b4b2`. -/
def sample5be7b4b2 : Pres := ⟨2, [[3, 0, 2, 0, 2, 2, 1, 1], [3, 1, 1, 2, 1, 3, 1, 3]]⟩

/-- The group of sample `5be7b4b2` is infinite. -/
theorem sample5be7b4b2_infinite : Infinite sample5be7b4b2.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [1, 2], [1, 2]⟩, [[0, 0], [-1, 1]]⟩) (i := 0) (w := [2])
    (by decide +kernel)

/-- The presentation of sample `703c3ded`. -/
def sample703c3ded : Pres := ⟨2, [[0, 3, 0, 3, 3, 0, 3, 1, 3, 3, 3], [2, 0, 3, 3, 0]]⟩

/-- The group of sample `703c3ded` is infinite. -/
theorem sample703c3ded_infinite : Infinite sample703c3ded.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [24, 9], [24, 18]⟩, [[-1, 1, 0], [0, 0, 0]]⟩) (i := 0) (w := [0])
    (by decide +kernel)

/-- The presentation of sample `756f39e1`. -/
def sample756f39e1 : Pres := ⟨2, [[2, 1, 1, 1, 2], [3, 3, 1, 3, 1, 2, 2, 1, 1, 2, 0]]⟩

/-- The group of sample `756f39e1` is infinite. -/
theorem sample756f39e1_infinite : Infinite sample756f39e1.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [9, 24], [18, 24]⟩, [[0, 0, 0], [0, -1, 1]]⟩) (i := 0) (w := [0, 2, 0])
    (by decide +kernel)

/-- The presentation of sample `95fc0523`. -/
def sample95fc0523 : Pres := ⟨2, [[1, 1, 1, 2, 2, 2, 1], [3, 1, 1, 3, 3]]⟩

/-- The group of sample `95fc0523` is infinite. -/
theorem sample95fc0523_infinite : Infinite sample95fc0523.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [24, 9], [24, 18]⟩, [[0, -1, 1], [0, 0, 0]]⟩) (i := 0) (w := [2, 0, 2])
    (by decide +kernel)

/-- The presentation of sample `c1dac3dc`. -/
def samplec1dac3dc : Pres := ⟨2, [[2, 1, 1, 1, 1, 1, 1, 2], [0, 0, 0, 2, 2, 0]]⟩

/-- The group of sample `c1dac3dc` is infinite. -/
theorem samplec1dac3dc_infinite : Infinite samplec1dac3dc.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [1, 1], [1, 1]⟩, [[0, 0], [-1, 1]]⟩) (i := 0) (w := [1, 2])
    (by decide +kernel)

/-- The presentation of sample `d5d91854`. -/
def sampled5d91854 : Pres := ⟨2, [[2, 2, 2, 2, 0, 3, 3, 1], [3, 0, 0, 2, 0, 0]]⟩

/-- The group of sample `d5d91854` is infinite. -/
theorem sampled5d91854_infinite : Infinite sampled5d91854.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨2, 1, [2, 1], [2, 1]⟩, [[-1, 1], [0, 0]]⟩) (i := 0) (w := [0])
    (by decide +kernel)

/-- The presentation of sample `f2d984f8`. -/
def samplef2d984f8 : Pres := ⟨2, [[2, 0, 0, 3, 0, 0], [3, 0, 0, 0, 3, 1, 3, 1]]⟩

/-- The group of sample `f2d984f8` is infinite. -/
theorem samplef2d984f8_infinite : Infinite samplef2d984f8.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := ⟨⟨3, 2, [24, 33], [24, 33]⟩, [[0, 0, 0], [0, -1, 1]]⟩) (i := 0) (w := [2, 2])
    (by decide +kernel)

end Examples

end TopologyByExample.GroupCert

end

end _Consolidated_008

-- Source: TopologyByExample.Wip.FiniteT0ReductionGroupPerfectCandidate
section _Consolidated_009

/-!
# Perfectness of the presented group for `22851dff`

The two generators vanish in the abelianization, as certified by the original relators
and the commutators of the generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

/-- The recipe presentation for finite-space sample `22851dff`. -/
def sample22851dff : Pres := ⟨2, [[1, 2, 2, 1, 2, 1, 1, 3, 3, 1], [1, 1, 1, 2, 2, 1, 3, 1, 2, 0,
    3]]⟩

private def sample22851dffAbelianizationDerivation : Derivation :=
  ⟨[
    [
      [1, 2, 2, 1, 2, 1, 1, 3, 3, 1], [1, 1, 1, 2, 2, 1, 3, 1, 2, 0, 3], [0, 0, 1, 1],
      [0, 2, 1, 3], [2, 0, 3, 1], [2, 2, 3, 3], [2, 1, 3, 0], [1, 2, 0, 3], [2, 0, 3, 1],
      [1, 1, 1, 1, 1, 2], [1, 1, 1, 1, 2, 1], [1, 1, 1, 2, 1, 1], [1, 1, 2, 1, 1, 1], [0],
      [1, 1, 2], [1]],
    [
      [2]]],
  [
    [⟨[1], 3, false⟩], [⟨[], 6, true⟩], [⟨[0], 7, false⟩],
    [⟨[1, 1, 1, 1], 6, true⟩, ⟨[1, 1, 1], 6, true⟩, ⟨[1, 1, 1, 2], 6, true⟩, ⟨[1, 1, 1, 2, 2], 6,
      true⟩, ⟨[1, 1], 6, true⟩, ⟨[1, 1, 2], 6, true⟩, ⟨[1, 1, 2, 2], 6, true⟩, ⟨[1], 6, true⟩,
        ⟨[1, 2], 6, true⟩, ⟨[], 0, false⟩],
    [⟨[0], 9, false⟩], [⟨[0], 10, false⟩], [⟨[0], 11, false⟩],
    [⟨[], 8, true⟩, ⟨[0, 0], 6, true⟩, ⟨[], 11, true⟩, ⟨[], 1, false⟩],
    [⟨[], 12, false⟩, ⟨[], 13, false⟩, ⟨[], 13, false⟩, ⟨[], 13, false⟩], [⟨[], 13, true⟩],
    [⟨[], 15, true⟩, ⟨[], 15, true⟩, ⟨[], 14, false⟩]]⟩

private theorem sample22851dffAbelianizationDerivation_check :
    sample22851dffAbelianizationDerivation.check sample22851dff.withComm = true :=
  by decide +kernel

/-- The abelianization of the sample's group is trivial. -/
theorem sample22851dff_perfect : commutator sample22851dff.Group = ⊤ :=
  commutator_eq_top_of_trivialCheck_withComm sample22851dffAbelianizationDerivation_check
    (cl := [
      [⟨[], 13, false⟩], [⟨[], 16, false⟩]]) (by decide +kernel)

/-- For this perfect group, commutativity is equivalent to triviality. -/
theorem sample22851dff_isMulCommutative_iff :
    IsMulCommutative sample22851dff.Group ↔ Subsingleton sample22851dff.Group := by
  constructor
  · intro h
    have hb := (commutator_eq_bot_iff sample22851dff.Group).mpr h
    have he : (⊤ : Subgroup sample22851dff.Group) = ⊥ := sample22851dff_perfect.symm.trans hb
    exact ⟨fun x y => by
      have hx : x ∈ (⊥ : Subgroup sample22851dff.Group) := he ▸ Subgroup.mem_top x
      have hy : y ∈ (⊥ : Subgroup sample22851dff.Group) := he ▸ Subgroup.mem_top y
      simp only [Subgroup.mem_bot.mp hx, Subgroup.mem_bot.mp hy]⟩
  · intro h
    exact ⟨⟨fun x y => h.elim _ _⟩⟩

assert_standard_axioms sample22851dff_perfect

end TopologyByExample.GroupCert.Examples

end

end _Consolidated_009
