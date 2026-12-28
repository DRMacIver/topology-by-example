/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.RandomEscape.Support
import TopologyByExample.Forcing.CohenSymmetry.Rows
import TopologyByExample.Forcing.Definability.Choice

/-!
# Reserving columns of random stages

Outside the hereditary supports of at most ℵ₁ countable families of conditions
we reserve distinct stages for the entries of ω₁ many columns. For any such
assignment of stages, only a bounded set of columns meets a single countable
support. The assignments and the bounds are chosen inside the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e D F j : ZFSet.{u}}

/-- Select witnesses for a definable requirement on each value of an internal function. -/
private theorem select_for_values {B C : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : D ∈ M) (hf : F ∈ M) (hff : ZFSet.IsFunc D B F) (hc : C ∈ M)
    (dr : Definable2 M R) (hex : ∀ x ∈ B, ∃ y ∈ C, R x y) :
    ∃ g ∈ M, ZFSet.IsFunc D C g ∧ ∀ r ∈ D, R (apply F r) (apply g r) := by
  let Q (r y : ZFSet.{u}) := ∀ x ∈ ran F, ZFSet.pair r x ∈ F → R x y
  have dq : Definable2 M Q :=
    DefinablePred.ball_const trans (ran_mem hf)
      ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.imp
        (dr.reindex (fun | 0 => 0 | _ => 2)))
  obtain ⟨g, hg, hgf, hq⟩ := exists_selector_of_definable hd hc dq (by
    intro r hr
    obtain ⟨y, hy, h⟩ := hex _ (apply_mem_codomain hff hr)
    refine ⟨y, hy, fun x _ hx ↦ ?_⟩
    rwa [← apply_eq_of_mem (isFunction_of_isFunc hff) hx])
  exact ⟨g, hg, hgf, fun r hr ↦ hq r hr _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hr⟩)
    (pair_apply_mem_of_isFunc hff hr)⟩

private theorem stage_family (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph2In M)
      (funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) e)
    (hd : D ∈ M) (hF : F ∈ funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M)))) :
    ∃ g ∈ M, ZFSet.IsFunc D (cntSubsetsIn M (aleph2In M)) g ∧
      ∀ r ∈ D, ∃ Y ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
        Hereditary e (apply F r) Y ∧ apply g r = dom (ZFSet.sUnion Y) := by
  have hc := cntSubsetsIn_mem (fsDomain_mem (M := M) aleph2In_mem)
  obtain ⟨hfm, hff⟩ := (mem_funsIn hd hc).mp hF
  obtain ⟨f, hm, h, hsel⟩ := select_for_values hd hfm hff hc (definable_hereditary he)
    (fun _ h ↦ exists_hereditary he hf h)
  have di : Internal M (fun Y ↦ dom (ZFSet.sUnion Y)) := Internal.domain.comp Internal.union
  obtain ⟨g, hg, hgf, heq⟩ := select_for_values hd hm h (cntSubsetsIn_mem aleph2In_mem)
    di.definable (fun _ hY ↦ ⟨_, stages_countable hY, rfl⟩)
  exact ⟨g, hg, hgf, fun r hr ↦ ⟨_, apply_mem_codomain h hr, hsel r hr, heq r hr⟩⟩

private theorem reserve {U : ZFSet.{u}} (hu : U ∈ M) (hs : SmallIn M U) :
    ∃ j ∈ M, IsInjection (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M) j ∧
      ∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
        apply j (ZFSet.pair a (ZFSet.pair n i)) ∉ U := by
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  have h₂ : aleph2In M ∈ M := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let B := aleph2In M \ U
  have hb : B ∈ M := sdiff_mem h₂ hu
  have hbig : ¬IsCountableIn M B := by
    intro hc
    refine not_hasInjectionIn_aleph2In_aleph1In
      (hasInjectionIn_trans h₂ (union_mem hb hu) h₁ (hasInjectionIn_of_subset h₂ ?_)
        (hasInjectionIn_union_aleph1 hb hu (smallIn_of_isCountableIn hb hc) hs))
    intro x hx
    exact ZFSet.mem_union.mpr (or_iff_not_imp_right.mpr fun hn ↦ ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)
  have hw₂ := prod_mem hw hw
  have hprod := hasInjectionIn_prod_of_bounds h₁ isCardinalIn_aleph1In omega_subset_aleph1In
    h₁ hw₂ (hasInjectionIn_refl h₁) (smallIn_of_isCountableIn hw₂ hasInjectionIn_omega_prod_omega)
  obtain ⟨j, hj, hi⟩ := hasInjectionIn_trans (prod_mem h₁ hw₂) h₁ hb hprod
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hb hw hbig)
  refine ⟨j, hj, ⟨⟨?_, hi.1.2⟩, ?_⟩, fun _ ha _ hn _ hi' ↦
    (ZFSet.mem_sdiff.mp (apply_mem_codomain hi.1
      (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hn, hi'⟩⟩))).2⟩
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).1⟩
  exact fun x hx y hy z _ h h' ↦ hi.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2 h h'

/-- Assign disjoint columns of random stages avoiding the hereditary supports
of all the given families of conditions. -/
theorem exists_fresh_columns (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph2In M)
      (funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) e)
    (hd : D ∈ M) (hs : SmallIn M D)
    (hF : F ∈ funsIn M D (cntSubsetsIn M (fsDomain M (aleph2In M)))) :
    ∃ j ∈ M, IsInjection (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M) j ∧ ∀ r ∈ D, ∃ Y ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
        Hereditary e (apply F r) Y ∧ ∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
          apply j (ZFSet.pair a (ZFSet.pair n i)) ∉ dom (ZFSet.sUnion Y) := by
  obtain ⟨g, hg, hgf, hsel⟩ := stage_family he hf hd hF
  have hsmall : SmallIn M (ZFSet.sUnion (ran g)) := by
    refine hasInjectionIn_sUnion_of_aleph1 (ran_mem hg) (smallIn_ran hs hd hg hgf) ?_
    intro X hx
    obtain ⟨r, hr, rfl⟩ := (range_iff hgf).mp hx
    obtain ⟨hm, _, hc⟩ := (mem_cntSubsetsIn aleph2In_mem).mp (apply_mem_codomain hgf hr)
    exact smallIn_of_isCountableIn hm hc
  obtain ⟨j, hj, hi, h⟩ := reserve (sUnion_mem (ran_mem hg)) hsmall
  refine ⟨j, hj, hi, fun r hr ↦ ?_⟩
  obtain ⟨Y, hy, hY, heq⟩ := hsel r hr
  refine ⟨Y, hy, hY, ?_⟩
  rw [← heq]
  exact fun a ha n hn i hi' ht ↦ h a ha n hn i hi'
    (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf hr⟩, ht⟩)

/-- Some position in column `a` is assigned to stage `x`. -/
private def InColumn (j a x : ZFSet.{u}) : Prop :=
  ∃ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ∃ v ∈ dom j,
    v = ZFSet.pair a t ∧ ZFSet.pair v x ∈ j

private theorem definable_inColumn (hj : j ∈ M) : Definable2 M (InColumn j) :=
  DefinablePred.bex_const trans (prod_mem omega_mem omega_mem)
    (DefinablePred.bex_const trans (dom_mem hj)
      ((Delta0Pred.isPair trans nonempty 2 1 0).toDefinable.and
        (Delta0Pred.pair_mem_const trans nonempty hj 0 3).toDefinable))

private theorem column_bound (hj : j ∈ M)
    (hi : IsInjection (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M) j)
    {X : ZFSet.{u}} (hx : X ∈ cntSubsetsIn M (aleph2In M)) :
    ∃ β ∈ aleph1In M, ∀ a ∈ aleph1In M, ∀ x ∈ X, InColumn j a x → a ∈ β := by
  obtain ⟨hm, hs, hc⟩ := (mem_cntSubsetsIn aleph2In_mem).mp hx
  let A := ZFSet.sep (fun a ↦ ∃ x ∈ X, InColumn j a x) (aleph1In M)
  have hd := definable_inColumn hj
  have ha : A ∈ M := sep_mem_of_definable (P := fun a ↦ ∃ x ∈ X, InColumn j a x)
    (DefinablePred.bex_const trans hm (hd.reindex (fun | 0 => 1 | _ => 0))) aleph1In_mem
  have hsub : A ⊆ aleph1In M := ZFSet.sep_subset
  obtain ⟨g, hg, hgf, hsel⟩ := exists_selector_of_definable ha hm hd
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  have hinj : IsInjection A X g := by
    refine isInjection_of_apply_inj hgf fun a ha b hb heq ↦ ?_
    obtain ⟨t, ht, _, _, rfl, h⟩ := hsel a ha
    obtain ⟨s, hs', _, _, rfl, h'⟩ := hsel b hb
    rw [← heq] at h'
    exact (ZFSet.pair_inj.mp (hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hsub ha, ht⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hsub hb, hs'⟩) _ (hs (apply_mem_codomain hgf ha)) h h')).1
  obtain ⟨β, hβ, h⟩ := exists_bound_of_isCountableIn_aleph1 ha hsub
    (isCountableIn_of_hasInjectionIn ha hm ⟨g, hg, hinj⟩ hc)
  exact ⟨β, hβ, fun _ ha x hx h' ↦ h _ (ZFSet.mem_sep.mpr ⟨ha, x, hx, h'⟩)⟩

/-- Bound the columns meeting each hereditary support by an ordinal below ω₁.
The function assigning these bounds belongs to the ground model. -/
theorem exists_column_bounds (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph2In M)
      (funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) e)
    (hj : j ∈ M)
    (hi : IsInjection (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (aleph2In M) j)
    (hF : F ∈ funsIn M (aleph1In M) (cntSubsetsIn M (fsDomain M (aleph2In M)))) :
    ∃ b ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) b ∧
      ∀ r ∈ aleph1In M, ∃ Y ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
        Hereditary e (apply F r) Y ∧ ∀ a ∈ aleph1In M, a ∉ apply b r →
          ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
            apply j (ZFSet.pair a (ZFSet.pair n i)) ∉ dom (ZFSet.sUnion Y) := by
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨g, hg, hgf, hsel⟩ := stage_family he hf h₁ hF
  let R (X β : ZFSet.{u}) := ∀ a ∈ aleph1In M, ∀ x ∈ X, InColumn j a x → a ∈ β
  have dr : Definable2 M R :=
    DefinablePred.ball_const trans h₁ (DefinablePred.ball trans 1
      (((definable_inColumn hj).reindex (fun | 0 => 1 | _ => 0)).imp
        (DefinablePred.mem nonempty 1 3)))
  obtain ⟨b, hb, hbf, h⟩ := select_for_values h₁ hg hgf h₁ dr
    (fun _ hx ↦ column_bound hj hi hx)
  refine ⟨b, hb, hbf, fun r hr ↦ ?_⟩
  obtain ⟨Y, hy, hY, heq⟩ := hsel r hr
  refine ⟨Y, hy, hY, ?_⟩
  rw [← heq]
  intro a ha hna n hn i hi' hx
  have ht := ZFSet.pair_mem_prod.mpr ⟨hn, hi'⟩
  have hp := pair_apply_mem_of_isFunc hi.1 (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)
  exact hna (h r hr a ha _ hx ⟨_, ht, _, mem_dom.mpr ⟨_, hp⟩, rfl, hp⟩)

end TopologyByExample.Forcing.RandomEscape
