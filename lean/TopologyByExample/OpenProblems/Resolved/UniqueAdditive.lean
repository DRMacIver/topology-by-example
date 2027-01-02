/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.SharpGraphs.AdditiveGraphs

/-!
# Uniquely homogeneous graphs of additive functions

The spaces `AdditiveGraph F D U r` realise six combinations of properties of the homeomorphism
group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as an adapter to the library by Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs

open SharpGraphs HomeomorphismProfiles

theorem op6182 : HomeomorphismProfile00000110011100101101100 :=
  ⟨AdditiveGraph FQ ℕ PUnit true, inferInstance,
    AdditiveGraph.uniquelyHomogeneous ℕ PUnit (.inl rfl),
    AdditiveGraph.not_compactSpace FQ ℕ PUnit true,
    inferInstance,
    inferInstance,
    AdditiveGraph.not_countableHomeo FQ ℕ PUnit true,
    AdditiveGraph.not_abelian ℕ PUnit rfl two_ne_zero,
    AdditiveGraph.not_torsion FQ ℕ PUnit true,
    AdditiveGraph.compactOpen ℕ PUnit (.inl rfl),
    cdh_of_not_separable (AdditiveGraph.not_separableSpace FQ ℕ PUnit true)⟩

theorem op6195 : HomeomorphismProfile00001110011100001101100 :=
  ⟨AdditiveGraph F₃ Unit PUnit true, inferInstance,
    AdditiveGraph.uniquelyHomogeneous Unit PUnit (.inl rfl),
    AdditiveGraph.not_compactSpace F₃ Unit PUnit true,
    inferInstance,
    inferInstance,
    AdditiveGraph.not_countableHomeo F₃ Unit PUnit true,
    AdditiveGraph.not_abelian Unit PUnit rfl F₃.two_ne_zero,
    AdditiveGraph.torsion Unit PUnit (.inl rfl) F₃.exists_natCast_eq_zero,
    AdditiveGraph.compactOpen Unit PUnit (.inl rfl),
    not_cdh_of_uniquelyHomogeneous (AdditiveGraph.uniquelyHomogeneous Unit PUnit (.inl rfl))
      inferInstance⟩

theorem op6199 : HomeomorphismProfile00001110011100101101000 :=
  ⟨AdditiveGraph F₃ ℕ (fineTarget F₃) true, inferInstance,
    AdditiveGraph.uniquelyHomogeneous ℕ (fineTarget F₃) (.inl rfl),
    AdditiveGraph.not_compactSpace F₃ ℕ (fineTarget F₃) true,
    inferInstance,
    AdditiveGraph.not_metrizableSpace F₃ ℕ (fineTarget F₃) true
      (not_metrizableSpace_fineTarget F₃),
    AdditiveGraph.not_countableHomeo F₃ ℕ (fineTarget F₃) true,
    AdditiveGraph.not_abelian ℕ (fineTarget F₃) rfl F₃.two_ne_zero,
    AdditiveGraph.torsion ℕ (fineTarget F₃) (.inl rfl) F₃.exists_natCast_eq_zero,
    AdditiveGraph.compactOpen ℕ (fineTarget F₃) (.inl rfl),
    cdh_of_not_separable (AdditiveGraph.not_separableSpace F₃ ℕ (fineTarget F₃) true)⟩

theorem op6200 : HomeomorphismProfile00001110011100101101100 :=
  ⟨AdditiveGraph F₃ ℕ PUnit true, inferInstance,
    AdditiveGraph.uniquelyHomogeneous ℕ PUnit (.inl rfl),
    AdditiveGraph.not_compactSpace F₃ ℕ PUnit true,
    inferInstance,
    inferInstance,
    AdditiveGraph.not_countableHomeo F₃ ℕ PUnit true,
    AdditiveGraph.not_abelian ℕ PUnit rfl F₃.two_ne_zero,
    AdditiveGraph.torsion ℕ PUnit (.inl rfl) F₃.exists_natCast_eq_zero,
    AdditiveGraph.compactOpen ℕ PUnit (.inl rfl),
    cdh_of_not_separable (AdditiveGraph.not_separableSpace F₃ ℕ PUnit true)⟩

theorem op6244 : HomeomorphismProfile00011111011100111101000 :=
  ⟨AdditiveGraph F₂ ℕ (fineTarget F₂) false, inferInstance,
    AdditiveGraph.uniquelyHomogeneous ℕ (fineTarget F₂) (.inr F₂.eq_one),
    AdditiveGraph.not_compactSpace F₂ ℕ (fineTarget F₂) false,
    inferInstance,
    AdditiveGraph.not_metrizableSpace F₂ ℕ (fineTarget F₂) false
      (not_metrizableSpace_fineTarget F₂),
    AdditiveGraph.not_countableHomeo F₂ ℕ (fineTarget F₂) false,
    AdditiveGraph.abelian ℕ (fineTarget F₂) F₂.eq_one rfl,
    AdditiveGraph.torsion ℕ (fineTarget F₂) (.inr F₂.eq_one) F₂.exists_natCast_eq_zero,
    AdditiveGraph.bihomogeneous ℕ (fineTarget F₂) rfl F₂.two_eq_zero,
    AdditiveGraph.compactOpen ℕ (fineTarget F₂) (.inr F₂.eq_one),
    cdh_of_not_separable (AdditiveGraph.not_separableSpace F₂ ℕ (fineTarget F₂) false),
    AdditiveGraph.admitsTopologicalGroup ℕ (fineTarget F₂) rfl⟩

theorem op6245 : HomeomorphismProfile00011111011100111101100 :=
  ⟨AdditiveGraph F₂ ℕ PUnit false, inferInstance,
    AdditiveGraph.uniquelyHomogeneous ℕ PUnit (.inr F₂.eq_one),
    AdditiveGraph.not_compactSpace F₂ ℕ PUnit false,
    inferInstance,
    inferInstance,
    AdditiveGraph.not_countableHomeo F₂ ℕ PUnit false,
    AdditiveGraph.abelian ℕ PUnit F₂.eq_one rfl,
    AdditiveGraph.torsion ℕ PUnit (.inr F₂.eq_one) F₂.exists_natCast_eq_zero,
    AdditiveGraph.bihomogeneous ℕ PUnit rfl F₂.two_eq_zero,
    AdditiveGraph.compactOpen ℕ PUnit (.inr F₂.eq_one),
    cdh_of_not_separable (AdditiveGraph.not_separableSpace F₂ ℕ PUnit false),
    AdditiveGraph.admitsTopologicalGroup ℕ PUnit rfl⟩

end TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs
