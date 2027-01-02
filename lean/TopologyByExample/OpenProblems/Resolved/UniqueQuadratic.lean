/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.SharpGraphs.QuadraticGraphs

/-!
# Uniquely homogeneous graphs over a discontinuous quadratic function

The spaces `QuadraticGraph F D L J` realise thirteen combinations of properties of the
homeomorphism group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as an adapter to the library by Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs

open SharpGraphs HomeomorphismProfiles

theorem op6172 : HomeomorphismProfile00000010011100001101100 :=
  ⟨QuadraticGraph FQ Unit ℕ Unit, inferInstance,
    QuadraticGraph.uniquelyHomogeneous FQ Unit ℕ Unit,
    QuadraticGraph.not_compactSpace FQ Unit ℕ Unit,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo FQ Unit ℕ Unit,
    QuadraticGraph.not_abelian Unit ℕ Unit two_ne_zero,
    QuadraticGraph.not_torsion FQ Unit ℕ Unit,
    QuadraticGraph.not_compactOpen FQ Unit ℕ Unit,
    not_cdh_of_uniquelyHomogeneous (QuadraticGraph.uniquelyHomogeneous FQ Unit ℕ Unit)
      inferInstance⟩

theorem op6175 : HomeomorphismProfile00000010011100101101100 :=
  ⟨QuadraticGraph FQ ℕ ℕ Unit, inferInstance,
    QuadraticGraph.uniquelyHomogeneous FQ ℕ ℕ Unit,
    QuadraticGraph.not_compactSpace FQ ℕ ℕ Unit,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo FQ ℕ ℕ Unit,
    QuadraticGraph.not_abelian ℕ ℕ Unit two_ne_zero,
    QuadraticGraph.not_torsion FQ ℕ ℕ Unit,
    QuadraticGraph.not_compactOpen FQ ℕ ℕ Unit,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace FQ ℕ ℕ Unit)⟩

theorem op6187 : HomeomorphismProfile00001010011100001101100 :=
  ⟨QuadraticGraph F₃ Unit ℕ Unit, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₃ Unit ℕ Unit,
    QuadraticGraph.not_compactSpace F₃ Unit ℕ Unit,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₃ Unit ℕ Unit,
    QuadraticGraph.not_abelian Unit ℕ Unit F₃.two_ne_zero,
    QuadraticGraph.torsion Unit ℕ Unit F₃.exists_natCast_eq_zero,
    QuadraticGraph.not_compactOpen F₃ Unit ℕ Unit,
    not_cdh_of_uniquelyHomogeneous (QuadraticGraph.uniquelyHomogeneous F₃ Unit ℕ Unit)
      inferInstance⟩

theorem op6191 : HomeomorphismProfile00001010011100101101100 :=
  ⟨QuadraticGraph F₃ ℕ ℕ Unit, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₃ ℕ ℕ Unit,
    QuadraticGraph.not_compactSpace F₃ ℕ ℕ Unit,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₃ ℕ ℕ Unit,
    QuadraticGraph.not_abelian ℕ ℕ Unit F₃.two_ne_zero,
    QuadraticGraph.torsion ℕ ℕ Unit F₃.exists_natCast_eq_zero,
    QuadraticGraph.not_compactOpen F₃ ℕ ℕ Unit,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace F₃ ℕ ℕ Unit)⟩

theorem op6206 : HomeomorphismProfile00010010011100101101100 :=
  ⟨QuadraticGraph FQ ℕ ℕ Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous FQ ℕ ℕ Empty,
    QuadraticGraph.not_compactSpace FQ ℕ ℕ Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo FQ ℕ ℕ Empty,
    QuadraticGraph.abelian FQ ℕ ℕ Empty,
    QuadraticGraph.not_torsion FQ ℕ ℕ Empty,
    QuadraticGraph.not_compactOpen FQ ℕ ℕ Empty,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace FQ ℕ ℕ Empty)⟩

theorem op6209 : HomeomorphismProfile00010110011100001101100 :=
  ⟨QuadraticGraph FQ Unit Unit Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous FQ Unit Unit Empty,
    QuadraticGraph.not_compactSpace FQ Unit Unit Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo FQ Unit Unit Empty,
    QuadraticGraph.abelian FQ Unit Unit Empty,
    QuadraticGraph.not_torsion FQ Unit Unit Empty,
    QuadraticGraph.compactOpen FQ Unit Unit Empty,
    not_cdh_of_uniquelyHomogeneous (QuadraticGraph.uniquelyHomogeneous FQ Unit Unit Empty)
      inferInstance⟩

theorem op6212 : HomeomorphismProfile00010110011100101101100 :=
  ⟨QuadraticGraph FQ ℕ Unit Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous FQ ℕ Unit Empty,
    QuadraticGraph.not_compactSpace FQ ℕ Unit Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo FQ ℕ Unit Empty,
    QuadraticGraph.abelian FQ ℕ Unit Empty,
    QuadraticGraph.not_torsion FQ ℕ Unit Empty,
    QuadraticGraph.compactOpen FQ ℕ Unit Empty,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace FQ ℕ Unit Empty)⟩

theorem op6216 : HomeomorphismProfile00011010011100001101100 :=
  ⟨QuadraticGraph F₃ Unit ℕ Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₃ Unit ℕ Empty,
    QuadraticGraph.not_compactSpace F₃ Unit ℕ Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₃ Unit ℕ Empty,
    QuadraticGraph.abelian F₃ Unit ℕ Empty,
    QuadraticGraph.torsion Unit ℕ Empty F₃.exists_natCast_eq_zero,
    QuadraticGraph.not_bihomogeneous Unit ℕ Empty F₃.two_ne_zero,
    QuadraticGraph.not_compactOpen F₃ Unit ℕ Empty,
    not_cdh_of_uniquelyHomogeneous (QuadraticGraph.uniquelyHomogeneous F₃ Unit ℕ Empty)
      inferInstance⟩

theorem op6220 : HomeomorphismProfile00011010011100101101100 :=
  ⟨QuadraticGraph F₃ ℕ ℕ Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₃ ℕ ℕ Empty,
    QuadraticGraph.not_compactSpace F₃ ℕ ℕ Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₃ ℕ ℕ Empty,
    QuadraticGraph.abelian F₃ ℕ ℕ Empty,
    QuadraticGraph.torsion ℕ ℕ Empty F₃.exists_natCast_eq_zero,
    QuadraticGraph.not_bihomogeneous ℕ ℕ Empty F₃.two_ne_zero,
    QuadraticGraph.not_compactOpen F₃ ℕ ℕ Empty,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace F₃ ℕ ℕ Empty)⟩

theorem op6227 : HomeomorphismProfile00011011011100101101100 :=
  ⟨QuadraticGraph F₂ ℕ ℕ Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₂ ℕ ℕ Empty,
    QuadraticGraph.not_compactSpace F₂ ℕ ℕ Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₂ ℕ ℕ Empty,
    QuadraticGraph.abelian F₂ ℕ ℕ Empty,
    QuadraticGraph.torsion ℕ ℕ Empty F₂.exists_natCast_eq_zero,
    QuadraticGraph.bihomogeneous ℕ ℕ Empty F₂.two_eq_zero,
    QuadraticGraph.not_compactOpen F₂ ℕ ℕ Empty,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace F₂ ℕ ℕ Empty),
    QuadraticGraph.not_admitsTopologicalGroup F₂ ℕ ℕ Empty⟩

theorem op6231 : HomeomorphismProfile00011110011100001101100 :=
  ⟨QuadraticGraph F₃ Unit Unit Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₃ Unit Unit Empty,
    QuadraticGraph.not_compactSpace F₃ Unit Unit Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₃ Unit Unit Empty,
    QuadraticGraph.abelian F₃ Unit Unit Empty,
    QuadraticGraph.torsion Unit Unit Empty F₃.exists_natCast_eq_zero,
    QuadraticGraph.not_bihomogeneous Unit Unit Empty F₃.two_ne_zero,
    QuadraticGraph.compactOpen F₃ Unit Unit Empty,
    not_cdh_of_uniquelyHomogeneous (QuadraticGraph.uniquelyHomogeneous F₃ Unit Unit Empty)
      inferInstance⟩

theorem op6235 : HomeomorphismProfile00011110011100101101100 :=
  ⟨QuadraticGraph F₃ ℕ Unit Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₃ ℕ Unit Empty,
    QuadraticGraph.not_compactSpace F₃ ℕ Unit Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₃ ℕ Unit Empty,
    QuadraticGraph.abelian F₃ ℕ Unit Empty,
    QuadraticGraph.torsion ℕ Unit Empty F₃.exists_natCast_eq_zero,
    QuadraticGraph.not_bihomogeneous ℕ Unit Empty F₃.two_ne_zero,
    QuadraticGraph.compactOpen F₃ ℕ Unit Empty,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace F₃ ℕ Unit Empty)⟩

theorem op6243 : HomeomorphismProfile00011111011100101101100 :=
  ⟨QuadraticGraph F₂ ℕ Unit Empty, inferInstance,
    QuadraticGraph.uniquelyHomogeneous F₂ ℕ Unit Empty,
    QuadraticGraph.not_compactSpace F₂ ℕ Unit Empty,
    inferInstance,
    inferInstance,
    QuadraticGraph.not_countableHomeo F₂ ℕ Unit Empty,
    QuadraticGraph.abelian F₂ ℕ Unit Empty,
    QuadraticGraph.torsion ℕ Unit Empty F₂.exists_natCast_eq_zero,
    QuadraticGraph.bihomogeneous ℕ Unit Empty F₂.two_eq_zero,
    QuadraticGraph.compactOpen F₂ ℕ Unit Empty,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace F₂ ℕ Unit Empty),
    QuadraticGraph.not_admitsTopologicalGroup F₂ ℕ Unit Empty⟩

end TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs
