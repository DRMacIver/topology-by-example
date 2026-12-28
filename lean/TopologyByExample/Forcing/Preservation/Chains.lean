/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Name
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Trace
import TopologyByExample.Forcing.FormulaMeta.Forcing
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A ground test for the preservation of countable chains

An uncountable chain for a relation on `ω₁` in a ccc extension amounts to
an unbounded family of possible members and conditions putting them in
the chain. Two different indices with compatible conditions must be
comparable. This formulation makes reflection and definability immediate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset

/-- Read a named subset of `X` below `p` as a ground table of pairs
`(label, condition)`. Outside the cone the table reads as the empty set. -/
theorem ForcingPoset.exists_table_below {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {X p : ZFSet.{u}} (σ : P.Name) (hx : X ∈ M.carrier) (hp : p ∈ P.P) :
    ∃ W ∈ M.carrier, ∀ H, ∀ hh : IsGeneric P H, ∀ i ∈ X,
      (∃ q ∈ H, ZFSet.pair i q ∈ W) ↔ p ∈ H ∧ i ∈ σ.eval hh := by
  obtain ⟨A, ha, he⟩ := P.exists_readRelation_of_name hx σ.mem σ.isName
  let W := ZFSet.pairSep (fun i q ↦ ZFSet.pair q p ∈ P.le ∧
    ∃ r ∈ P.P, ZFSet.pair q r ∈ P.le ∧ ZFSet.pair r i ∈ A) X P.P
  have hw : W ∈ M.carrier := by
    have := P.P_mem
    have := P.le_mem
    have := trans P.P_mem hp
    exact pairSep_mem (by zfdef) hx P.P_mem
  refine ⟨W, hw, fun H hh i hi ↦ ?_⟩
  have h := ForcingPoset.mem_readRelation (X := X) (R := A) (x := i) hh.subset
  rw [he H hh, ZFSet.mem_inter, and_iff_right hi, and_iff_right hi] at h
  constructor
  · rintro ⟨q, hq, hqi⟩
    obtain ⟨-, -, hqp, r, hr, hqr, hri⟩ := pair_mem_pairSep.mp hqi
    exact ⟨hh.upward hq hp hqp, h.mpr ⟨_, hh.upward hq hr hqr, hri⟩⟩
  rintro ⟨hp, hi'⟩
  obtain ⟨r, hr, hri⟩ := h.mp hi'
  obtain ⟨q, hq, hqp, hqr⟩ := hh.directed hp hr
  exact ⟨q, hq, pair_mem_pairSep.mpr ⟨hi, hh.subset hq, hqp, r, hh.subset hr, hqr, hri⟩⟩

/-- Any unbounded family of labels and conditions allows a compatible pair
whose indices are not related in increasing order. -/
@[expose] def KeepsChainsCountable (V : Set ZFSet.{u}) (O X L D : ZFSet.{u}) : Prop :=
  ∀ W ∈ V, (∀ γ ∈ O, ∃ i ∈ O, ∃ p ∈ X, γ ∈ i ∧ ZFSet.pair i p ∈ W) →
    ∃ i ∈ O, ∃ j ∈ O, i ∈ j ∧ ZFSet.pair i j ∉ D ∧ ∃ p ∈ X, ∃ q ∈ X,
      ZFSet.pair i p ∈ W ∧ ZFSet.pair j q ∈ W ∧ Meets X L p q

theorem uniform_keepsChainsCountable : Uniform.{u} fun V _ ρ ↦
    KeepsChainsCountable V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold KeepsChainsCountable Meets
  uform_auto

namespace KeepsChainsCountable

variable {V V' : Set ZFSet.{u}} {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {O X L D : ZFSet.{u}}

theorem anti (h : KeepsChainsCountable V O X L D) (hsub : V' ⊆ V) :
    KeepsChainsCountable V' O X L D := fun W hW ↦ h W (hsub hW)

theorem of_generic (hp : HasCCC M.carrier P)
    (h : ∀ G, ∀ hG : IsGeneric P G, ∀ C ∈ (M.extend _ hG).carrier,
      (∀ i ∈ C, i ∈ aleph1In M.carrier) → (∀ i ∈ C, ∀ j ∈ C, i ∈ j → ZFSet.pair i j ∈ D) →
        IsCountableIn (M.extend _ hG).carrier C) :
    KeepsChainsCountable M.carrier (aleph1In M.carrier) P.P P.le D := by
  intro W hW hu
  obtain ⟨G, hG, hg⟩ := Filling.exists_generic_unbounded M P hp hW hu
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let A := ZFSet.sep (fun i ↦ ∃ p ∈ genericSet P G, ZFSet.pair i p ∈ W) (aleph1In M.carrier)
  have ha : A ∈ (M.extend _ hG).carrier := by
    have := hm hW
    have : genericSet P G ∈ (M.extend _ hG).carrier :=
      genericSet_mem_genericExtension _ hG.toIsFilter
    exact sep_mem_of_definable (by zfdef) (hm aleph1In_mem)
  have hn := (unbounded_aleph1_iff_not_isCountableIn_ext M P hp hG ha ZFSet.sep_subset).mp
    fun γ hγ ↦ by
      obtain ⟨i, hi, p, hpg, hγi, hw⟩ := hg _ hγ
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, p, (mem_genericSet hG.subset).mpr hpg, hw⟩, hγi⟩
  by_contra he
  refine hn (h G hG A ha (fun _ ha ↦ ZFSet.sep_subset ha) fun i hi j hj hij ↦ ?_)
  obtain ⟨hi, p, hp, hpi⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨hj, q, hq, hqj⟩ := ZFSet.mem_sep.mp hj
  rw [mem_genericSet hG.subset] at hp hq
  exact by_contra fun h' ↦ he ⟨i, hi, j, hj, hij, h', p, hG.subset hp, q, hG.subset hq,
    hpi, hqj, hG.compat hp hq⟩

theorem chain (h : KeepsChainsCountable M.carrier (aleph1In M.carrier) P.P P.le D)
    (hp : HasCCC M.carrier P) (hd : D ∈ M.carrier) {G} (hG : IsGeneric P G)
    (C) (hC : C ∈ (M.extend _ hG).carrier) (hs : ∀ i ∈ C, i ∈ aleph1In M.carrier)
    (hc : ∀ i ∈ C, ∀ j ∈ C, i ∈ j → ZFSet.pair i j ∈ D) :
    IsCountableIn (M.extend _ hG).carrier C := by
  have ho := aleph1In_mem (M := M.carrier)
  by_contra hn
  have hu := (unbounded_aleph1_iff_not_isCountableIn_ext M P hp hG hC (fun _ ↦ hs _)).mpr hn
  obtain ⟨τ, hτ, hτn, rfl⟩ := hC
  let σ : P.Name := ⟨τ, hτ, hτn⟩
  have hh := (cone% P [c := σ, d := P.checkName hd] in _V =>
    ∀ i ∈ c, ∀ j ∈ c, i ∈ j → ZFSet.pair i j ∈ d) hG
  simp only [forcing_simps] at hh
  obtain ⟨p, hpG, hf⟩ := hh hc
  obtain ⟨W, hw, read⟩ := ForcingPoset.exists_table_below σ ho (hG.subset hpG)
  obtain ⟨i, hi, j, hj, hij, hn, q, hq, r, hr, hqi, hrj, t, ht, htq, htr⟩ :=
    h W hw fun γ hγ ↦ by
      obtain ⟨i, hi, hγi⟩ := hu _ hγ
      obtain ⟨q, hq, hqi⟩ := (read G hG i (hs _ hi)).mpr ⟨hpG, hi⟩
      exact ⟨_, hs _ hi, _, hG.subset hq, hγi, hqi⟩
  obtain ⟨H, hH, htH⟩ := exists_generic M P ht
  obtain ⟨hpH, hi'⟩ := (read H hH i hi).mp ⟨_, hH.upward htH hq htq, hqi⟩
  obtain ⟨-, hj'⟩ := (read H hH j hj).mp ⟨_, hH.upward htH hr htr, hrj⟩
  exact hn (hf H hH hpH i hi' j hj' hij)

assert_standard_axioms of_generic
assert_standard_axioms chain

end KeepsChainsCountable

end TopologyByExample.Forcing
