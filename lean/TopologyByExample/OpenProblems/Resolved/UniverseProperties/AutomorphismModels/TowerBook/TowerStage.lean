/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.StageSplits
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.TowerBook
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# The iteration treats all automorphisms

Take the iteration of `exists_towerBook`, and suppose that in its last model `ℵ₁` nowhere dense sets
do not cover Cantor space. For each lifted automorphism of the last model which is not induced by a
relation, and each closure test, some closed stage uses the poset of a tower along earlier stages
for the restriction of this automorphism (`IsTowerBook.exists_tower_stage`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  Forcing.MixedTower IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E g R₀ e F : ZFSet.{u}}

/-- **All automorphisms are treated.** -/
theorem IsTowerBook.exists_tower_stage (hB : IsTowerBook B E g R₀ e) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hs : ∀ β ∈ aleph2In M.carrier, β ∉ limitStages M.carrier → Harmless hG β)
    (hcov : ¬ MeagreCoveringEqAleph1In (St hG B.index_top)) (hFm : F ∈ St hG B.index_top)
    (hF : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F)
    (hL : LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F)
    (hn : ¬ Ind (St hG B.index_top) (ofFun F) univ) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : ClosureTest M.carrier P) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ClosedFor P α ∧ B.Good α ∧
      ReflectsTo (St hG (B.index_lt hα)) F ∧
      LocalTo (St hG (B.index_lt hα)) (St hG B.index_top) (ofFun F) ∧
      ∃ m f v π, StageRun hG hα E g m (below (St hG (B.index_lt hα)) F) f v ∧
        π ∈ St hG (B.index_lt hα) ∧ RelData (aleph1In M.carrier) (B.rel hα (B.res G α)) v π := by
  have hE := hB.guesses.names
  obtain ⟨Q₁, hQ₁, h1⟩ := exists_stageTest hG hE hCH hcov hFm hF hL
  obtain ⟨Q₂, hQ₂, h2⟩ := exists_splitTest hG hE hCH hFm hF hL
    (splits_top hG (hB.stationaryStages hG) hE hCH hcov (hB.splitsStages hG hs) hFm hF hL)
  obtain ⟨α, hα, hb, hcl, hr, hgα⟩ := hB.guesses.guess B G hG F hFm hF hL _
    ((hP.and hQ₁).and hQ₂)
  obtain ⟨hl, m, hm, hfil, href⟩ := h1 α hα hb (hcl.mono fun _ _ h ↦ h.1.2)
  have hFf := isFunction_of_isFunc hF
  have hnα := hl.not_ind_below hr hFf
    (st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)))
      (STerm.real (STerm.setOf (P := fun (_ : ℕ) _ ↦ True) (Term.eq (.const 0) (.const 0) |>.of_iff
        fun _ _ ↦ by simp))) hn
  obtain ⟨ε, T, U, hR⟩ := exists_codedRun (chIn_stage hCH B hα (res_gen hG (B.index_lt hα))) hfil
    href (h2 α hα hb (hcl.mono fun _ _ h ↦ h.2) hr hl) hnα
  have he := aleph1_st hG (B.index_lt hα)
  have hα' := mem_limitStages hα hb
  have hdata := exists_towerData (R₀ := R₀) hG hα hE hB.guesses.mem hB.guesses.func hm hb hfil
    hgα hr.func (fun ε hε ↦ ((href.reflects ε (he.symm ▸ hε)).partialAut
      (isFunction_of_isFunc hr.func)).2.1) hR
  refine ⟨α, hα, hcl.mono fun _ _ h ↦ h.1.1, hB.good α hα', hr, hl, ?_⟩
  rcases hB.iterand G hG α hα' hα with
    ⟨m', -, C, hC, C', hC', F', hF', f, hf, v, hv, h, π, hπ, h'⟩ | ⟨h, -⟩
  · have h3 := h.stageRun hG hα hE hB.guesses.mem hB.guesses.func hC hC' hF' hf hv
    obtain rfl : F' = below (St hG (B.index_lt hα)) F := h3.guess.trans hgα.symm
    exact ⟨m', f, v, π, h3, hπ, h'⟩
  · exact (h hdata).elim

end TopologyByExample.TrivialAutomorphisms
