/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderDiamond.Hull
public import TopologyByExample.Forcing.LadderDiamond.Tables

/-!
# Predicting the forcing data

A single relation codes the poset on the Skolem hull, the dense sets in the
hull, the initial condition and the relation telling which conditions force
which bits. Predict this relation on an initial segment cut out by a model.
Tag zero is always absent, so a correct prediction cannot occur on a row
where the original diamond sequence guesses the whole ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderDiamond

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d b X e p F K : ZFSet.{u}}

/-- The six predictions agree with the forcing data on the countable model. -/
structure Correct (P : ForcingPoset V) (d b X e K p F : ZFSet.{u}) extends Cut V X e K where
  /-- Codes of forcing conditions in the model. -/
  condition : ∀ i ∈ Model.height V K, read d b (Model.height V K) 1 i i ↔
    ∃ x ∈ K, apply e x = i ∧ x ∈ P.P
  /-- The code of the starting condition. -/
  start : ∀ i ∈ Model.height V K, read d b (Model.height V K) 2 i i ↔ apply e p = i
  /-- The forcing order on the model. -/
  order : ∀ x ∈ K, ∀ y ∈ K,
    read d b (Model.height V K) 3 (apply e x) (apply e y) ↔ P.Le x y
  /-- Codes of dense subsets in the model. -/
  dense : ∀ j ∈ Model.height V K, read d b (Model.height V K) 4 j j ↔
    ∃ D ∈ K, apply e D = j ∧ D ⊆ P.P ∧ P.IsDense D
  /-- Membership on the model, used to meet the dense subsets. -/
  member : ∀ x ∈ K, ∀ y ∈ K,
    read d b (Model.height V K) 5 (apply e x) (apply e y) ↔ x ∈ y
  /-- The relation telling which ordinals a condition marks. -/
  bit : ∀ x ∈ K, ∀ β ∈ Model.height V K,
    read d b (Model.height V K) 6 (apply e x) β ↔ ZFSet.pair x β ∈ F

/-- A single relation on ordinals encoding the six predictions. Tag zero is unused. -/
private def record (P : ForcingPoset V) (X e p F n i j : ZFSet.{u}) : Prop :=
  ∃ x ∈ X, apply e x = i ∧
    ((n = zfNat 1 ∧ x ∈ P.P) ∨ (n = zfNat 2 ∧ x = p) ∨
      (n = zfNat 3 ∧ ∃ y ∈ X, apply e y = j ∧ P.Le x y) ∨
      (n = zfNat 4 ∧ x ⊆ P.P ∧ P.IsDense x) ∨
      (n = zfNat 5 ∧ ∃ y ∈ X, apply e y = j ∧ x ∈ y) ∨
      (n = zfNat 6 ∧ ZFSet.pair x j ∈ F))

private theorem correct_of_guess {P : ForcingPoset V} (hc : Cut V X e K) (hp : p ∈ K)
    (hg : ∀ n : ℕ, ∀ i ∈ Model.height V K, ∀ j ∈ Model.height V K,
      read d b (Model.height V K) n i j ↔ record P X e p F (zfNat n) i j) :
    Correct P d b X e K p F := by
  have hcut {i : ZFSet.{u}} (hi : i ∈ Model.height V K) (R : ZFSet.{u} → Prop) :
      (∃ x ∈ X, apply e x = i ∧ R x) ↔ ∃ x ∈ K, apply e x = i ∧ R x :=
    ⟨fun ⟨x, hx, h, hr⟩ ↦ ⟨x, (hc.mem x).mpr ⟨hx, h.symm ▸ hi⟩, h, hr⟩,
      fun ⟨x, hx, h, hr⟩ ↦ ⟨x, hc.sub hx, h, hr⟩⟩
  have hforget {y : ZFSet.{u}} (hy : y ∈ K) (R : ZFSet.{u} → Prop) :
      (∃ x ∈ X, apply e x = apply e y ∧ R x) ↔ R y :=
    ⟨fun ⟨_, hx, h, hr⟩ ↦ hc.inj.apply_inj hx (hc.sub hy) h ▸ hr,
      fun hr ↦ ⟨_, hc.sub hy, rfl, hr⟩⟩
  refine ⟨hc, fun i hi ↦ ?_, fun i hi ↦ ?_, fun x hx y hy ↦ ?_, fun i hi ↦ ?_,
    fun x hx y hy ↦ ?_, fun x hx β hβ ↦ ?_⟩
  · rw [hg _ _ hi _ hi]
    simpa [record, zfNat_injective.eq_iff] using hcut hi (fun x ↦ x ∈ P.P)
  · rw [hg _ _ hi _ hi]
    simp [record, zfNat_injective.eq_iff, hc.sub hp]
  · rw [hg _ _ (hc.below hx) _ (hc.below hy)]
    simpa [record, zfNat_injective.eq_iff] using
      (hforget hx (fun a ↦ ∃ c ∈ X, apply e c = apply e y ∧ P.Le a c)).trans
        (hforget hy (P.Le x))
  · rw [hg _ _ hi _ hi]
    simpa [record, zfNat_injective.eq_iff] using hcut hi (fun D ↦ D ⊆ P.P ∧ P.IsDense D)
  · rw [hg _ _ (hc.below hx) _ (hc.below hy)]
    simpa [record, zfNat_injective.eq_iff] using
      (hforget hx (fun a ↦ ∃ c ∈ X, apply e c = apply e y ∧ a ∈ c)).trans
        (hforget hy (fun c ↦ x ∈ c))
  · rw [hg _ _ (hc.below hx) _ hβ]
    simpa [record, zfNat_injective.eq_iff] using hforget hx (fun a ↦ ZFSet.pair a β ∈ F)

/-- Choose a model containing the specified parameters on whose height the diamond
table predicts all forcing data and omits at least one bit. -/
theorem exists_correct (P : ForcingPoset V) (hd : DiamondTable V d b)
    (hp : p ∈ V) (hF : F ∈ V) (xs : List ZFSet.{u}) (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ K X e, Model V θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ p ∈ K ∧ F ∈ K ∧ e ∈ V ∧
      apply d (Model.height V K) ≠ Model.height V K ∧ Correct P d b X e K p F := by
  obtain ⟨X, hX, e, he, hcut⟩ := exists_coding (V := V) (b :: p :: F :: xs)
    (by simpa [hd.pairing, hp, hF] using hxs)
  have hr : Definable3 V (record P X e p F) := by
    have hp := P.P_mem
    have hl := P.le_mem
    unfold record ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  obtain ⟨T, -, hT, hg⟩ := hd.guess hr
  obtain ⟨θ, K, hK, hk, h, hc⟩ := hcut T hT
  simp only [List.mem_cons, forall_eq_or_imp] at h
  obtain ⟨hb, hpK, hFK, hxs⟩ := h
  have hm : Elementary.ElemModel V θ K :=
    ⟨⟨hK.mem, hK.regular, hK.large⟩, hK.elem.1, hK.elem.2.2, b, hb⟩
  have hr := hg θ K hm hb hk
  refine ⟨θ, K, X, e, hK, hxs, hpK, hFK, he, ?_,
    correct_of_guess hc hpK fun n ↦ hr _ (zfNat_mem_omega n)⟩
  let z := zfNat.{u} 0
  have hz : z ∈ K := hm.omega_sub (zfNat_mem_omega 0)
  have ho : z ∈ aleph1In V := omega_subset_aleph1In (zfNat_mem_omega 0)
  have hδ : z ∈ Model.height V K := ZFSet.mem_inter.mpr ⟨hz, ho⟩
  have hcode : DiamondTable.code b z z z ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨hm.lookup hb (hm.pair hz (hm.lookup hb (hm.pair hz hz))),
      DiamondTable.code_mem hd.inj ho ho ho⟩
  intro hall
  have hh : DiamondTable.code b z z z ∈ apply d (Model.height V K) := hall.symm ▸ hcode
  have ht := (hr z (zfNat_mem_omega 0) z hδ z hδ).mp hh
  simp [record, z, zfNat_injective.eq_iff] at ht

end TopologyByExample.Forcing.LadderDiamond
