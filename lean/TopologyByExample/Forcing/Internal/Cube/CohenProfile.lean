/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Cohen
public import TopologyByExample.Forcing.Internal.Cube.CantorFormula

/-!
# Reading the axiom profile in a symmetric extension

All negative answers are witnessed by the same model. The independence
conclusions use the same sentence on the positive and negative sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel InternalCube

namespace Symmetric.Cohen

variable {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (forcing M.carrier) G)

local notation "N" => CTMOf.carrier (model M hG)

theorem not_realChoice : ¬ RealChoiceIn N :=
  fun h ↦ not_tight M hG (cantor_tight_iff.mpr h)

theorem not_countableChoice : ¬ CountableChoiceIn N :=
  fun h ↦ not_realChoice M hG h.reals

theorem not_dependentChoice : ¬ DependentChoiceIn N :=
  fun h ↦ not_countableChoice M hG h.countableChoice

theorem not_choiceFunctions : ¬ ChoiceFunctionsIn N :=
  fun h ↦ (model M hG).holds h.wellOrder

/-- All the displayed assertions refer to the same extension. -/
theorem profile :
    AxiomSystem.zfNotChoice.TrueIn N ∧ ¬ AxiomSystem.zfDC.TrueIn N ∧
      ¬ AxiomSystem.zfCC.TrueIn N ∧
      ¬ AxiomSystem.zfRealChoice.TrueIn N ∧ ¬ Internal.J N ∧
      CantorSeqCompact N ∧ ¬ CantorSequential N ∧ ¬ CantorTight N ∧ ¬ CantorFrechet N :=
  ⟨models M hG, mt (AxiomSystem.zfDC_iff N).mp (not_dependentChoice M hG),
   mt (AxiomSystem.zfCC_iff N).mp (not_countableChoice M hG),
   mt (AxiomSystem.zfRealChoice_iff N).mp (not_realChoice M hG), not_J M hG,
   (seqCompact_not_sequential M hG).1, (seqCompact_not_sequential M hG).2, not_tight M hG,
   fun h ↦ not_realChoice M hG (cantor_frechet_iff.mp h)⟩

theorem exists_countermodel (M : CTMOf.{u} Δ) :
    ∃ L : CTMOf.{u} (fun V ↦ ¬ ChoiceIn V), M.carrier ⊆ L.carrier ∧
      AxiomSystem.zfNotChoice.TrueIn L.carrier ∧ ¬ Internal.J L.carrier ∧
      ¬ CantorTight L.carrier ∧ ¬ CantorSequential L.carrier := by
  obtain ⟨G, hg, -⟩ := exists_generic_of_countable M.countable (forcing M.carrier)
    (forcing M.carrier).one_mem_P
  exact ⟨model M hg, (system M.carrier).subset hg, models M hg, not_J M hg,
    not_tight M hg, (seqCompact_not_sequential M hg).2⟩

end Symmetric.Cohen

/-- Three fragments of Choice and two different properties of Cantor space
each have both truth values over ZF. -/
theorem independent_cantor_choice :
    AxiomSystem.zf.Independent dependentChoice ∧
    AxiomSystem.zf.Independent countableChoice ∧
    AxiomSystem.zf.Independent countableRealChoice ∧
    AxiomSystem.zf.Independent CantorTight.statement.{0}.sentence ∧
    AxiomSystem.zf.Independent CantorSequential.statement.{0}.sentence := by
  obtain ⟨M⟩ := exists_ctm.{0}
  obtain ⟨G, hg, -⟩ := exists_generic_of_countable M.countable (Symmetric.Cohen.forcing M.carrier)
    (Symmetric.Cohen.forcing M.carrier).one_mem_P
  have hcc := TransitiveModel.countableChoice (M := M.carrier)
  have hf := cantor_frechet_iff.mpr hcc.reals
  have hs := Internal.FrechetUrysohn.sequential (S := cube (M := M.carrier) omega_mem) hf
  refine ⟨DependentChoiceIn.statement.independent_zf
      (TransitiveModel.dependentChoice (M := M.carrier)) (Symmetric.Cohen.not_dependentChoice M hg),
    CountableChoiceIn.statement.independent_zf hcc (Symmetric.Cohen.not_countableChoice M hg),
    RealChoiceIn.statement.independent_zf hcc.reals (Symmetric.Cohen.not_realChoice M hg),
    CantorTight.statement.independent_zf
      (M := M.carrier) (N := (Symmetric.Cohen.model M hg).carrier)
      (cantor_tight_iff.mpr hcc.reals) (Symmetric.Cohen.not_tight M hg),
    CantorSequential.statement.independent_zf
      (M := M.carrier) (N := (Symmetric.Cohen.model M hg).carrier)
      hs (Symmetric.Cohen.seqCompact_not_sequential M hg).2⟩

end TopologyByExample.Forcing
