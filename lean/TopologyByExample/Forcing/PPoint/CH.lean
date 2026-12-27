/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PPoint.Chain
public import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Existence of an internal P-point under CH

Enumerate the subsets of ω. At each step choose an infinite set deciding
the current subset and strictly below all earlier choices modulo finite sets.
There is room for this choice because every tower has uncountable length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace PPointConstruction

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e α T X : ZFSet.{u}}

theorem decide_subset (hT : T ∈ M) (ht : IsInfiniteSubOmega T) (hx : X ∈ M) :
    ∃ Y ∈ M, IsInfiniteSubOmega Y ∧ Y ⊆ T ∧ (Y ⊆ X ∨ ∀ k ∈ Y, k ∉ X) := by
  by_cases h : IsInfiniteSubOmega (T ∩ X)
  · exact ⟨_, TransitiveModel.inter_mem hT hx, h, fun _ h ↦ (ZFSet.mem_inter.mp h).1,
      .inl fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  have hsub : T ∩ X ⊆ ZFSet.omega := fun _ h ↦ ht.1 (ZFSet.mem_inter.mp h).1
  have hn := mt (And.intro hsub) h
  push Not at hn
  obtain ⟨N, hN, hb⟩ := hn
  have hl : AlmostSubset T (T \ X) := ⟨N, hN, fun k hk hnk ↦ ZFSet.mem_sdiff.mpr
    ⟨hk, fun hkx ↦ hb k (ZFSet.mem_inter.mpr ⟨hk, hkx⟩) hnk⟩⟩
  exact ⟨_, TransitiveModel.sdiff_mem hT hx,
    ht.mono_almost hl (fun _ h ↦ ht.1 (ZFSet.mem_sdiff.mp h).1),
    fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, .inr fun _ h ↦ (ZFSet.mem_sdiff.mp h).2⟩

private def Good (M : Set ZFSet.{u}) [TransitiveModel M] (e α r Y : ZFSet.{u}) : Prop :=
  let B := TransitiveModel.powersetIn M ZFSet.omega
  IsInfiniteSubOmega Y ∧
    (∀ β ∈ α, ∀ T ∈ B, ZFSet.pair β T ∈ r →
      AlmostSubset Y T ∧ ¬ AlmostSubset T Y) ∧
    ∃ X ∈ B, ZFSet.pair α X ∈ e ∧ (Y ⊆ X ∨ ∀ k ∈ Y, k ∉ X)

private theorem good_def (he : e ∈ M) : Definable3 M (Good M e) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hb := TransitiveModel.powersetIn_mem (TransitiveModel.omega_mem (M := M))
  have hi := (definable1_infiniteSubOmega (M := M)).reindex (fun _ ↦ 2)
  have ha := definable2_almostSubset (M := M)
  have hprev := DefinablePred.ball ht 0 (DefinablePred.ball_const ht hb
    ((Delta0Pred.pair_mem ht hn 1 0 3).toDefinable.imp
      ((ha.reindex (fun | 0 => 4 | _ => 0)).and
        (ha.reindex (fun | 0 => 0 | _ => 4)).not)))
  have hd := Delta0Pred.bex_const ht hb ((Delta0Pred.pair_mem_const ht hn he 1 0).and
    ((Delta0Pred.subset ht hn 3 0).or (Delta0Pred.ball ht 3 (Delta0Pred.mem hn 0 1).not)))
  exact hi.and (hprev.and hd.toDefinable)

private theorem good_exists (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) e)
    (ha : α ∈ aleph1In M) (ht : T ∈ M)
    (hT : ZFSet.IsFunc α (TransitiveModel.powersetIn M ZFSet.omega) T)
    (hi : ∀ β ∈ α, IsInfiniteSubOmega (apply T β))
    (hm : ∀ γ ∈ α, ∀ β ∈ γ,
      AlmostSubset (apply T γ) (apply T β) ∧ ¬ AlmostSubset (apply T β) (apply T γ)) :
    ∃ Y ∈ TransitiveModel.powersetIn M ZFSet.omega, Good M e α T Y := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have haM := TransitiveModel.trans aleph1In_mem ha
  have hp : ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      IsInfiniteSubOmega S ∧ ∀ β ∈ α, AlmostSubset S (apply T β) := by
    by_contra! h
    exact not_isCountableIn_of_isTowerIn haM ht
      ⟨isOrdinal_aleph1In.mem ha, hT, hi, fun β _ γ hg hbg ↦ hm γ hg β hbg, h⟩
      (isCountableIn_of_mem_aleph1In ha)
  obtain ⟨S, hS, hs, hbelow⟩ := hp
  obtain ⟨A, hA, D, -, has, hds, hdis, ha', hd⟩ :=
    exists_disjoint_infinite_split ((TransitiveModel.mem_powersetIn hw).mp hS).1 hs
  obtain ⟨Y, hY, hy, hya, hdec⟩ := decide_subset hA ha' (apply_mem he haM)
  have hys : Y ⊆ S := fun _ h ↦ has (hya h)
  refine ⟨Y, (TransitiveModel.mem_powersetIn hw).mpr ⟨hY, hy.1⟩, hy, ?_, _,
    apply_mem_codomain hf ha, pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ ha), hdec⟩
  intro β hb X _ hx
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hT) hx
  refine ⟨(AlmostSubset.of_subset hys).trans (hbelow _ hb) hy.1, fun h ↦ ?_⟩
  obtain ⟨N, hN, hsub⟩ := (hbelow β hb).trans h hs.1
  obtain ⟨k, hk, hnk⟩ := hd.2 N hN
  have hm : k ∈ A ∩ D := ZFSet.mem_inter.mpr ⟨hya (hsub k (hds hk) hnk), hk⟩
  exact ZFSet.notMem_empty k (hdis ▸ hm)

theorem restrict_function {A B f α : ZFSet.{u}} (hf : ZFSet.IsFunc A B f)
    (hs : α ⊆ A) : ZFSet.IsFunc α B (restrict f α) := by
  refine ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hf.1 hz)).2⟩
  obtain ⟨y, hy, h⟩ := hf.2 x (hs hx)
  exact ⟨y, pair_mem_restrict.mpr ⟨hy, hx⟩, fun z hz ↦ h z (pair_mem_restrict.mp hz).1⟩

private theorem good_chain (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) e)
    (ht : T ∈ M)
    (hT : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) T)
    (hrec : ∀ α ∈ aleph1In M,
      (∃ Y ∈ TransitiveModel.powersetIn M ZFSet.omega, Good M e α (restrict T α) Y) →
        Good M e α (restrict T α) (apply T α)) :
    ∀ α ∈ aleph1In M, Good M e α (restrict T α) (apply T α) := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro ha
    have htα := isOrdinal_aleph1In.isTransitive α ha
    have hφ := isOrdinal_aleph1In.mem ha
    have heq (β) (hb : β ∈ α) :=
      apply_restrict (isFunction_of_isFunc hT) ((dom_eq_of_isFunc hT).symm ▸ htα hb) hb
    apply hrec _ ha
    apply good_exists he hf ha (restrict_mem ht (TransitiveModel.trans aleph1In_mem ha))
      (isFunc_restrict_of_subset hT htα)
    · intro β hb
      rw [heq _ hb]
      exact (ih β hb (htα hb)).1
    intro γ hg β hb
    have hb' := hφ.isTransitive _ hg hb
    rw [heq _ hg, heq _ hb']
    exact (ih γ hg (htα hg)).2.1 β hb _ (apply_mem_codomain hT (htα hb'))
      (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hT)
        ((dom_eq_of_isFunc hT).symm ▸ htα hb'), hb⟩)

end PPointConstruction

open PPointConstruction

/-- Every transitive model of CH contains a free P-point on ω. -/
theorem exists_pPoint_of_ch {M : Set ZFSet.{u}} [TransitiveModel M] (h : CHIn M) :
    ∃ U, IsPPointIn M U := by
  obtain ⟨e, he, hf, hs⟩ := chIn_iff_hasSurjectionIn.mp h
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hb : ZFSet.omega ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩
  obtain ⟨T, ht, hT, hrec⟩ := exists_recursion_of_definable aleph1In_mem isOrdinal_aleph1In
    (TransitiveModel.powersetIn_mem hw) hb (good_def he)
  have hc := good_chain he hf ht hT hrec
  refine exists_pPoint_of_chain ht hT (fun α ha ↦ (hc α ha).1) ?_ ?_
  · intro α ha β hb
    have hβ := isOrdinal_aleph1In.isTransitive α ha hb
    exact ((hc α ha).2.1 β hb _ (apply_mem_codomain hT hβ)
      (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hT)
        ((dom_eq_of_isFunc hT).symm ▸ hβ), hb⟩)).1
  intro X hX
  obtain ⟨α, ha, hax⟩ := hs X hX
  obtain ⟨Y, _, hay, hh⟩ := (hc α ha).2.2
  have heq := (isFunction_of_isFunc hf).2 α Y X hay hax
  subst Y
  exact ⟨α, ha, hh.imp_right fun h _ hk ↦ ZFSet.mem_sdiff.mpr ⟨(hc α ha).1.1 hk, h _ hk⟩⟩

end TopologyByExample.Forcing
