/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiLift
public import TopologyByExample.OpenProblems.Resolved.PsiLocalBuild
public import TopologyByExample.OpenProblems.Resolved.PsiDecode
public import TopologyByExample.OpenProblems.Resolved.PsiSigma
import TopologyByExample.OpenProblems.Resolved.PsiCard
import TopologyByExample.OpenProblems.Resolved.PsiCode
import TopologyByExample.Theorems.Paracompactness

/-!
# Reducing Tkachuk's uniform ψ-separability questions to compact spaces

A Lindelöf Σ-space has a cover by at most continuum many compact sets
such that every pair of points lies in a common piece. After fixing
the initial compact set, encode functions vanishing there by countable
sequences of labels. Each step of the encoding leaves all previously
used compact pieces fixed.

This proves the equivalence of Problems 9, 12 and 13 of Tkachuk,
*Cp-theory in 2022*. The compact case remains open.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

/-- The compact case suffices for every Lindelöf Σ-space. -/
public theorem lift_compact (h : TkachukCpCompactUniformlyPsiSeparable) :
    TkachukLindelofSigmaCpUniformlyPsiSeparable := by
  classical
  intro X _ hx
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨univ, fun f _ _ ↦ ⟨f, mem_univ _, fun x ↦ isEmptyElim x⟩,
      PsiLabels.character univ ?_⟩
    intro f _
    exact ⟨∅, countable_empty, fun g _ _ ↦ Subtype.ext (funext fun x ↦ isEmptyElim x)⟩
  have := hx.1
  have := PsiLabels.square_lindelof hx
  have : LindelofSpace X :=
    LindelofSpace.of_continuous_surjective (continuous_fst (X := X) (Y := X))
      (fun x ↦ ⟨(x, x), rfl⟩)
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  have : NormalSpace X := normalSpace_of_paracompactSpace_of_t2Space
  obtain ⟨A, K, hi, ha, hk, hv⟩ := cover hx
  let F (H : Piece X) (a : A) :=
    Classical.choice (local_exists h H.val (K a) H.property (hk a))
  obtain ⟨H, hI, ⟨c⟩⟩ := smallest K F hx hv
  obtain ⟨o, s, p, ho, hh, hp, hr⟩ := record K hk F ha H hI
  exact decode (Classical.choice hX) h H c o s p ho hh hp hr

/-- TBE-OP-3183 is equivalent to the compact case, TBE-OP-0829. -/
public theorem op3183 : TkachukSigmaCompactCpUniformlyPsiSeparable ↔
    TkachukCpCompactUniformlyPsiSeparable := by
  constructor
  · intro h K _ _ _
    exact h K inferInstance inferInstance
  · intro h X _ _ _
    exact lift_compact h X sigma

/-- TBE-OP-3168 is equivalent to the compact case, TBE-OP-0829. -/
public theorem op3168 : TkachukLindelofSigmaCpUniformlyPsiSeparable ↔
    TkachukCpCompactUniformlyPsiSeparable := by
  refine ⟨fun h ↦ op3183.mp ?_, lift_compact⟩
  intro X _ _ _
  exact h X sigma

end TopologyByExample.OpenProblems.Resolved.PsiLift
