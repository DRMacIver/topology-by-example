/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Sequence
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Thinning a large family by small codes

If each of ω₂ many positions admits a code from a set of size at most ℵ₁,
one code works on a subfamily of size ω₂. The relation need only be definable
in the model and no unique choice of codes is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {J D : ZFSet.{u}}

/-- Large subsets of the second uncountable ordinal in the ground model. -/
structure Large (M : Set ZFSet.{u}) [TransitiveModel M] (J : ZFSet.{u}) : Prop where
  /-- The subset belongs to the model. -/
  mem : J ∈ M
  /-- Each row is indexed by an ordinal below ω₂. -/
  sub : J ⊆ aleph2In M
  /-- Its cardinality exceeds ℵ₁ in the model. -/
  big : ¬SmallIn M J

/-- A large set meets every strict tail. -/
theorem Large.above (h : Large M J) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) :
    ∃ i ∈ J, β ∈ i := by
  have ho := isOrdinal_aleph2In (M := M)
  have hs := isLimitOrdinal_aleph2In.2.2 _ hβ
  by_contra! hno
  refine h.big (hasInjectionIn_trans h.mem (trans aleph2In_mem hs) aleph1In_mem
    (hasInjectionIn_of_subset h.mem ?_) (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hs))
  intro i hi
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hβ) (ho.mem (h.sub hi)) with h | rfl | h
  · exact (hno _ hi h).elim
  · simp
  simp [h]

/-- Uniformise a definable choice from a small set of codes on a large subfamily. -/
theorem Large.thin (h : Large M J) (hD : D ∈ M) (hsmall : SmallIn M D)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M R)
    (hex : ∀ i ∈ J, ∃ d ∈ D, R i d) :
    ∃ J' ⊆ J, Large M J' ∧ ∃ d ∈ D, ∀ i ∈ J', R i d := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hk : aleph2In M ∈ M := aleph2In_mem
  let B (d β : ZFSet.{u}) := ∀ i ∈ J, R i d → i ∈ β
  have db : Definable2 M B :=
    DefinablePred.ball_const ht h.mem (hd.imp (DefinablePred.mem hn 0 2))
  by_contra hno
  obtain ⟨b, hbm, hbf, hb⟩ := Singular.select_rel hD hk db (by
    intro d hdm
    let K := ZFSet.sep (fun i ↦ R i d) J
    have hkm : K ∈ M := sep_mem_of_definable (P := fun i ↦ R i d)
      ((hd.reindex (fun | 0 => 1 | _ => 0)).spec (ht hD hdm)) h.mem
    have hks : K ⊆ aleph2In M := fun _ hi ↦ h.sub (ZFSet.mem_sep.mp hi).1
    have hkSmall : SmallIn M K := by
      by_contra hbig
      exact hno ⟨K, ZFSet.sep_subset, ⟨hkm, hks, hbig⟩, d, hdm, fun _ hi ↦ (ZFSet.mem_sep.mp hi).2⟩
    obtain ⟨β, hβ, hsub⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hkm hks hkSmall
    exact ⟨β, hβ, fun i hi hi' ↦ hsub (ZFSet.mem_sep.mpr ⟨hi, hi'⟩)⟩)
  obtain ⟨β, hβ, hlt⟩ := exists_bound_of_smallIn hsmall hD hbm hbf (fun _ hx ↦ hx)
  obtain ⟨i, hi, hβi⟩ := h.above hβ
  obtain ⟨d, hdm, hd'⟩ := hex i hi
  have hit := pair_apply_mem_of_isFunc hbf hdm
  have hib := (isOrdinal_aleph2In.mem hβ).isTransitive _ (hlt _ hdm _ hit) (hb _ _ hit _ hi hd')
  exact ZFSet.mem_irrefl i ((isOrdinal_aleph2In.mem (h.sub hi)).isTransitive β hβi hib)

/-- Thin a family of subsets of a countable set using CH. -/
theorem Large.same_set (h : Large M J) (hCH : CHIn M) (hD : D ∈ M) (hc : IsCountableIn M D)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M R) :
    ∃ J' ⊆ J, Large M J' ∧ ∀ i ∈ J', ∀ j ∈ J', ∀ d ∈ D, R i d ↔ R j d := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  let code (i S : ZFSet.{u}) := ∀ d ∈ D, R i d ↔ d ∈ S
  have dc : Definable2 M code :=
    DefinablePred.ball_const ht hD
      ((hd.reindex (fun | 0 => 1 | _ => 0)).iff (DefinablePred.mem hn 0 2))
  have hs : SmallIn M (powersetIn M D) := hasInjectionIn_trans (powersetIn_mem hD)
    (powersetIn_mem omega_mem) aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn hD omega_mem hc) hCH
  obtain ⟨J', hsub, hl, S, _, hS⟩ := h.thin (powersetIn_mem hD) hs dc (by
    intro i hi
    have hm : ZFSet.sep (R i) D ∈ M := sep_mem_of_definable (P := R i)
      (hd.spec (ht h.mem hi)) hD
    exact ⟨_, (mem_powersetIn hD).mpr ⟨hm, ZFSet.sep_subset⟩, fun d hd ↦
      ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hd, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩⟩)
  exact ⟨J', hsub, hl, fun i hi j hj d hd ↦ (hS i hi d hd).trans (hS j hj d hd).symm⟩

end TopologyByExample.Forcing.CohenSymmetry
