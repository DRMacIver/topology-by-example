/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.ChoiceSigns
public import TopologyByExample.Forcing.Internal.Compacta.FullnessSigns
public import TopologyByExample.Forcing.Internal.Cube.Models
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Independence of four compactness principles with DC and without Choice

All four results concern the very same closed sentences used over ZF.
The paired iteration, diamond and the Cohen model supply the three
joint patterns. Each is retained in a symmetric extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open Internal InternalCube

theorem fullness_signs_without_choice :
    ∃ W : CTMOf.{u} DependentChoiceIn, ¬ ChoiceIn W.carrier ∧ A W.carrier ∧ B W.carrier ∧
      J W.carrier ∧ T W.carrier ∧ ¬ V W.carrier := by
  obtain ⟨M, ha, hb, hj, ht, hv⟩ := exists_ctm_fullness_signs.{u}
  obtain ⟨W, _, hn, h⟩ := Comparison.exists_extension M
  exact ⟨W, hn, h.a.mpr ha, h.b.mpr hb, h.j.mpr hj, h.t.mpr ht, (not_congr h.v).mpr hv⟩

theorem cohen_signs_without_choice :
    ∃ W : CTMOf.{u} DependentChoiceIn, ¬ ChoiceIn W.carrier ∧ ¬ T W.carrier ∧ V W.carrier := by
  obtain ⟨M, ht, hv⟩ := exists_ctm_not_T_and_V.{u}
  obtain ⟨W, _, hn, h⟩ := Comparison.exists_extension M
  exact ⟨W, hn, (not_congr h.t).mpr ht, h.v.mpr hv⟩

theorem independent_compacta_without_choice :
    AxiomSystem.zfDCNotChoice.Independent A.statement.{0}.sentence ∧
    AxiomSystem.zfDCNotChoice.Independent B.statement.{0}.sentence ∧
    AxiomSystem.zfDCNotChoice.Independent T.statement.{0}.sentence ∧
    AxiomSystem.zfDCNotChoice.Independent V.statement.{0}.sentence := by
  obtain ⟨M, hm, ha, hb, _, ht, hv⟩ := fullness_signs_without_choice.{0}
  obtain ⟨G, hd⟩ := exists_ctm_diamond.{0}
  obtain ⟨W, _, hw, _, ha', hb', _⟩ := diamond_signs_without_choice hd
  obtain ⟨C, hc, ht', hv'⟩ := cohen_signs_without_choice.{0}
  have m := (AxiomSystem.zfDCNotChoice_iff _).mpr ⟨M.holds, hm⟩
  have w := (AxiomSystem.zfDCNotChoice_iff _).mpr ⟨W.holds, hw⟩
  have c := (AxiomSystem.zfDCNotChoice_iff _).mpr ⟨C.holds, hc⟩
  exact ⟨A.statement.independent m ha w ha',
    B.statement.independent m hb w hb',
    T.statement.independent m ht c ht',
    V.statement.independent c hv' m hv⟩

assert_standard_axioms independent_compacta_without_choice

end TopologyByExample.Forcing
