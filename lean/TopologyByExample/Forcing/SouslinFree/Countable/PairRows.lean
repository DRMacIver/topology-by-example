/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# Pairs of natural numbers and bits

A coding of pairs of a natural number and a bit splits into two injections with
disjoint ranges. This identifies the rows used for inseparable steps of towers
with a special case of the rows used for escaping pairs.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RowHitting

namespace TrivialInPowerRows

/-- Two injections on the natural numbers with disjoint ranges. -/
structure Digits (c₀ c₁ : ZFSet.{u}) : Prop where
  zero : IsInjection ZFSet.omega ZFSet.omega c₀
  one : IsInjection ZFSet.omega ZFSet.omega c₁
  ne : ∀ i j n, ZFSet.pair i n ∈ c₀ → ZFSet.pair j n ∉ c₁

/-- The poset preserves the rows given by each pair of injections with disjoint ranges. -/
@[expose] def KeepsEscape (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ c₀ c₁, Digits c₀ c₁ → RowPreservingFor V Q (c₀ ∪ c₁)

/-- A poset which preserves all rows preserves those of two injections. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.RowPreserving.keepsEscape {V : Set ZFSet.{u}}
    [TransitiveModel V] {Q : ForcingPoset V} (h : RowPreserving V Q) : KeepsEscape V Q :=
  fun _ _ _ ↦ h _

end TrivialInPowerRows

namespace FarQSetRows

open TrivialInPowerRows

/-- The row of `m` consists of the codes of `(m, 0)` and `(m, 1)`. -/
@[expose] def pairRows (p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ ∃ c ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair m c) i ∈ p)
    ZFSet.omega ZFSet.omega

/-- The function `p` codes the pairs `(m, c)` with `c < 2` by natural numbers. -/
@[expose] def IsCoding (p : ZFSet.{u}) : Prop :=
  IsInjection (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega p

section Coding

variable {p m c i : ZFSet.{u}} (hp : IsCoding p)
include hp

theorem IsCoding.exists_code (hm : m ∈ ZFSet.omega.{u}) (hc : c ∈ zfNat.{u} 2) :
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair m c) i ∈ p := by
  obtain ⟨i, hi, -⟩ := hp.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩)
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hp.1.1 hi)).2, hi⟩

theorem IsCoding.inj {m' c' : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair m c) i ∈ p)
    (h' : ZFSet.pair (ZFSet.pair m' c') i ∈ p) : m = m' ∧ c = c' :=
  ZFSet.pair_inj.mp (hp.2 _ (ZFSet.pair_mem_prod.mp (hp.1.1 h)).1 _
    (ZFSet.pair_mem_prod.mp (hp.1.1 h')).1 i (ZFSet.pair_mem_prod.mp (hp.1.1 h)).2 h h')

theorem nonemptyRows_pairRows : NonemptyRows (pairRows p) := by
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  · obtain ⟨i, hi, h⟩ := hp.exists_code hm empty_mem_zfNat_two
    exact ⟨i, hi, pair_mem_pairSep.mpr ⟨hm, hi, _, empty_mem_zfNat_two, h⟩⟩

end Coding

/-- Every model contains a coding. -/
theorem exists_isCoding (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ p ∈ V, IsCoding p :=
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  isCountableIn_prod omega_mem h2 isCountableIn_omega
    (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))

theorem pairRows_mem {V : Set ZFSet.{u}} [TransitiveModel V] {p : ZFSet.{u}} (hp : p ∈ V) :
    pairRows p ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  exact pairSep_mem (by zfdef) omega_mem omega_mem

/-- Split a coding into the two injections, according to the digit. -/
theorem IsCoding.exists_digits {V : Set ZFSet.{u}} [TransitiveModel V] {p : ZFSet.{u}}
    (hp : IsCoding p) (hpV : p ∈ V) :
    ∃ c₀ ∈ V, ∃ c₁ ∈ V, Digits c₀ c₁ ∧ pairRows p = c₀ ∪ c₁ := by
  let c (b : ZFSet.{u}) := ZFSet.pairSep (fun m i ↦ ZFSet.pair (ZFSet.pair m b) i ∈ p)
    ZFSet.omega ZFSet.omega
  have hc {b} (hb : b ∈ V) : c b ∈ V := pairSep_mem (by zfdef) omega_mem omega_mem
  have hmem {b m i} : ZFSet.pair m i ∈ c b ↔ m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧
      ZFSet.pair (ZFSet.pair m b) i ∈ p := pair_mem_pairSep
  have hinj {b} (hb : b ∈ zfNat.{u} 2) : IsInjection ZFSet.omega ZFSet.omega (c b) := by
    refine ⟨⟨fun x hx ↦ ?_, fun m hm ↦ ?_⟩, fun m _ n _ i _ h h' ↦ ?_⟩
    · obtain ⟨m, hm, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      exact ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
    · obtain ⟨i, hi, h⟩ := hp.exists_code hm hb
      exact ⟨i, hmem.mpr ⟨hm, hi, h⟩,
        fun j hj ↦ (isFunction_of_isFunc hp.1).2 _ _ _ (hmem.mp hj).2.2 h⟩
    · exact (hp.inj (hmem.mp h).2.2 (hmem.mp h').2.2).1
  have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := mem_zfNat_two_iff.mpr (.inl rfl)
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := mem_zfNat_two_iff.mpr (.inr rfl)
  refine ⟨_, hc (trans omega_mem (zfNat_mem_omega 0)), _, hc (trans omega_mem (zfNat_mem_omega 1)),
    ⟨hinj h0, hinj h1, fun _ _ _ h h' ↦ ?_⟩, ?_⟩
  · exact zero_ne_one (zfNat_injective (hp.inj (hmem.mp h).2.2 (hmem.mp h').2.2).2)
  ext x
  rw [ZFSet.mem_union]
  constructor
  · intro h
    obtain ⟨m, hm, i, hi, rfl, b, hb, h⟩ := ZFSet.mem_pairSep.mp h
    obtain rfl | rfl := mem_zfNat_two_iff.mp hb
    · exact .inl (hmem.mpr ⟨hm, hi, h⟩)
    · exact .inr (hmem.mpr ⟨hm, hi, h⟩)
  · rintro (h | h) <;> obtain ⟨m, hm, i, hi, rfl, hv⟩ := ZFSet.mem_pairSep.mp h
    · exact pair_mem_pairSep.mpr ⟨hm, hi, _, h0, hv⟩
    · exact pair_mem_pairSep.mpr ⟨hm, hi, _, h1, hv⟩

end FarQSetRows

namespace TrivialInPowerRows

/-- Two injections with disjoint ranges exist in every model. -/
theorem exists_digits (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ c₀ ∈ V, ∃ c₁ ∈ V, Digits c₀ c₁ := by
  obtain ⟨p, hpV, hp⟩ := FarQSetRows.exists_isCoding V
  obtain ⟨c₀, h₀, c₁, h₁, hd, -⟩ := hp.exists_digits hpV
  exact ⟨c₀, h₀, c₁, h₁, hd⟩

end TrivialInPowerRows

end TopologyByExample.Forcing
