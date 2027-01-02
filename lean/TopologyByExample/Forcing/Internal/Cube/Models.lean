/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Columns
public import TopologyByExample.Forcing.Internal.Cube.Forcing
public import TopologyByExample.Forcing.Internal.Cube.Mathias
public import TopologyByExample.Forcing.Internal.Cube.SmallCompacta
import TopologyByExample.Forcing.ConvergenceModels.Cohen

/-!
# Opposite values of T and V in two forcing extensions

The Cohen extension has splitting columns and the small cube obstruction to T.
A Mathias extension over a ground model with large power at the first uncountable
cardinal preserves a large enough cube to witness failure of V and to imply T
by the tower lower bound. Both truth values in each pair refer to the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal
open _root_.TopologyByExample.Forcing.SplittingColumns

/-- Every generic extension by `ℵ₂` Cohen reals over GCH refutes T and satisfies V. -/
theorem cohen_not_T_and_V (M : CTM.{u}) (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    let N := (M.extend _ hG).carrier
    ¬ T N ∧ V N := by
  obtain ⟨hc, hp, hn, -⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  have hs := splittingColumnsIn_cohen (gchIn_implies_chIn hGCH) aleph2In_mem hG hn
    (power_le_continuum hc hp)
  exact ⟨(cohen_alephTwo_not_T M hGCH hG).2.2, V_of_splittingColumns hs⟩

/-- The Mathias extension over CH with `2^ℵ₁ > ℵ₂` satisfies T and refutes V. -/
theorem mathias_T_and_not_V (M : CTM.{u}) (hCH : CHIn M.carrier)
    (hp : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasIterPoset M) G) :
    let N := (M.extend _ hG).carrier
    T N ∧ ¬ V N := by
  obtain ⟨hl, -, hv⟩ := mathias_not_V M hCH hp hG
  exact ⟨T_of_large_power hl, hv⟩

/-- One countable transitive model satisfies the two displayed signs. -/
theorem exists_ctm_not_T_and_V : ∃ N : CTM.{u}, ¬ T N.carrier ∧ V N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, cohen_not_T_and_V M hg hG⟩

/-- Another countable transitive model satisfies the opposite signs. -/
theorem exists_ctm_T_and_not_V : ∃ N : CTM.{u}, T N.carrier ∧ ¬ V N.carrier := by
  obtain ⟨M, hCH, -, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, mathias_T_and_not_V M hCH hp hG⟩

end TopologyByExample.Forcing.InternalCube
