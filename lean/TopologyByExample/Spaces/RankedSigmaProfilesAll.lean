/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaDegrees
public import TopologyByExample.Spaces.RankedPExamples

/-!
# Covering properties of all four rules

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

open OpenProblems

variable {A : Type} [Nonempty A] {q : Rule}

theorem d_iff (A : Type) [Nonempty A] (q : Rule) :
    VanDouwenDSpace (Model A q) ↔ q = .basic .countable := by
  cases q with
  | basic m => exact (RankedP.d_iff A m).trans (by simp)
  | pieces => exact iff_of_false (not_d A) (by nofun)

theorem d_value (h : q = .basic .countable) : VanDouwenDSpace (Model A q) :=
  (d_iff A q).mpr h

theorem sparse_not_d (h : q = .basic .sparse) : ¬VanDouwenDSpace (Model A q) := by
  subst q
  exact not_d_sparse A

theorem full_not_d (h : q = .basic .full) : ¬VanDouwenDSpace (Model A q) := by
  subst q
  exact not_d_full A

theorem pieces_not_d (h : q = .pieces) : ¬VanDouwenDSpace (Model A q) := by
  subst q
  exact not_d A

omit [Nonempty A] in
theorem ultra_value (h : q = .basic .countable) : UltraparacompactSpace (Model A q) := by
  subst q
  exact ultra_countable A

theorem no_meta (h : q = .basic .full) : ¬MetaLindelofSpace (Model A q) := by
  subst q
  exact not_meta_full A

theorem no_submeta (h : q = .basic .full) : ¬SubmetacompactSpace (Model A q) := by
  subst q
  exact not_submeta_full A

theorem degrees (A : Type) [Nonempty A] :
    topLindelofDegree (RankedP.Space A .countable) = 𝔠 ∧
      topLindelofDegree (RankedP.Space A .sparse) = 𝔠 ∧
      topLindelofDegree (RankedP.Space A .full) = Order.succ 𝔠 ∧
      topLindelofDegree (Space A) = 𝔠 :=
  ⟨countable_degree A, sparse_degree A, full_degree A, degree A⟩

end TopologyByExample.RankedSigma
