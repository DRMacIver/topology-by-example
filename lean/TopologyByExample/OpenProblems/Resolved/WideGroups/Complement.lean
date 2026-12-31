/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Criterion
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Alphabet
public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Supply
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# A countably compactable product with an arbitrary abelian factor

Under CH, each abelian group can be made an algebraic direct factor of an
abelian group with a countably compact Hausdorff topology. The second
factor is a direct sum of copies of a single countable divisible group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open TopologicalGroups

variable {G I A : Type} [AddCommGroup G] [AddCommGroup A]

theorem product_supply {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hI : κ ≤ #I)
    {m : ℕ} (hm : m ≠ 1) (a : A) (ha : addOrderOf a = m) :
    MixedGroups.Supply (G × (I →₀ A)) κ m := by
  classical
  refine MixedGroups.supply_of_family hκ hI hm (fun i ↦ (0, Finsupp.single i a))
    (fun i ↦ Prod.ext (smul_zero m : m • (0 : G) = 0) ?_) ?_
  · change m • Finsupp.single i a = 0
    ext j
    rw [Finsupp.smul_apply, Finsupp.single_apply]
    split
    · rw [← ha, addOrderOf_nsmul_eq_zero]; rfl
    rw [smul_zero]; rfl
  intro q hq i j he
  by_contra hne
  have hz := congrArg (fun z : G × (I →₀ A) ↦ z.2 i) he
  change (q • Finsupp.single i a) i = (q • Finsupp.single j a) i at hz
  rw [Finsupp.smul_apply, Finsupp.single_eq_same, Finsupp.smul_apply,
    Finsupp.single_eq_of_ne hne, smul_zero] at hz
  exact hq (ha ▸ addOrderOf_dvd_iff_zsmul_eq_zero.mpr hz)

theorem wide_product (G : Type) [AddCommGroup G] (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (H : Type) (_ : AddCommGroup H) (t : TopologicalSpace (G × H)),
      @IsTopologicalAddGroup (G × H) t _ ∧ @T2Space (G × H) t ∧
        @CountablyCompactSpace (G × H) t := by
  classical
  obtain ⟨A, _, -, hc, a, ha⟩ := FinalRows.exists_alphabet
  let κ := (max #G 𝔠) ^ ℵ₀
  let I := κ.out
  have hi : #I = κ := mk_out _
  have hmax : max #G 𝔠 ≤ κ := self_le_power _ one_le_aleph0
  have hκ : 𝔠 ≤ κ := (le_max_right _ _).trans hmax
  have hinf := aleph0_lt_continuum.trans_le hκ
  have : Infinite I := aleph0_le_mk_iff.mp (hinf.le.trans_eq hi.symm)
  let H := I →₀ A
  have hH : #H ≤ κ := by
    have : Nontrivial A :=
      ⟨a 0, 0, fun hz ↦ Nat.zero_ne_one ((ha 0 (by decide)).symm.trans
        (AddMonoid.addOrderOf_eq_one_iff.mpr hz))⟩
    rw [show #H = #(I →₀ A) from rfl, mk_finsupp_of_infinite]
    exact max_le hi.le (mk_le_aleph0.trans hinf.le)
  have hsize : #(ℕ → G × H) ≤ κ := by
    have hle : #(G × H) ≤ κ := by
      rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le hinf.le ((le_max_left _ _).trans hmax) hH
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    refine (power_le_power_right hle).trans_eq ?_
    unfold κ
    rw [← power_mul, aleph0_mul_aleph0]
  obtain ⟨t, ht⟩ := of_supply hCH hκ hsize fun p x hx ↦
    product_supply hinf hi.ge (mt AddMonoid.addOrderOf_eq_one_iff.mp hx) _
      (ha _ (mt AddMonoid.addOrderOf_eq_one_iff.mp hx))
  exact ⟨H, inferInstance, t, ht⟩

/-- TBE-OP-2875. CH suffices for every abelian group to have a complement
whose product with it admits a countably compact Hausdorff group topology. -/
theorem op2875_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    DikranjanShakhmatovAbelianComplementInClassC := by
  intro G _
  obtain ⟨H, _, t, ht, h₂, hc⟩ := wide_product (Additive G) hCH
  have htop : @IsTopologicalGroup (Multiplicative (Additive G × H)) t _ := inferInstance
  exact ⟨Multiplicative H, inferInstance, t, htop, h₂, hc⟩

end TopologyByExample.OpenProblems.Resolved.WideGroups
