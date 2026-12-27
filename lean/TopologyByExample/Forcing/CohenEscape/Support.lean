/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.CohenSymmetry.Density
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Reserving Cohen coordinates and bounding the indices used by one bit

A nice name indexed by a set of size at most ℵ₁ leaves room for an injective
sequence of length ω₁ outside its support. For a second name, indexed by ω₁,
each deciding antichain uses only a bounded set of indices of the sequence.
The sequence and the function giving all these bounds belong to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D F j : ZFSet.{u}}

private theorem coordinate_map (hd : D ∈ M)
    (hf : F ∈ funsIn M D (antichainsIn M (Add M))) :
    ∃ g ∈ M, ZFSet.IsFunc D (cntSubsetsIn M (aleph2In M)) g ∧
      ∀ i ∈ D, apply g i = coordinates (apply F i) := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hfm, hff⟩ := (mem_funsIn hd (antichainsIn_mem (Add M))).mp hf
  have hc : Internal M coordinates :=
    Internal.domain.comp (Internal.domain.comp Internal.union)
  let R (i Y : ZFSet.{u}) := ∀ A ∈ ran F, ZFSet.pair i A ∈ F → Y = coordinates A
  have dr : Definable2 M R :=
    DefinablePred.ball_const trans (ran_mem hfm)
      ((Delta0Pred.pair_mem_const trans nonempty hfm 1 0).toDefinable.imp
        (hc.definable.reindex (fun | 0 => 0 | _ => 2)))
  obtain ⟨g, hgm, hgf, hg⟩ := Singular.select_rel hd (cntSubsetsIn_mem hk) dr (by
    intro i hi
    obtain ⟨ha, hant⟩ := (mem_antichainsIn (Add M)).mp (apply_mem_codomain hff hi)
    refine ⟨_, coordinates_countable hk ha (cohenPoset_hasCCC hk _ ha hant) hant.1,
      fun A _ h ↦ ?_⟩
    exact congrArg coordinates (apply_eq_of_mem (isFunction_of_isFunc hff) h))
  exact ⟨g, hgm, hgf, fun i hi ↦
    hg _ _ (pair_apply_mem_of_isFunc hgf hi) _ (mem_ran.mpr ⟨i, pair_apply_mem_of_isFunc hff hi⟩)
      (pair_apply_mem_of_isFunc hff hi)⟩

private theorem support_small (hd : D ∈ M) (hs : SmallIn M D)
    (hf : F ∈ funsIn M D (antichainsIn M (Add M))) :
    support F ∈ M ∧ SmallIn M (support F) := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨hfm, hff⟩ := (mem_funsIn hd (antichainsIn_mem (Add M))).mp hf
  obtain ⟨g, hgm, hgf, hg⟩ := coordinate_map hd hf
  have hm : support F ∈ M := coordinates_mem (sUnion_mem (ran_mem hfm))
  have hr : SmallIn M (ZFSet.sUnion (ran g)) := by
    refine hasInjectionIn_sUnion_of_aleph1 (ran_mem hgm) (smallIn_ran hs hd hgm hgf) ?_
    intro Y hy
    obtain ⟨i, hi, rfl⟩ := (range_iff hgf).mp hy
    obtain ⟨hY, _, hc⟩ := (mem_cntSubsetsIn hk).mp (apply_mem_codomain hgf hi)
    exact smallIn_of_isCountableIn hY hc
  refine ⟨hm, hasInjectionIn_trans hm (sUnion_mem (ran_mem hgm)) aleph1In_mem
    (hasInjectionIn_of_subset hm ?_) hr⟩
  intro x hx
  obtain ⟨p, hp, m, b, h⟩ := mem_coordinates.mp hx
  obtain ⟨i, hi, hpi⟩ := (mem_witnesses hff).mp hp
  refine ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf hi⟩, ?_⟩
  rw [hg i hi]
  exact mem_coordinates.mpr ⟨p, hpi, m, b, h⟩

/-- Reserve distinct Cohen coordinates disjoint from all witnesses of a small nice name. -/
theorem exists_fresh_coordinates (hd : D ∈ M) (hs : SmallIn M D)
    (hf : F ∈ funsIn M D (antichainsIn M (Add M))) :
    ∃ j ∈ M, IsInjection (aleph1In M) (aleph2In M) j ∧
      ∀ a ∈ aleph1In M, apply j a ∉ support F := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hm, hsmall⟩ := support_small hd hs hf
  let B := aleph2In M \ support F
  have hb : B ∈ M := sdiff_mem hk hm
  have hbig : ¬ IsCountableIn M B := by
    intro hc
    refine not_hasInjectionIn_aleph2In_aleph1In
      (hasInjectionIn_trans hk (union_mem hb hm) h₁ (hasInjectionIn_of_subset hk ?_)
        (hasInjectionIn_union_aleph1 hb hm (smallIn_of_isCountableIn hb hc) hsmall))
    intro x hx
    exact ZFSet.mem_union.mpr (or_iff_not_imp_right.mpr fun hn ↦ ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)
  obtain ⟨j, hj, hi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hb omega_mem hbig
  refine ⟨j, hj, ⟨⟨?_, hi.1.2⟩, ?_⟩, fun _ ha ↦
    (ZFSet.mem_sdiff.mp (apply_mem_codomain hi.1 ha)).2⟩
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).1⟩
  exact fun x hx y hy z _ h h' ↦ hi.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2 h h'

private theorem preimage_bound (hj : j ∈ M) (hi : IsInjection (aleph1In M) (aleph2In M) j)
    {Y : ZFSet.{u}} (hy : Y ∈ cntSubsetsIn M (aleph2In M)) :
    ∃ β ∈ aleph1In M, ∀ x ∈ Y, ∀ a ∈ aleph1In M, ZFSet.pair a x ∈ j → a ∈ β := by
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hy
  let A := ZFSet.sep (fun a ↦ ∃ x ∈ Y, ZFSet.pair a x ∈ j) (aleph1In M)
  have ha : A ∈ M :=
    sep_mem_of_definable (P := fun a ↦ ∃ x ∈ Y, ZFSet.pair a x ∈ j)
      (DefinablePred.bex_const trans hm
        (Delta0Pred.pair_mem_const trans nonempty hj 1 0).toDefinable) h₁
  have hsub : A ⊆ aleph1In M := ZFSet.sep_subset
  have hj' : HasInjectionIn M A Y := by
    refine ⟨restrict j A, restrict_mem hj ha, ⟨?_, (isFunc_restrict_of_subset hi.1 hsub).2⟩, ?_⟩
    · intro z hz
      obtain ⟨h, a, ha', y, rfl⟩ := mem_restrict.mp hz
      obtain ⟨x, hx, hax⟩ := (ZFSet.mem_sep.mp ha').2
      have he := (isFunction_of_isFunc hi.1).2 a x y hax h
      exact ZFSet.pair_mem_prod.mpr ⟨ha', he ▸ hx⟩
    exact fun a ha b hb x hx h h' ↦ hi.2 a (hsub ha) b (hsub hb) x (hs hx)
      (pair_mem_restrict.mp h).1 (pair_mem_restrict.mp h').1
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 ha hsub
    (isCountableIn_of_hasInjectionIn ha hm hj' hc)
  exact ⟨β, hβ, fun x hx _ ha h ↦ hb _ (ZFSet.mem_sep.mpr ⟨ha, x, hx, h⟩)⟩

/-- Bound the indices of all reserved coordinates used to decide each bit of a branch. -/
theorem exists_support_bound (hj : j ∈ M) (hi : IsInjection (aleph1In M) (aleph2In M) j)
    (hf : F ∈ funsIn M (aleph1In M) (antichainsIn M (Add M))) :
    ∃ b ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) b ∧
      ∀ i ∈ aleph1In M, ∀ a ∈ aleph1In M, ∀ p ∈ apply F i, ∀ m v,
        ZFSet.pair (ZFSet.pair (apply j a) m) v ∈ p → a ∈ apply b i := by
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨g, hgm, hgf, hg⟩ := coordinate_map h₁ hf
  let R (i β : ZFSet.{u}) := ∀ Y ∈ ran g, ZFSet.pair i Y ∈ g →
    ∀ x ∈ Y, ∀ a ∈ aleph1In M, ZFSet.pair a x ∈ j → a ∈ β
  have dr : Definable2 M R :=
    DefinablePred.ball_const trans (ran_mem hgm)
      ((Delta0Pred.pair_mem_const trans nonempty hgm 1 0).toDefinable.imp
        (DefinablePred.ball trans 0 (DefinablePred.ball_const trans h₁
          ((Delta0Pred.pair_mem_const trans nonempty hj 0 1).toDefinable.imp
            (DefinablePred.mem nonempty 0 4)))))
  obtain ⟨b, hbm, hbf, hb⟩ := Singular.select_rel h₁ h₁ dr (by
    intro i hi'
    obtain ⟨β, hβ, h⟩ := preimage_bound hj hi (apply_mem_codomain hgf hi')
    refine ⟨β, hβ, fun Y _ hiY ↦ ?_⟩
    rwa [← apply_eq_of_mem (isFunction_of_isFunc hgf) hiY])
  refine ⟨b, hbm, hbf, fun i hi' a ha p hp m v h ↦
    hb _ _ (pair_apply_mem_of_isFunc hbf hi') _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf hi'⟩)
      (pair_apply_mem_of_isFunc hgf hi')
      _ ?_ a ha (pair_apply_mem_of_isFunc hi.1 ha)⟩
  rw [hg i hi']
  exact mem_coordinates.mpr ⟨p, hp, m, v, h⟩

end TopologyByExample.Forcing.CohenEscape
