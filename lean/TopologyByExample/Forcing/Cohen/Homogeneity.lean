/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Homogeneity
public import TopologyByExample.Forcing.Cohen.CCC
import Mathlib.Logic.Equiv.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Homogeneity of Cohen forcing in the ground

At every coordinate swap the values of two given conditions, taking zero for a missing
value. This sends the first condition to one compatible with the second. The permutation
of conditions belongs to the ground, as required for the action on Boolean values.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable monotone involution fixing the top is an internal automorphism. -/
theorem PosetAutomorphism.exists_of_involution (P : ForcingPoset M) (f : ZFSet.{u} → ZFSet.{u})
    (hd : Definable2 M fun p q ↦ q = f p) (hm : ∀ p ∈ P.P, f p ∈ P.P)
    (hi : ∀ p ∈ P.P, f (f p) = p) (ho : f P.one = P.one)
    (hle : ∀ p q, P.Le p q → P.Le (f p) (f q)) :
    ∃ π : PosetAutomorphism P, ∀ p ∈ P.P, apply π.fn p = f p := by
  obtain ⟨g, hg, hf, hdom, h⟩ :=
    mkFuncIn_mem P.P_mem (fun p hp ↦ trans P.P_mem (hm p hp)) hd
  have he : IsFunc P.P P.P g :=
    isFunc_of_apply_mem hf hdom fun p hp ↦ (h p hp).symm ▸ hm p hp
  refine ⟨⟨g, hg, ⟨⟨he, ?_⟩, he, ?_⟩, (h _ P.one_mem_P).trans ho, ?_⟩, h⟩
  · intro p hp q hq r _ hpr hqr
    have e : f p = f q := by
      rw [← h p hp, ← h q hq, apply_eq_of_mem hf hpr, apply_eq_of_mem hf hqr]
    exact (hi p hp).symm.trans ((congrArg f e).trans (hi q hq))
  · intro p hp
    have hfp := hm p hp
    have H := pair_apply_mem hf (show f p ∈ dom g by rwa [hdom])
    rw [h _ hfp, hi _ hp] at H
    exact ⟨f p, hfp, H⟩
  · intro p hp q hq
    rw [h p hp, h q hq]
    exact ⟨hle p q, fun hl ↦ by
      simpa only [hi _ hp, hi _ hq] using hle _ _ hl⟩

namespace Cohen

variable {κ p q r x i : ZFSet.{u}}

/-- At coordinate `x`, retrieve the entry of `r` with the transposed value. -/
private def Bit (p q r x i : ZFSet.{u}) : Prop :=
  (i = apply p x ∧ pair x (apply q x) ∈ r) ∨
    (i ≠ apply p x ∧ i = apply q x ∧ pair x (apply p x) ∈ r) ∨
    (i ≠ apply p x ∧ i ≠ apply q x ∧ pair x i ∈ r)

private theorem bit_iff [DecidableEq ZFSet.{u}] :
    Bit p q r x i ↔ pair x (Equiv.swap (apply p x) (apply q x) i) ∈ r := by
  rw [Equiv.swap_apply_def]
  unfold Bit
  split_ifs <;> tauto

/-- Transpose the two values at each coordinate of a condition. -/
private noncomputable def exchange (κ p q r : ZFSet.{u}) : ZFSet.{u} :=
  pairSep (Bit p q r) (prod κ omega) (zfNat 2)

private theorem exchange_mem (hk : κ ∈ M) (hp : p ∈ M) (hq : q ∈ M) (hr : r ∈ M) :
    exchange κ p q r ∈ M :=
  pairSep_mem (by unfold Bit; zfdef) (prod_mem hk omega_mem) zfNat_two_mem

private theorem exchange_def (hk : κ ∈ M) (hp : p ∈ M) (hq : q ∈ M) :
    Definable2 M fun r s ↦ s = exchange κ p q r := by
  have hD := prod_mem hk omega_mem
  have hB := zfNat_two_mem (M := M)
  have he : Definable2 M fun r s ↦ ∀ z ∈ M, z ∈ s ↔
      ∃ x ∈ prod κ omega, ∃ i ∈ zfNat 2, z = pair x i ∧ Bit p q r x i := by
    unfold Bit
    zfdef
  refine he.of_iff fun ρ hρ ↦ ?_
  change (∀ z ∈ M, z ∈ ρ 1 ↔ ∃ x ∈ prod κ omega, ∃ i ∈ zfNat 2,
    z = pair x i ∧ Bit p q (ρ 0) x i) ↔ ρ 1 = exchange κ p q (ρ 0)
  simp only [exchange, ← mem_pairSep]
  refine ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h _ _ ↦ by rw [h]⟩
  exact ⟨fun hz ↦ (h _ (trans (hρ 1) hz)).mp hz,
    fun hz ↦ (h _ (trans (exchange_mem hk hp hq (hρ 0)) hz)).mpr hz⟩

private theorem exchange_sub (κ p q r : ZFSet.{u}) :
    exchange κ p q r ⊆ prod (prod κ omega) (zfNat 2) := by
  intro z hz
  obtain ⟨x, hx, i, hi, rfl, -⟩ := mem_pairSep.mp hz
  exact pair_mem_prod.mpr ⟨hx, hi⟩

private theorem pair_exchange [DecidableEq ZFSet.{u}] (hx : x ∈ prod κ omega)
    (hi : i ∈ zfNat 2) :
    pair x i ∈ exchange κ p q r ↔ pair x (Equiv.swap (apply p x) (apply q x) i) ∈ r := by
  rw [exchange, pair_mem_pairSep, and_iff_right hx, and_iff_right hi, bit_iff]

variable {hk : κ ∈ M} (hp : p ∈ (cohenPoset M κ hk).P) (hq : q ∈ (cohenPoset M κ hk).P)

private theorem apply_bit (hp : p ∈ (cohenPoset M κ hk).P) (x : ZFSet.{u}) :
    apply p x ∈ zfNat 2 := by
  by_cases hx : x ∈ dom p
  · obtain ⟨-, hs, hf, -⟩ := (mem_cohenPoset_P hk).mp hp
    exact (pair_mem_prod.mp (hs (pair_apply_mem hf hx))).2
  rw [apply_eq_empty_of_notMem_dom hx]
  exact zfNat_zero_mem_two

include hp hq in
private theorem swap_bit [DecidableEq ZFSet.{u}] (x : ZFSet.{u}) (hi : i ∈ zfNat 2) :
    Equiv.swap (apply p x) (apply q x) i ∈ zfNat 2 := by
  rw [Equiv.swap_apply_def]
  split_ifs
  · exact apply_bit hq x
  · exact apply_bit hp x
  · exact hi

include hp hq in
private theorem exchange_condition (hr : r ∈ (cohenPoset M κ hk).P) :
    exchange κ p q r ∈ (cohenPoset M κ hk).P := by
  classical
  obtain ⟨hrM, hs, hf, hfin⟩ := (mem_cohenPoset_P hk).mp hr
  have hsub := exchange_sub κ p q r
  refine (mem_cohenPoset_P hk).mpr ⟨exchange_mem hk (trans (ForcingPoset.P_mem _) hp)
    (trans (ForcingPoset.P_mem _) hq) hrM, hsub, ⟨?_, ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨x, -, i, -, rfl⟩ := mem_prod.mp (hsub hz)
    exact ⟨x, i, rfl⟩
  · intro x i j hi hj
    obtain ⟨hx, hi'⟩ := pair_mem_prod.mp (hsub hi)
    have hj' := (pair_mem_prod.mp (hsub hj)).2
    exact (Equiv.swap (apply p x) (apply q x)).injective
      (hf.2 _ _ _ ((pair_exchange hx hi').mp hi) ((pair_exchange hx hj').mp hj))
  · suffices dom (exchange κ p q r) = dom r by rwa [this]
    ext x
    rw [mem_dom, mem_dom]
    constructor
    · rintro ⟨i, hi⟩
      obtain ⟨hx, hi'⟩ := pair_mem_prod.mp (hsub hi)
      exact ⟨_, (pair_exchange hx hi').mp hi⟩
    · rintro ⟨i, hi⟩
      obtain ⟨hx, hi'⟩ := pair_mem_prod.mp (hs hi)
      refine ⟨_, (pair_exchange hx (swap_bit hp hq x hi')).mpr ?_⟩
      rwa [Equiv.swap_apply_self]

include hp hq in
private theorem exchange_twice (hr : r ∈ (cohenPoset M κ hk).P) :
    exchange κ p q (exchange κ p q r) = r := by
  classical
  have he (z) (hz : z ∈ prod (prod κ omega) (zfNat 2)) :
      z ∈ exchange κ p q (exchange κ p q r) ↔ z ∈ r := by
    obtain ⟨x, hx, i, hi, rfl⟩ := mem_prod.mp hz
    rw [pair_exchange hx hi, pair_exchange hx (swap_bit hp hq x hi), Equiv.swap_apply_self]
  exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (he z (exchange_sub _ _ _ _ hz)).mp hz,
    fun hz ↦ (he z (((mem_cohenPoset_P hk).mp hr).2.1 hz)).mpr hz⟩

/-- Transposing the bits of `p` and `q` sends `p` to a condition compatible with `q`. -/
theorem homogeneous (hk : κ ∈ M) : PosetAutomorphism.IsHomogeneous (cohenPoset M κ hk) := by
  classical
  intro p hp q hq
  let P := cohenPoset M κ hk
  have hm := fun r hr ↦ exchange_condition hp hq (r := r) hr
  obtain ⟨π, hπ⟩ := PosetAutomorphism.exists_of_involution P (exchange κ p q)
    (exchange_def hk (trans P.P_mem hp) (trans P.P_mem hq)) hm
    (fun _ hr ↦ exchange_twice hp hq hr) (by
      change exchange κ p q ∅ = ∅
      ext z
      refine ⟨fun hz ↦ ?_, fun hz ↦ (notMem_empty _ hz).elim⟩
      obtain ⟨_, _, _, _, _, hb⟩ := mem_pairSep.mp hz
      exact (notMem_empty _ (bit_iff.mp hb)).elim) (by
      intro r s hrs
      obtain ⟨hr, hs, hsub⟩ := (cohenPoset_le_iff hk).mp hrs
      refine (cohenPoset_le_iff hk).mpr ⟨hm r hr, hm s hs, fun z hz ↦ ?_⟩
      obtain ⟨x, hx, i, hi, rfl⟩ := mem_prod.mp (exchange_sub _ _ _ _ hz)
      exact (pair_exchange hx hi).mpr (hsub ((pair_exchange hx hi).mp hz)))
  refine ⟨π, ?_⟩
  rw [hπ p hp]
  refine cohenPoset_union_compat hk (hm p hp) hq fun x i j hi hj ↦ ?_
  obtain ⟨hx, hi'⟩ := pair_mem_prod.mp (exchange_sub _ _ _ _ hi)
  have he :=
    (apply_eq_of_mem ((mem_cohenPoset_P hk).mp hp).2.2.1 ((pair_exchange hx hi').mp hi)).symm
  rw [Equiv.swap_apply_eq_iff, Equiv.swap_apply_left] at he
  exact he.trans (apply_eq_of_mem ((mem_cohenPoset_P hk).mp hq).2.2.1 hj)

end Cohen

end TopologyByExample.Forcing
