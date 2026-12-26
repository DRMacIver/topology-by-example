/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.SubOstaszewski.Syntax

/-!
# A sentence for countably compact dense systems of neighbourhoods

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open PureDelta0 SparseAgreementIn TransitiveModel NeighbourhoodSystem

private def CompactAt (T : Set ZFSet.{u}) (w κ S : ZFSet.{u}) : Prop :=
  ∀ f ∈ T, ZFSet.IsFunc w κ f →
    ∃ x ∈ κ, ∀ n ∈ w, ∀ k ∈ w, ∃ i ∈ w, k ∈ i ∧ ∃ b ∈ κ, ZFSet.pair i b ∈ f ∧ Nb S x n b

private theorem compact_def (w κ S : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CompactAt T (ρ w) (ρ κ) (ρ S)) :=
  PureFormula.all ((isFunc (w + 1) (κ + 1) 0).imp
    (bex (κ + 1) (ball (w + 2) (ball (w + 3) (bex (w + 4) ((mem 1 0).and
      (bex (κ + 5) ((pair_mem 1 0 5).and (delta0_nb (S + 6) 4 3 0))))))))).toPureFormula

private def ExpandedCompact (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ κ ∈ T, PureFormula.AlephAt T w κ ∧ ∃ F ∈ T, FinAt T w κ F ∧
    ∃ E ∈ T, E = ∅ ∧ ∃ S ∈ T, ((CodeAt w κ S ∧ StagesAt w κ E F S) ∧ DenseAt T w κ S) ∧
      CompactAt T w κ S

private theorem expandedCompact_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ ExpandedCompact T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((PureFormula.alephAt 1 0).and
      (PureFormula.ex ((fin_def 2 1 0).and
        (PureFormula.ex ((isEmpty 0).toPureFormula.and
          (PureFormula.ex ((((code_def 4 3 0).and (stages_def 4 3 1 2 0)).toPureFormula.and
            (dense_def 4 3 0)).and (compact_def 4 3 0))))))))))

private theorem compactAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {S : ZFSet.{u}} :
    CompactAt M ZFSet.omega (aleph1In M) S ↔ IsCompactIn M S := by
  refine forall₂_congr fun f _ ↦ forall_congr' fun hf ↦ ?_
  constructor
  · rintro ⟨x, hx, h⟩
    refine ⟨x, hx, fun n hn k hk ↦ ?_⟩
    obtain ⟨i, hi, hki, b, -, h⟩ := h n hn k hk
    exact ⟨i, hi, hki, b, h⟩
  · rintro ⟨x, hx, h⟩
    refine ⟨x, hx, fun n hn k hk ↦ ?_⟩
    obtain ⟨i, hi, hki, b, h⟩ := h n hn k hk
    exact ⟨i, hi, hki, b, (ZFSet.pair_mem_prod.mp (hf.1 h.1)).2, h⟩

private theorem expandedCompact_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    ExpandedCompact M ↔ ExistsCompactDenseSystemIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, F, hF, hFs, _, _, rfl, S, hS, ⟨⟨hc, hs⟩, hd⟩, hcc⟩
    have ek : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    subst ek
    rw [fin_iff hF] at hFs
    subst hFs
    obtain ⟨hf, hself⟩ := (code_iff hS).mp hc
    exact ⟨S, hS, ⟨hf, hself, (stages_iff hf hself).mp hs, hd⟩, compactAt_iff.mp hcc⟩
  · rintro ⟨S, hS, ⟨hf, hself, hs, hd⟩, hcc⟩
    have hF := nsvFinSubsetsIn_mem (prod_mem h1 hw)
    exact ⟨_, hw, rfl, _, h1, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, _, hF, (fin_iff hF).mpr rfl, ∅,
      empty_mem M, rfl, S, hS, ⟨⟨(code_iff hS).mpr ⟨hf, hself⟩, (stages_iff hf hself).mpr hs⟩,
        hd⟩, compactAt_iff.mpr hcc⟩

/-- A single closed sentence expresses the existence of a countably compact dense system of
neighbourhoods in every transitive model. -/
public theorem ExistsCompactDenseSystemIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ ExistsCompactDenseSystemIn M) := by
  obtain ⟨φ, hφ⟩ := expandedCompact_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (ExpandedCompact M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expandedCompact_iff M)

end TopologyByExample.Forcing.SubOstaszewski
