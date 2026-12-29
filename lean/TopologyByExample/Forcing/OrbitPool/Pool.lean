/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitPool.Patterns
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import TopologyByExample.Forcing.OrbitShield.Product
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Collecting shielded orders and their products

The larger model can recognize shielded orders using the ground set of
ternary patterns. The resulting set of orders is closed under taking products
and indexing them again by the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitPool

open TransitiveModel OrbitShield

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {D R c e : ZFSet.{u}}

private theorem def_pre (hd : D ∈ N) : Definable1 N (Hechler.IsPre D) := by
  have h₀ := empty_mem N
  have h : Definable1 N fun R ↦ R ⊆ ZFSet.prod D D ∧ ∅ ∈ D ∧
      (∀ i ∈ D, ZFSet.pair i i ∈ R) ∧ (∀ i ∈ D, ZFSet.pair i ∅ ∈ R) ∧
      (∀ i ∈ D, ∀ j ∈ D, ∀ k ∈ D, ZFSet.pair i j ∈ R → ZFSet.pair j k ∈ R →
        ZFSet.pair i k ∈ R) := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨h.sub, h.zero, h.refl, h.top,
    fun i _ j _ k _ ↦ h.trans i j k⟩⟩
  rintro ⟨hs, hz, hr, ht, htr⟩
  exact ⟨hs, hz, hr, ht, fun i j k hij hjk ↦ htr i (ZFSet.pair_mem_prod.mp (hs hij)).1
    j (ZFSet.pair_mem_prod.mp (hs hij)).2 k (ZFSet.pair_mem_prod.mp (hs hjk)).2 hij hjk⟩

private theorem collect (h : V ⊆ N) (hd : D ∈ V) (hc : c ∈ N) (hs : c ⊆ ZFSet.omega) :
    ∃ X ∈ N, (∀ R ∈ X, Hechler.IsPre D R) ∧
      ∀ P : ForcingPoset N, P.P = D → P.one = ∅ → (P.le ∈ X ↔ Shield V c P) := by
  have hD := h hd
  have hb := h (patterns_mem hd)
  have hd' := prod_mem hD hD
  let X := ZFSet.sep (fun R ↦ Hechler.IsPre D R ∧ ∃ b ∈ patterns V D, Protects D b c R)
    (powersetIn N (ZFSet.prod D D))
  have hx : X ∈ N := by
    refine sep_mem_of_definable ?_ (powersetIn_mem hd')
    unfold Protects Accepts
    zfdef [def_pre hD]
  refine ⟨X, hx, fun _ hr ↦ (ZFSet.mem_sep.mp hr).2.1, fun P he h₀ ↦ ?_⟩
  have hp : Hechler.IsPre D P.le := by
    rw [← he]
    exact ⟨P.le_subset, h₀ ▸ P.one_mem_P, P.le_refl, h₀ ▸ P.le_one,
      fun _ _ _ h₁ h₂ ↦ P.le_trans h₁ h₂⟩
  rw [shield_iff hd hs he]
  exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2.2, fun h ↦ ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hd').mpr ⟨P.le_mem, hp.sub⟩, hp, h⟩⟩

private def asPoset (hd : D ∈ N) (hr : R ∈ N) (hp : Hechler.IsPre D R) : ForcingPoset N :=
  ⟨D, R, ∅, hd, hr, empty_mem N, hp.zero, hp.sub, hp.refl, fun ⦃i j k⦄ ↦ hp.trans i j k, hp.top⟩

private theorem pull (h : V ⊆ N) (hd : D ∈ V) (h₀ : ∅ ∈ D)
    {Q : ForcingPoset N} (hq : Shield V c Q) (he : e ∈ V)
    (hf : ZFSet.IsFunc D Q.P e) (ht : apply e ∅ = Q.one)
    (ho : ∀ t ∈ Q.P, ∃ i ∈ D, apply e i = t) :
    ∃ P : ForcingPoset N, P.P = D ∧ P.one = ∅ ∧ Shield V c P ∧
      ∀ i j, ZFSet.pair i j ∈ P.le → Q.Le (apply e i) (apply e j) := by
  have hD := h hd
  have he' := h he
  have hQ := Q.le_mem
  let L := ZFSet.pairSep (fun i j ↦ Q.Le (apply e i) (apply e j)) D D
  have hL : L ∈ N := pairSep_mem (by unfold ForcingPoset.Le; zfdef) hD hD
  have hl {i j} : ZFSet.pair i j ∈ L ↔ i ∈ D ∧ j ∈ D ∧ Q.Le (apply e i) (apply e j) :=
    pair_mem_pairSep
  have hp : Hechler.IsPre D L := by
    refine ⟨fun z hz ↦ ?_, h₀, fun i hi ↦ hl.mpr ⟨hi, hi, .refl (apply_mem_codomain hf hi)⟩,
      fun i hi ↦ hl.mpr ⟨hi, h₀, ?_⟩, fun i j k hij hjk ↦ ?_⟩
    · obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
    · rw [ht]
      exact Q.le_one _ (apply_mem_codomain hf hi)
    · obtain ⟨hi, -, hij⟩ := hl.mp hij
      obtain ⟨-, hk, hjk⟩ := hl.mp hjk
      exact hl.mpr ⟨hi, hk, hij.trans hjk⟩
  refine ⟨asPoset hD hL hp, rfl, rfl, hq.pullback hd he hf ?_,
    fun _ _ hij ↦ (hl.mp hij).2.2⟩
  rintro i hi j hj ⟨t, ht, hi', hj'⟩
  obtain ⟨k, hk, rfl⟩ := ho t ht
  exact ⟨k, hk, hl.mpr ⟨hk, hi, hi'⟩, hl.mpr ⟨hk, hj, hj'⟩⟩

local notation "W" => aleph1In N

/-- The shielded preorders on the first uncountable ordinal form a set in
the extension, closed under products recoded on the same ordinal. -/
theorem exists_pool (h : V ⊆ N) (hw : aleph1In N = aleph1In V)
    (hc : c ∈ N) (hs : c ⊆ ZFSet.omega) :
    ∃ X ∈ N, (∀ R ∈ X, Hechler.IsPre W R) ∧
      (∀ P : ForcingPoset N, P.P = W → P.one = ∅ → (P.le ∈ X ↔ Shield V c P)) ∧
      ∀ R ∈ X, ∀ S ∈ X, ∃ T ∈ X, ∃ e ∈ N, ZFSet.IsFunc W (ZFSet.prod W W) e ∧
        (∀ i ∈ W, ∀ j ∈ W, ∃ k ∈ W, apply e k = ZFSet.pair i j) ∧
        ∀ i ∈ W, ∀ j ∈ W, ∀ a b a' b', apply e i = ZFSet.pair a b →
          apply e j = ZFSet.pair a' b' → ZFSet.pair i j ∈ T →
          ZFSet.pair a a' ∈ R ∧ ZFSet.pair b b' ∈ S := by
  have hW : W ∈ V := hw ▸ aleph1In_mem
  have hz : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  have hi : HasInjectionIn V (ZFSet.prod W W) W := by
    rw [hw]
    exact hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨e, he, hef, he₀⟩ := exists_surjection_apply_empty hW hz (prod_mem hW hW)
    (ZFSet.pair_mem_prod.mpr ⟨hz, hz⟩) hi
  have ho (t) (ht : t ∈ ZFSet.prod W W) : ∃ i ∈ W, apply e i = t := by
    obtain ⟨i, hi, h⟩ := hef.2 _ ht
    exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc hef.1) h⟩
  obtain ⟨X, hx, hp, hm⟩ := collect h hW hc hs
  refine ⟨X, hx, hp, hm, fun R hr S ht ↦ ?_⟩
  let P := asPoset (h hW) (trans hx hr) (hp R hr)
  let Q := asPoset (h hW) (trans hx ht) (hp S ht)
  have hprod := ((hm P rfl rfl).mp hr).prod ((hm Q rfl rfl).mp ht)
  obtain ⟨T, hd, h₀, ht', hl⟩ := pull h hW hz hprod he hef.1 he₀ ho
  refine ⟨T.le, (hm T hd h₀).mpr ht', e, h he, hef.1,
    fun i hi j hj ↦ ho _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩),
    fun i _ j _ a b a' b' hi hj hij ↦ ?_⟩
  have hle := hl i j hij
  rw [hi, hj] at hle
  exact prodPoset_le_iff.mp hle

end TopologyByExample.Forcing.OrbitPool
